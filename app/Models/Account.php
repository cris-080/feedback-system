<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Str;
use Illuminate\Notifications\Notifiable;
use App\Models\Department;
use Illuminate\Database\Eloquent\SoftDeletes;
use PragmaRX\Google2FA\Google2FA;
use SimpleSoftwareIO\QrCode\Facades\QrCode;

class Account extends Authenticatable
{

    use SoftDeletes;

    use HasFactory, Notifiable;
    protected $table = 'account';
    protected $primaryKey = 'user_id';
    
    public $timestamps = false;
    protected $fillable = [
        'firstname',
        'lastname',
        'username',
        'email',
        'password_hash',
        'role',
        'role_id',
        'department_id',
        'is_root',
        'is_active'
    ];

    protected $hidden = [
        'password_hash',
        'remember_token',
        'two_factor_secret',
        'two_factor_recovery_codes',
    ];

    protected $casts = [
        'two_factor_confirmed_at' => 'datetime',
    ];

    // --- RELATIONSHIPS ---

    public function department()
    {
        return $this->belongsTo(Department::class, 'department_id', 'department_id');
    }

    public function roleModel()
    {
        return $this->belongsTo(Role::class, 'role_id', 'role_id');
    }

    // --- FAT MODEL SCOPES ---

    public function scopeExcludeSuperAdmins(Builder $query): Builder
    {
        return $query->where('account.role', '!=', 'SuperAdmin')
                     ->where('account.is_root', 0);
    }

   public function scopeFilterUserManagement(Builder $query, array $filters): Builder
    {
        return $query
            ->select('account.*', 'department.department_name')
            ->leftJoin('department', 'account.department_id', '=', 'department.department_id')
            ->when(auth()->id(), function ($q, $currentUserId) {
                $q->where('account.user_id', '!=', $currentUserId);
            })
            ->when(!empty($filters['search']), function ($q) use ($filters) {
                $trimmed = trim($filters['search']);
                $like = '%' . $trimmed . '%';

                $q->where(function ($sub) use ($like) {
                    $sub->where('account.firstname', 'LIKE', $like)
                        ->orWhere('account.lastname', 'LIKE', $like)
                        ->orWhereRaw("CONCAT(account.firstname, ' ', account.lastname) LIKE ?", [$like])
                        ->orWhere('account.email', 'LIKE', $like)
                        ->orWhere('account.username', 'LIKE', $like)
                        ->orWhere('account.role', 'LIKE', $like)
                        ->orWhere('department.department_name', 'LIKE', $like)
                        ->orWhere('account.status', 'LIKE', $like);
                });
            })
            ->when(!empty($filters['role']), function ($q) use ($filters) {
                $q->where('account.role', $filters['role']);
            })
            ->when(!empty($filters['department']), function ($q) use ($filters) {
                if ($filters['department'] === 'unassigned') {
                    $q->whereNull('account.department_id');
                } else {
                    $q->where('department.department_name', $filters['department']);
                }
            });
    }

    /**
     * Local scope to handle archived account filtering.
     */
    public function scopeArchivedFiltered($query, array $filters)
    {
        $query->onlyTrashed();
        
        $query->when($filters['search'] ?? null, function ($q, $search) {
            $like = '%' . trim($search) . '%';
            $q->where(function ($sq) use ($like) {
                $sq->where('firstname', 'LIKE', $like)
                  ->orWhere('lastname', 'LIKE', $like)
                  ->orWhereRaw("CONCAT(firstname, ' ', lastname) LIKE ?", [$like])
                  ->orWhere('email', 'LIKE', $like)
                  ->orWhere('role', 'LIKE', $like)
                  ->orWhere('deleted_at', 'LIKE', $like)
                  ->orWhereRaw("DATE_FORMAT(deleted_at, '%b %e, %Y') LIKE ?", [$like]);
            });
        });
    }

    // --- FAT MODEL METHODS ---

    public static function getPaginatedManagedUsers(array $filters, int $perPage = 10)
    {
        return static::filterUserManagement($filters)
            ->orderBy('account.lastname', 'asc')
            ->paginate($perPage)
            ->withQueryString();
    }

    public static function createUser(array $data): self
    {
        if (empty($data['role_id']) && !empty($data['role'])) {
            $role = Role::where('role_name', $data['role'])->first();
            $data['role_id'] = $role ? $role->role_id : null;
        }

        $account = static::create([
            'firstname'     => $data['firstname'],
            'lastname'      => $data['lastname'],
            'username'      => $data['username'],
            'email'         => $data['email'],
            'password_hash' => Hash::make($data['password']),
            'role'          => $data['role'],
            'role_id'       => $data['role_id'],
            'department_id' => $data['department_id'] ?? null,
            'is_root'       => 0,
            'is_active'     => 1,
        ]);

        // --- BULLETPROOF AUTO-SYNC ---
        if (strtolower($data['role']) === 'focal person' && !empty($data['department_id'])) {
            Department::where('department_id', $data['department_id'])
                      ->update(['focal_person_id' => $account->user_id]);
        }

        return $account;
    }

    public function updateUser(array $data): bool
    {
        if (empty($data['role_id']) && !empty($data['role'])) {
            $role = Role::where('role_name', $data['role'])->first();
            $data['role_id'] = $role ? $role->role_id : null;
        }

        $payload = [
            'firstname'     => $data['firstname'],
            'lastname'      => $data['lastname'],
            'username'      => $data['username'],
            'email'         => $data['email'],
            'role'          => $data['role'],
            'role_id'       => $data['role_id'],
            'department_id' => $data['department_id'] ?? null,
        ];

        if (!empty($data['password'])) {
            $payload['password_hash'] = Hash::make($data['password']);
        }

        $updated = $this->update($payload);

        // --- BULLETPROOF AUTO-SYNC ---
        Department::where('focal_person_id', $this->user_id)
                  ->update(['focal_person_id' => null]);

        if (strtolower($data['role']) === 'focal person' && !empty($data['department_id'])) {
            Department::where('department_id', $data['department_id'])
                      ->update(['focal_person_id' => $this->user_id]);
        }

        return $updated;
    }

   public function toggleSuspension(?string $reason = null): string
    {
        if ($this->status === 'Suspended') {
            $this->status = 'Active';
            $this->suspension_reason = null;
            $action = 'Restored';
        } else {
            $this->status = 'Suspended';
            $this->suspension_reason = $reason ?? 'Violation of system policies.';
            $action = 'Suspended';
        }
        $this->save();
        
        return $action;
    }

    public function resetToDefaultPassword(): void
    {
        $this->password_hash = Hash::make('Password123!');
        $this->save();
    }

    public function deleteUser(): ?bool
    {
        if ($this->role === 'SuperAdmin' || $this->is_root) {
            return false; // <-- It blocks the deletion!
        }

        Department::where('focal_person_id', $this->user_id)
            ->update(['focal_person_id' => null]);

        return $this->delete();
    }

    // --- DASHBOARD METRIC & STATS METHODS ---

    public static function getTotalCount(): int
    {
        return static::excludeSuperAdmins()->count();
    }

    public static function getRecentAccounts(int $limit = 5)
    {
        return static::excludeSuperAdmins()
            ->select('account.*', 'department.department_name')
            ->leftJoin('department', 'account.department_id', '=', 'department.department_id')
            ->orderBy('account.user_id', 'desc')
            ->limit($limit)
            ->get();
    }

    /**
     * Retrieve the focal person assigned to a specific department.
     */
    public static function getFocalPersonByDepartment(int $departmentId)
    {
        return static::where('department_id', $departmentId)
            ->where('role', 'Focal Person')
            ->first();
    }



    // --- TWO-FACTOR AUTHENTICATION (GOOGLE AUTHENTICATOR) ---

    public function requiresTwoFactor(): bool
    {
        $role = strtolower(trim($this->role ?? ''));
        return in_array($role, ['superadmin', 'feedback committee', 'feedbackcommittee'], true);
    }

    public function hasTwoFactorEnabled(): bool
    {
        return !empty($this->two_factor_secret) && !empty($this->two_factor_confirmed_at);
    }

    public function getDecryptedTwoFactorSecret(): ?string
    {
        if (empty($this->two_factor_secret)) {
            return null;
        }

        try {
            return Crypt::decryptString($this->two_factor_secret);
        } catch (\Throwable $e) {
            return null;
        }
    }

    public function generateTwoFactorSecret(): string
    {
        $google2fa = new Google2FA();
        $secret = $google2fa->generateSecretKey();

        $this->two_factor_secret = Crypt::encryptString($secret);
        $this->two_factor_recovery_codes = null;
        $this->two_factor_confirmed_at = null;
        $this->save();

        return $secret;
    }

    public function getTwoFactorQrCodeSvg(?string $plainSecret = null): ?string
    {
        $secret = $plainSecret ?? $this->getDecryptedTwoFactorSecret();
        if (empty($secret)) {
            return null;
        }

        $google2fa = new Google2FA();
        $otpauthUrl = $google2fa->getQRCodeUrl(
            'SieL Feedback (CLSU)',
            $this->email,
            $secret
        );

        return (string) QrCode::format('svg')
            ->size(200)
            ->margin(1)
            ->generate($otpauthUrl);
    }

    public function verifyTwoFactorCode(string $code): bool
    {
        $secret = $this->getDecryptedTwoFactorSecret();
        $cleanCode = preg_replace('/\D/', '', $code);

        if (empty($secret) || strlen($cleanCode) !== 6) {
            return false;
        }

        $google2fa = new Google2FA();
        return (bool) $google2fa->verifyKey($secret, $cleanCode, 1);
    }

    public function generateRecoveryCodes(int $count = 8): array
    {
        $plainCodes = [];
        $hashedCodes = [];

        for ($i = 0; $i < $count; $i++) {
            $code = Str::upper(Str::random(4)) . '-' . Str::upper(Str::random(4));
            $plainCodes[] = $code;
            $hashedCodes[] = Hash::make($code);
        }

        $this->two_factor_recovery_codes = json_encode($hashedCodes);
        $this->save();

        return $plainCodes;
    }

    public function confirmTwoFactor(string $code): ?array
    {
        if (!$this->verifyTwoFactorCode($code)) {
            return null;
        }

        $this->two_factor_confirmed_at = now();
        $this->save();

        return $this->generateRecoveryCodes(8);
    }

    public function consumeRecoveryCode(string $inputCode): bool
    {
        $normalized = strtoupper(trim($inputCode));
        if ($normalized === '' || empty($this->two_factor_recovery_codes)) {
            return false;
        }

        $hashedCodes = json_decode($this->two_factor_recovery_codes, true);
        if (!is_array($hashedCodes)) {
            return false;
        }

        foreach ($hashedCodes as $index => $hashed) {
            if (Hash::check($normalized, $hashed)) {
                unset($hashedCodes[$index]);
                $this->two_factor_recovery_codes = json_encode(array_values($hashedCodes));
                $this->save();
                return true;
            }
        }

        return false;
    }

    public function getRemainingRecoveryCodesCount(): int
    {
        $hashedCodes = json_decode($this->two_factor_recovery_codes ?? '[]', true);
        return is_array($hashedCodes) ? count($hashedCodes) : 0;
    }

    public function resetTwoFactor(): void
    {
        $this->two_factor_secret = null;
        $this->two_factor_recovery_codes = null;
        $this->two_factor_confirmed_at = null;
        $this->save();
    }

    /**
     * Override Laravel's default password column name.
     */
    public function getAuthPassword()
    {
        return $this->password_hash;
    }
}