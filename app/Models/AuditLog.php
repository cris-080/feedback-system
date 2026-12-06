<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class AuditLog extends Model
{
    use HasFactory;
    use SoftDeletes;

    protected $primaryKey = 'log_id';
    public $timestamps = false; // We only need created_at, no updated_at for immutable logs

    protected $fillable = [
        'user_id',
        'action',
        'module',
        'details',
        'ip_address',
        'created_at',
        'is_cleared_by_superadmin',
        'is_cleared_by_committee',
        'is_cleared_by_focal',
    ];

    // Relationship to Account
    public function account()
    {
        return $this->belongsTo(Account::class, 'user_id', 'user_id');
    }

  /**
     * Helper function to quickly insert an audit log from anywhere in the app.
     * Example: AuditLog::logAction('Updated', 'Forms', 'Published form ID 47');
     */
    public static function logAction($action, $module, $details = null)
    {
        self::create([
            'user_id'    => auth()->id(),
            'action'     => $action,
            'module'     => $module,
            'details'    => $details,
            'ip_address' => request()->ip(),
            'created_at' => now(),
        ]);
    }

    /**
     * Local scope to handle all audit log filtering queries cleanly.
     */
    public function scopeFilter($query, array $filters)
    {
        $query->when($filters['search'] ?? null, function ($query, $search) {
            $like = '%' . $search . '%';
            $query->where(function($q) use ($like) {
                $q->where('action', 'LIKE', $like)
                  ->orWhere('details', 'LIKE', $like)
                  ->orWhere('module', 'LIKE', $like)
                  ->orWhereHas('account', function($accountQuery) use ($like) {
                      $accountQuery->whereRaw("CONCAT(firstname, ' ', lastname) LIKE ?", [$like])
                                   ->orWhere('email', 'LIKE', $like);
                  });
            });
        });

        $query->when($filters['role'] ?? null, function ($query, $role) {
            $query->whereHas('account', function($accountQuery) use ($role) {
                $accountQuery->where('role', $role);
            });
        });

        $query->when($filters['module'] ?? null, function ($query, $module) {
            $query->where('module', $module);
        });

        $query->when($filters['date_from'] ?? null, function ($query, $dateFrom) {
            $query->whereDate('created_at', '>=', $dateFrom);
        });

        $query->when($filters['date_to'] ?? null, function ($query, $dateTo) {
            $query->whereDate('created_at', '<=', $dateTo);
        });
    }
/**
     * Scope audit logs to the active role's independent view.
     */
    public function scopeVisibleToRole($query, ?string $role = null)
    {
        $normalizedRole = strtolower(trim($role ?? ''));

        if (in_array($normalizedRole, ['feedback committee', 'feedbackcommittee'])) {
            return $query->withTrashed()->where('is_cleared_by_committee', false);
        }

        if ($normalizedRole === 'superadmin') {
            return $query->withTrashed()->where('is_cleared_by_superadmin', false);
        }

        return $query;
    }

    /**
     * Retrieves unique modules for dropdown filters based on the role's visible logs.
     */
    public static function getDistinctModules(?string $role = null)
    {
        return self::visibleToRole($role)
            ->select('module')
            ->distinct()
            ->orderBy('module')
            ->pluck('module');
    }

    /**
     * Clears audit logs only for the calling role's view without affecting other roles.
     */
    public static function clearAllLogs(?string $role = null)
    {
        $normalizedRole = strtolower(trim($role ?? auth()->user()->role ?? ''));

        if (in_array($normalizedRole, ['feedback committee', 'feedbackcommittee'])) {
            self::withTrashed()
                ->where('is_cleared_by_committee', false)
                ->update(['is_cleared_by_committee' => true]);

            self::logAction('Deleted', 'System Administration', 'Feedback Committee cleared all system audit logs from their view.');
            return;
        }

        self::withTrashed()
            ->where('is_cleared_by_superadmin', false)
            ->update(['is_cleared_by_superadmin' => true]);

       self::logAction('Deleted', 'System Administration', 'SuperAdmin cleared all system audit logs from their view.');
    }

    /**
     * Scope audit logs strictly to a Focal Person's department and independent view.
     */
    public function scopeVisibleToFocalDepartment($query, int $departmentId)
    {
        return $query->withTrashed()
            ->where('is_cleared_by_focal', false)
            ->whereHas('account', function ($q) use ($departmentId) {
                $q->where('department_id', $departmentId);
            });
    }

    /**
     * Retrieves unique modules for a department's visible audit logs.
     */
    public static function getDistinctModulesForDepartment(int $departmentId)
    {
        return self::visibleToFocalDepartment($departmentId)
            ->select('module')
            ->distinct()
            ->orderBy('module')
            ->pluck('module');
    }

    /**
     * Clears department audit logs only for the Focal Person's view without affecting other roles or departments.
     */
    public static function clearDepartmentLogs(int $departmentId): void
    {
        self::visibleToFocalDepartment($departmentId)
            ->update(['is_cleared_by_focal' => true]);

        self::logAction('Deleted', 'Department Administration', 'Focal Person cleared department audit logs from their view.');
    }
}