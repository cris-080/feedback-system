<?php

namespace App\Http\Controllers;

use App\Events\SystemDataUpdated;
use App\Http\Requests\ManageInstitutionalSignatoryRequest;
use App\Http\Requests\UpdateDepartmentSignatoriesRequest;
use App\Models\AuditLog;
use App\Models\Department;
use App\Models\Signatory;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\Log;

class SignatoryController extends Controller
{
 private function isAdminRole(): bool
    {
        $role = strtolower(trim((string) (auth()->user()->role ?? '')));
        return in_array($role, ['superadmin', 'feedback committee', 'feedbackcommittee'], true);
    }

    private function isFocalPersonRole(): bool
    {
        $role = strtolower(trim((string) (auth()->user()->role ?? '')));
        return in_array($role, ['focal person', 'focalperson'], true);
    }

    public function saveDepartment(UpdateDepartmentSignatoriesRequest $request): RedirectResponse
    {
        $validated = $request->validated();

        if ($this->isAdminRole()) {
            $departmentId = $request->filled('department_id') ? (int) $validated['department_id'] : null;

            Signatory::upsertDepartmentSignatories($departmentId, $validated, auth()->id());

            if (array_key_exists('president', $validated)) {
                Signatory::upsertPresident(
                    (string) ($validated['president']['full_name'] ?? ''),
                    $validated['president']['designation'] ?? 'President',
                    auth()->id()
                );
            }

            $scopeName = $departmentId
                ? (Department::where('department_id', $departmentId)->value('department_name') ?? "Department #{$departmentId}")
                : 'University-Wide Summary (Global Reports)';

            AuditLog::logAction(
                'Updated',
                'Report Signatories',
                "Updated report signatories for {$scopeName}."
            );

            $this->broadcastSafe('superadmin', $departmentId);
            $this->broadcastSafe('feedbackcommittee', $departmentId);
            if ($departmentId !== null) {
                $this->broadcastSafe('focalperson', $departmentId);
            }

            return back()->with('success', "Report signatories saved for {$scopeName}.");
        }

        if ($this->isFocalPersonRole()) {
            $departmentId = (int) (auth()->user()->department_id ?? 0);
            if ($departmentId <= 0) {
                abort(403, 'No department assigned to your account.');
            }

            // Focal Persons manage signatories specific to their own office only; University President stays locked.
            unset($validated['president']);

            Signatory::upsertDepartmentSignatories($departmentId, $validated, auth()->id());

            $scopeName = Department::where('department_id', $departmentId)->value('department_name') ?? 'My Department';

            AuditLog::logAction(
                'Updated',
                'Report Signatories',
                "Updated departmental report signatories for {$scopeName}."
            );

            $this->broadcastSafe('focalperson', $departmentId);
            $this->broadcastSafe('feedbackcommittee', $departmentId);
            $this->broadcastSafe('superadmin', $departmentId);

            return back()->with('success', "Report signatories saved for {$scopeName}.");
        }

        abort(403, 'Unauthorized action.');
    }
    public function savePresident(ManageInstitutionalSignatoryRequest $request): RedirectResponse
    {
        $validated = $request->validated();

        Signatory::upsertPresident(
            (string) ($validated['full_name'] ?? ''),
            $validated['designation'] ?? 'President',
            auth()->id()
        );

        AuditLog::logAction(
            'Updated',
            'Report Signatories',
            'Updated University President signatory record.'
        );

        $this->broadcastSafe('all', null);

        return back()->with('success', 'University President signatory updated successfully.');
    }

    public function storeVp(ManageInstitutionalSignatoryRequest $request): RedirectResponse
    {
        $validated = $request->validated();

        $vp = Signatory::createVp(
            $validated['full_name'],
            $validated['designation'] ?? 'Program (VP)',
            auth()->id()
        );

        AuditLog::logAction(
            'Created',
            'Report Signatories',
            "Added Program VP signatory: {$vp->full_name} ({$vp->designation})."
        );

        return back()->with('success', "Program VP \"{$vp->full_name}\" added.");
    }

    public function updateVp(ManageInstitutionalSignatoryRequest $request, int $id): RedirectResponse
    {
        $validated = $request->validated();

        $vp = Signatory::updateVp(
            $id,
            $validated['full_name'],
            $validated['designation'] ?? 'Program (VP)',
            auth()->id()
        );

        AuditLog::logAction(
            'Updated',
            'Report Signatories',
            "Updated Program VP signatory: {$vp->full_name} ({$vp->designation})."
        );

        $this->broadcastSafe('all', null);

        return back()->with('success', "Program VP \"{$vp->full_name}\" updated.");
    }

    public function destroyVp(int $id): RedirectResponse
    {
        if (!$this->isAdminRole()) {
            abort(403, 'Unauthorized action.');
        }

        $vp = Signatory::where('id', $id)
            ->whereNull('department_id')
            ->where('role_key', Signatory::ROLE_ATTESTED_BY)
            ->firstOrFail();

        $vpName = $vp->full_name;
        $vp->delete();

        AuditLog::logAction(
            'Deleted',
            'Report Signatories',
            "Removed Program VP signatory: {$vpName}."
        );

        $this->broadcastSafe('all', null);

        return back()->with('success', "Program VP \"{$vpName}\" removed.");
    }

    private function broadcastSafe(string $targetRole, $departmentId = null): void
    {
        try {
            event(new SystemDataUpdated($targetRole, $departmentId));
        } catch (\Throwable $e) {
            Log::warning("Signatory broadcast failed for {$targetRole}: " . $e->getMessage());
        }
    }
}