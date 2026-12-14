<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\DB;

class Signatory extends Model
{
    public const ROLE_PREPARED_BY   = 'prepared_by';
    public const ROLE_REVIEWED_BY   = 'reviewed_by';
    public const ROLE_ATTESTED_BY   = 'attested_by';
    public const ROLE_PRESIDENT     = 'president';
    public const META_DELETED_SLOTS = 'deleted_slots';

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

    public static function defaultLabel(string $roleKey): string
    {
        return match ($roleKey) {
            self::ROLE_PREPARED_BY => 'Prepared by (Unit Head)',
            self::ROLE_REVIEWED_BY => 'Reviewed by (Dean / Director)',
            self::ROLE_ATTESTED_BY => 'Attested: Program (VP)',
            self::ROLE_PRESIDENT   => 'University President (All Reports)',
            default                => 'Additional Signatory',
        };
    }

    public static function defaultSlotHint(string $roleKey): string
    {
        return match ($roleKey) {
            self::ROLE_PREPARED_BY => 'Top-Left Slot',
            self::ROLE_REVIEWED_BY => 'Bottom-Left Slot',
            self::ROLE_ATTESTED_BY => 'Top-Right Slot',
            self::ROLE_PRESIDENT   => 'Bottom-Right Slot',
            default                => 'Custom Signatory',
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

    public static function getPresidentSlot(): array
    {
        $president = self::whereNull('department_id')
            ->where('role_key', self::ROLE_PRESIDENT)
            ->orderBy('id', 'asc')
            ->first();

        return self::formatSlot($president, self::ROLE_PRESIDENT);
    }

    private static function buildScopePayload(?int $departmentId): array
    {
        $query = self::orderBy('id', 'asc');
        if ($departmentId === null) {
            $query->whereNull('department_id');
        } else {
            $query->where('department_id', $departmentId);
        }

        $rows = $query->get();
        $byRole = $rows->keyBy('role_key');

        $deletedMeta = $byRole->get(self::META_DELETED_SLOTS);
        $deletedSlots = $deletedMeta
            ? array_filter(array_map('trim', explode(',', (string) $deletedMeta->full_name)))
            : [];

        $standardRoles = [
            self::ROLE_PREPARED_BY,
            self::ROLE_REVIEWED_BY,
            self::ROLE_ATTESTED_BY,
        ];

        $fields = [];
        foreach ($standardRoles as $roleKey) {
            if (in_array($roleKey, $deletedSlots, true)) {
                continue;
            }
            $slot = self::formatSlot($byRole->get($roleKey), $roleKey);
            $fields[] = [
                'id'          => $slot['id'] ?? $roleKey,
                'key'         => $roleKey,
                'label'       => self::defaultLabel($roleKey),
                'slot_hint'   => self::defaultSlotHint($roleKey),
                'full_name'   => $slot['full_name'],
                'designation' => $slot['designation'],
                'is_custom'   => false,
            ];
        }

        $customIndex = 1;
        foreach ($rows as $row) {
            $rk = (string) $row->role_key;
            if (!str_starts_with($rk, 'custom_')) {
                continue;
            }

            $parts = explode('::', $rk, 2);
            $label = isset($parts[1]) && trim($parts[1]) !== ''
                ? trim($parts[1])
                : "Additional Signatory #{$customIndex}";

            $fields[] = [
                'id'          => $row->id,
                'key'         => $parts[0],
                'label'       => $label,
                'slot_hint'   => "Custom Field #{$customIndex}",
                'full_name'   => trim((string) ($row->full_name ?? '')),
                'designation' => trim((string) ($row->designation ?? '')),
                'is_custom'   => true,
            ];
            $customIndex++;
        }

        return [
            self::ROLE_PREPARED_BY => self::formatSlot($byRole->get(self::ROLE_PREPARED_BY), self::ROLE_PREPARED_BY),
            self::ROLE_REVIEWED_BY => self::formatSlot($byRole->get(self::ROLE_REVIEWED_BY), self::ROLE_REVIEWED_BY),
            self::ROLE_ATTESTED_BY => self::formatSlot($byRole->get(self::ROLE_ATTESTED_BY), self::ROLE_ATTESTED_BY),
            self::ROLE_PRESIDENT   => self::getPresidentSlot(),
            'fields'               => $fields,
        ];
    }

    public static function getGlobalPayload(): array
    {
        return self::buildScopePayload(null);
    }

    public static function getDepartmentPayload(int $departmentId): array
    {
        return self::buildScopePayload($departmentId);
    }

    public static function resolveForDepartment(
        ?int $departmentId = null,
        array $overrides = [],
        bool $allowInstitutionalOverrides = false
    ): array {
        $resolved = ($departmentId !== null && $departmentId > 0)
            ? self::getDepartmentPayload($departmentId)
            : self::getGlobalPayload();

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
            'fields' => $resolved['fields'] ?? [],
        ];
    }

    public static function getManagementPayloadForAdmin(): array
    {
        $global = self::getGlobalPayload();

        $departments = Department::orderBy('department_name', 'asc')
            ->get(['department_id', 'department_name']);

        $byDepartment = [];
        foreach ($departments as $dept) {
            $deptPayload = self::getDepartmentPayload((int) $dept->department_id);
            $byDepartment[(string) $dept->department_id] = [
                'department_id'   => $dept->department_id,
                'department_name' => $dept->department_name,
                'vp_signatory_id' => $deptPayload[self::ROLE_ATTESTED_BY]['id'],
                'prepared_by'     => $deptPayload[self::ROLE_PREPARED_BY],
                'reviewed_by'     => $deptPayload[self::ROLE_REVIEWED_BY],
                'attested_by'     => $deptPayload[self::ROLE_ATTESTED_BY],
                'fields'          => $deptPayload['fields'],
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
            : 'My Department';

        $payload = ($departmentId !== null && $departmentId > 0)
            ? self::getDepartmentPayload($departmentId)
            : self::getGlobalPayload();

        return array_merge($payload, [
            'department_id'   => $departmentId,
            'department_name' => $departmentName,
        ]);
    }

    public static function upsertDepartmentSignatories(?int $departmentId, array $data, ?int $userId): void
    {
        DB::transaction(function () use ($departmentId, $data, $userId) {
            $scopeQuery = function () use ($departmentId) {
                $q = self::query();
                return $departmentId === null
                    ? $q->whereNull('department_id')
                    : $q->where('department_id', $departmentId);
            };

            // Dynamic ordered fields list (from SignatoryManagerModal)
            if (array_key_exists('fields', $data) && is_array($data['fields'])) {
                $standardRoles = [
                    self::ROLE_PREPARED_BY,
                    self::ROLE_REVIEWED_BY,
                    self::ROLE_ATTESTED_BY,
                ];

                $scopeQuery()
                    ->where('role_key', '!=', self::ROLE_PRESIDENT)
                    ->delete();

                $presentStandardKeys = [];
                $customCounter = 1;

                foreach ($data['fields'] as $field) {
                    $key = trim((string) ($field['key'] ?? ''));
                    $label = trim((string) ($field['label'] ?? ''));
                    $fullName = trim((string) ($field['full_name'] ?? ''));
                    $designation = trim((string) ($field['designation'] ?? ''));
                    $isCustom = (bool) ($field['is_custom'] ?? !in_array($key, $standardRoles, true));

                    if (!$isCustom && in_array($key, $standardRoles, true)) {
                        $presentStandardKeys[] = $key;
                        if ($fullName !== '') {
                            self::create([
                                'department_id' => $departmentId,
                                'role_key'      => $key,
                                'full_name'     => $fullName,
                                'designation'   => $designation !== '' ? $designation : self::defaultDesignation($key),
                                'updated_by'    => $userId,
                            ]);
                        }
                    } else {
                        $cleanLabel = mb_substr($label !== '' ? $label : "Additional Signatory #{$customCounter}", 0, 200);
                        self::create([
                            'department_id' => $departmentId,
                            'role_key'      => "custom_{$customCounter}::{$cleanLabel}",
                            'full_name'     => $fullName,
                            'designation'   => $designation,
                            'updated_by'    => $userId,
                        ]);
                        $customCounter++;
                    }
                }

                $deletedSlots = array_values(array_diff($standardRoles, $presentStandardKeys));
                if (!empty($deletedSlots)) {
                    self::create([
                        'department_id' => $departmentId,
                        'role_key'      => self::META_DELETED_SLOTS,
                        'full_name'     => implode(',', $deletedSlots),
                        'designation'   => 'system_meta',
                        'updated_by'    => $userId,
                    ]);
                }

                return;
            }

            // Legacy payload fallback
            $officeRoles = [
                self::ROLE_PREPARED_BY,
                self::ROLE_REVIEWED_BY,
                self::ROLE_ATTESTED_BY,
            ];

            foreach ($officeRoles as $roleKey) {
                if (!array_key_exists($roleKey, $data)) {
                    continue;
                }

                $fullName = trim((string) ($data[$roleKey]['full_name'] ?? ''));
                $designation = trim((string) ($data[$roleKey]['designation'] ?? ''));

                if ($fullName === '') {
                    $scopeQuery()->where('role_key', $roleKey)->delete();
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
        });
    }

    public static function upsertGlobalSignatories(array $data, ?int $userId): void
    {
        self::upsertDepartmentSignatories(null, $data, $userId);

        if (array_key_exists(self::ROLE_PRESIDENT, $data)) {
            self::upsertPresident(
                (string) ($data[self::ROLE_PRESIDENT]['full_name'] ?? ''),
                $data[self::ROLE_PRESIDENT]['designation'] ?? self::defaultDesignation(self::ROLE_PRESIDENT),
                $userId
            );
        }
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