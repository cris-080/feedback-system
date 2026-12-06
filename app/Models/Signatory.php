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

    public static function resolveForDepartment(
        ?int $departmentId,
        array $overrides = [],
        bool $allowInstitutionalOverrides = false
    ): array {
        $preparedRecord = null;
        $reviewedRecord = null;
        $attestedRecord = null;

        if ($departmentId !== null) {
            $deptSignatories = self::where('department_id', $departmentId)
                ->whereIn('role_key', [self::ROLE_PREPARED_BY, self::ROLE_REVIEWED_BY])
                ->get()
                ->keyBy('role_key');

            $preparedRecord = $deptSignatories->get(self::ROLE_PREPARED_BY);
            $reviewedRecord = $deptSignatories->get(self::ROLE_REVIEWED_BY);

            $department = Department::with('vpSignatory')->find($departmentId);
            if ($department?->vpSignatory && $department->vpSignatory->role_key === self::ROLE_ATTESTED_BY) {
                $attestedRecord = $department->vpSignatory;
            }
        }

        $presidentRecord = self::whereNull('department_id')
            ->where('role_key', self::ROLE_PRESIDENT)
            ->first();

        $resolved = [
            self::ROLE_PREPARED_BY => self::formatSlot($preparedRecord, self::ROLE_PREPARED_BY),
            self::ROLE_REVIEWED_BY => self::formatSlot($reviewedRecord, self::ROLE_REVIEWED_BY),
            self::ROLE_ATTESTED_BY => self::formatSlot($attestedRecord, self::ROLE_ATTESTED_BY),
            self::ROLE_PRESIDENT   => self::formatSlot($presidentRecord, self::ROLE_PRESIDENT),
        ];

        $allowedOverrideKeys = $allowInstitutionalOverrides
            ? [self::ROLE_PREPARED_BY, self::ROLE_REVIEWED_BY, self::ROLE_ATTESTED_BY, self::ROLE_PRESIDENT]
            : [self::ROLE_PREPARED_BY, self::ROLE_REVIEWED_BY];

        foreach ($allowedOverrideKeys as $roleKey) {
            if (!isset($overrides[$roleKey]) || !is_array($overrides[$roleKey])) {
                continue;
            }

            if (array_key_exists('full_name', $overrides[$roleKey])) {
                $overrideName = trim((string) $overrides[$roleKey]['full_name']);
                if ($overrideName !== '') {
                    $resolved[$roleKey]['full_name'] = $overrideName;
                }
            }

            if (array_key_exists('designation', $overrides[$roleKey])) {
                $overrideDesignation = trim((string) $overrides[$roleKey]['designation']);
                if ($overrideDesignation !== '') {
                    $resolved[$roleKey]['designation'] = $overrideDesignation;
                }
            }
        }

        return [
            self::ROLE_PREPARED_BY => [
                'full_name'   => $resolved[self::ROLE_PREPARED_BY]['full_name'],
                'designation' => $resolved[self::ROLE_PREPARED_BY]['designation'],
            ],
            self::ROLE_REVIEWED_BY => [
                'full_name'   => $resolved[self::ROLE_REVIEWED_BY]['full_name'],
                'designation' => $resolved[self::ROLE_REVIEWED_BY]['designation'],
            ],
            self::ROLE_ATTESTED_BY => [
                'full_name'   => $resolved[self::ROLE_ATTESTED_BY]['full_name'],
                'designation' => $resolved[self::ROLE_ATTESTED_BY]['designation'],
            ],
            self::ROLE_PRESIDENT => [
                'full_name'   => $resolved[self::ROLE_PRESIDENT]['full_name'],
                'designation' => $resolved[self::ROLE_PRESIDENT]['designation'],
            ],
        ];
    }

    public static function getManagementPayloadForAdmin(): array
    {
        $president = self::whereNull('department_id')
            ->where('role_key', self::ROLE_PRESIDENT)
            ->first();

        $vps = self::whereNull('department_id')
            ->where('role_key', self::ROLE_ATTESTED_BY)
            ->orderBy('full_name', 'asc')
            ->get(['id', 'full_name', 'designation'])
            ->map(fn ($vp) => [
                'id'          => $vp->id,
                'full_name'   => $vp->full_name,
                'designation' => $vp->designation ?: self::defaultDesignation(self::ROLE_ATTESTED_BY),
            ])
            ->values()
            ->all();

        $deptRecords = self::whereNotNull('department_id')
            ->whereIn('role_key', [self::ROLE_PREPARED_BY, self::ROLE_REVIEWED_BY])
            ->get()
            ->groupBy('department_id');

        $departments = Department::with('vpSignatory')
            ->orderBy('department_name', 'asc')
            ->get(['department_id', 'department_name', 'vp_signatory_id']);

        $byDepartment = [];
        foreach ($departments as $dept) {
            $records = ($deptRecords->get($dept->department_id) ?? collect())->keyBy('role_key');

            $byDepartment[(string) $dept->department_id] = [
                'department_id'   => $dept->department_id,
                'department_name' => $dept->department_name,
                'vp_signatory_id' => $dept->vp_signatory_id,
                'prepared_by'     => self::formatSlot($records->get(self::ROLE_PREPARED_BY), self::ROLE_PREPARED_BY),
                'reviewed_by'     => self::formatSlot($records->get(self::ROLE_REVIEWED_BY), self::ROLE_REVIEWED_BY),
                'attested_by'     => self::formatSlot($dept->vpSignatory, self::ROLE_ATTESTED_BY),
            ];
        }

        return [
            'president'    => self::formatSlot($president, self::ROLE_PRESIDENT),
            'vps'          => $vps,
            'byDepartment' => $byDepartment,
        ];
    }

    public static function getManagementPayloadForFocalPerson(int $departmentId): array
    {
        $department = Department::with('vpSignatory')->find($departmentId);

        $records = self::where('department_id', $departmentId)
            ->whereIn('role_key', [self::ROLE_PREPARED_BY, self::ROLE_REVIEWED_BY])
            ->get()
            ->keyBy('role_key');

        $president = self::whereNull('department_id')
            ->where('role_key', self::ROLE_PRESIDENT)
            ->first();

        return [
            'department_id'   => $departmentId,
            'department_name' => $department?->department_name ?? 'My Department',
            'prepared_by'     => self::formatSlot($records->get(self::ROLE_PREPARED_BY), self::ROLE_PREPARED_BY),
            'reviewed_by'     => self::formatSlot($records->get(self::ROLE_REVIEWED_BY), self::ROLE_REVIEWED_BY),
            'attested_by'     => self::formatSlot($department?->vpSignatory, self::ROLE_ATTESTED_BY),
            'president'       => self::formatSlot($president, self::ROLE_PRESIDENT),
        ];
    }

    public static function upsertDepartmentSignatories(
        int $departmentId,
        array $data,
        bool $canAssignVp,
        ?int $userId
    ): void {
        DB::transaction(function () use ($departmentId, $data, $canAssignVp, $userId) {
            foreach ([self::ROLE_PREPARED_BY, self::ROLE_REVIEWED_BY] as $roleKey) {
                $fullName = trim((string) ($data[$roleKey]['full_name'] ?? ''));
                $designation = trim((string) ($data[$roleKey]['designation'] ?? ''));

                if ($fullName === '') {
                    self::where('department_id', $departmentId)
                        ->where('role_key', $roleKey)
                        ->delete();
                } else {
                    self::updateOrCreate(
                        [
                            'department_id' => $departmentId,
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

            if ($canAssignVp && array_key_exists('vp_signatory_id', $data)) {
                $vpId = $data['vp_signatory_id'] ?: null;

                if ($vpId !== null) {
                    $validVp = self::where('id', $vpId)
                        ->whereNull('department_id')
                        ->where('role_key', self::ROLE_ATTESTED_BY)
                        ->exists();

                    if (!$validVp) {
                        $vpId = null;
                    }
                }

                Department::where('department_id', $departmentId)
                    ->update(['vp_signatory_id' => $vpId]);
            }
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