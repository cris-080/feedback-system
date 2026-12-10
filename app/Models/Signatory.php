<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

class Signatory extends Model
{
    public const ROLE_PREPARED_BY = 'prepared_by';
    public const ROLE_REVIEWED_BY = 'reviewed_by';
    public const ROLE_ATTESTED_BY = 'attested_by';
    public const ROLE_PRESIDENT   = 'president';

    protected $table = 'signatories';

    protected $fillable = [
        'department_id',
        'role_key',
        'full_name',
        'designation',
        'updated_by',
    ];

    public function department()
    {
        return $this->belongsTo(Department::class, 'department_id', 'department_id');
    }

    public static function defaultDesignation(string $roleKey): string
    {
        return match ($roleKey) {
            self::ROLE_PREPARED_BY => '(Unit Head)',
            self::ROLE_REVIEWED_BY => '(Dean/Director)',
            self::ROLE_ATTESTED_BY => 'Program (VP)',
            self::ROLE_PRESIDENT   => 'President',
            default                => '',
        };
    }

    public static function formatSlot(?self $record, string $roleKey): array
    {
        $fullName = trim((string) ($record->full_name ?? ''));
        $designation = trim((string) ($record->designation ?? ''));

        return [
            'id'          => $record?->id,
            'full_name'   => $fullName,
            'designation' => $designation !== '' ? $designation : self::defaultDesignation($roleKey),
        ];
    }

    public static function getGlobalPayload(): array
    {
        $records = self::whereNull('department_id')
            ->whereIn('role_key', [
                self::ROLE_PREPARED_BY,
                self::ROLE_REVIEWED_BY,
                self::ROLE_ATTESTED_BY,
                self::ROLE_PRESIDENT,
            ])
            ->orderBy('id', 'asc')
            ->get()
            ->keyBy('role_key');

        return [
            self::ROLE_PREPARED_BY => self::formatSlot($records->get(self::ROLE_PREPARED_BY), self::ROLE_PREPARED_BY),
            self::ROLE_REVIEWED_BY => self::formatSlot($records->get(self::ROLE_REVIEWED_BY), self::ROLE_REVIEWED_BY),
            self::ROLE_ATTESTED_BY => self::formatSlot($records->get(self::ROLE_ATTESTED_BY), self::ROLE_ATTESTED_BY),
            self::ROLE_PRESIDENT   => self::formatSlot($records->get(self::ROLE_PRESIDENT), self::ROLE_PRESIDENT),
        ];
    }

    public static function resolveForDepartment(
        ?int $departmentId = null,
        array $overrides = [],
        bool $allowInstitutionalOverrides = false
    ): array {
        $global = self::getGlobalPayload();

        return [
            self::ROLE_PREPARED_BY => [
                'full_name'   => $global[self::ROLE_PREPARED_BY]['full_name'],
                'designation' => $global[self::ROLE_PREPARED_BY]['designation'],
            ],
            self::ROLE_REVIEWED_BY => [
                'full_name'   => $global[self::ROLE_REVIEWED_BY]['full_name'],
                'designation' => $global[self::ROLE_REVIEWED_BY]['designation'],
            ],
            self::ROLE_ATTESTED_BY => [
                'full_name'   => $global[self::ROLE_ATTESTED_BY]['full_name'],
                'designation' => $global[self::ROLE_ATTESTED_BY]['designation'],
            ],
            self::ROLE_PRESIDENT => [
                'full_name'   => $global[self::ROLE_PRESIDENT]['full_name'],
                'designation' => $global[self::ROLE_PRESIDENT]['designation'],
            ],
        ];
    }

    public static function getManagementPayloadForAdmin(): array
    {
        $global = self::getGlobalPayload();

        $departments = Department::orderBy('department_name', 'asc')
            ->get(['department_id', 'department_name']);

        $byDepartment = [];
        foreach ($departments as $dept) {
            $byDepartment[(string) $dept->department_id] = [
                'department_id'   => $dept->department_id,
                'department_name' => $dept->department_name,
                'vp_signatory_id' => $global[self::ROLE_ATTESTED_BY]['id'],
                'prepared_by'     => $global[self::ROLE_PREPARED_BY],
                'reviewed_by'     => $global[self::ROLE_REVIEWED_BY],
                'attested_by'     => $global[self::ROLE_ATTESTED_BY],
            ];
        }

        return array_merge($global, [
            'vps'          => $global[self::ROLE_ATTESTED_BY]['full_name'] !== '' ? [$global[self::ROLE_ATTESTED_BY]] : [],
            'byDepartment' => $byDepartment,
        ]);
    }

    public static function getManagementPayloadForFocalPerson(?int $departmentId = null): array
    {
        $departmentName = $departmentId
            ? (Department::where('department_id', $departmentId)->value('department_name') ?? 'My Department')
            : 'All Departments';

        return array_merge(self::getGlobalPayload(), [
            'department_id'   => $departmentId,
            'department_name' => $departmentName,
        ]);
    }

    public static function upsertGlobalSignatories(array $data, ?int $userId): void
    {
        DB::transaction(function () use ($data, $userId) {
            $roles = [
                self::ROLE_PREPARED_BY,
                self::ROLE_REVIEWED_BY,
                self::ROLE_ATTESTED_BY,
                self::ROLE_PRESIDENT,
            ];

            foreach ($roles as $roleKey) {
                $fullName = trim((string) ($data[$roleKey]['full_name'] ?? ''));
                $designation = trim((string) ($data[$roleKey]['designation'] ?? ''));

                if ($fullName === '') {
                    self::whereNull('department_id')
                        ->where('role_key', $roleKey)
                        ->delete();
                } else {
                    self::updateOrCreate(
                        [
                            'department_id' => null,
                            'role_key'      => $roleKey,
                        ],
                        [
                            'full_name'   => $fullName,
                            'designation' => $designation !== '' ? $designation : self::defaultDesignation($roleKey),
                            'updated_by'  => $userId,
                        ]
                    );
                }
            }

            // Clean up legacy per-department signatory rows so all offices read the global set
            self::whereNotNull('department_id')->delete();
            Department::whereNotNull('vp_signatory_id')->update(['vp_signatory_id' => null]);
        });
    }

    public static function upsertPresident(string $fullName, ?string $designation, ?int $userId): ?self
    {
        $cleanName = trim($fullName);
        $cleanDesignation = trim((string) $designation);

        if ($cleanName === '') {
            self::whereNull('department_id')
                ->where('role_key', self::ROLE_PRESIDENT)
                ->delete();
            return null;
        }

        return self::updateOrCreate(
            [
                'department_id' => null,
                'role_key'      => self::ROLE_PRESIDENT,
            ],
            [
                'full_name'   => $cleanName,
                'designation' => $cleanDesignation !== '' ? $cleanDesignation : self::defaultDesignation(self::ROLE_PRESIDENT),
                'updated_by'  => $userId,
            ]
        );
    }

    public static function createVp(string $fullName, ?string $designation, ?int $userId): self
    {
        $cleanDesignation = trim((string) $designation);

        return self::create([
            'department_id' => null,
            'role_key'      => self::ROLE_ATTESTED_BY,
            'full_name'     => trim($fullName),
            'designation'   => $cleanDesignation !== '' ? $cleanDesignation : self::defaultDesignation(self::ROLE_ATTESTED_BY),
            'updated_by'    => $userId,
        ]);
    }

    public static function updateVp(int $id, string $fullName, ?string $designation, ?int $userId): self
    {
        $vp = self::where('id', $id)
            ->whereNull('department_id')
            ->where('role_key', self::ROLE_ATTESTED_BY)
            ->firstOrFail();

        $cleanDesignation = trim((string) $designation);

        $vp->update([
            'full_name'   => trim($fullName),
            'designation' => $cleanDesignation !== '' ? $cleanDesignation : self::defaultDesignation(self::ROLE_ATTESTED_BY),
            'updated_by'  => $userId,
        ]);

        return $vp;
    }
}