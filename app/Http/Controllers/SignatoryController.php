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

    public function saveDepartment(UpdateDepartmentSignatoriesRequest $request): RedirectResponse
    {
        $validated = $request->validated();

        Signatory::upsertGlobalSignatories(
            $validated,
            auth()->id()
        );

        AuditLog::logAction(
            'Updated',
            'Report Signatories',
            'Updated global report signatories across all offices and reports.'
        );

        $this->broadcastSafe('all', null);

        return back()->with('success', 'Global report signatories saved across all offices and reports.');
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