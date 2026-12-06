<?php

namespace App\Http\Controllers;

use App\Http\Requests\ManageInstitutionalSignatoryRequest;
use App\Http\Requests\UpdateDepartmentSignatoriesRequest;
use App\Models\AuditLog;
use App\Models\Department;
use App\Models\Signatory;
use Illuminate\Http\RedirectResponse;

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
        $isAdmin = $this->isAdminRole();
        $departmentId = (int) $validated['department_id'];

        Signatory::upsertDepartmentSignatories(
            $departmentId,
            $validated,
            $isAdmin,
            auth()->id()
        );

        $departmentName = Department::where('department_id', $departmentId)->value('department_name') ?? "Department #{$departmentId}";

        AuditLog::logAction(
            'Updated',
            'Report Signatories',
            "Updated report signatories for {$departmentName}."
        );

        return back()->with('success', "Signatories for {$departmentName} saved successfully.");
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

        return back()->with('success', "Program VP \"{$vpName}\" removed.");
    }
}