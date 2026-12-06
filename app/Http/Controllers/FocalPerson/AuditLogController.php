<?php

namespace App\Http\Controllers\FocalPerson;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\AuditLog;
use Inertia\Inertia;
use Illuminate\Support\Facades\Auth;

class AuditLogController extends Controller
{
    public function index(Request $request)
    {
        $user = Auth::user();
        $departmentId = (int) $user->department_id;
        $filters = $request->only(['search', 'role', 'module', 'date_from', 'date_to']);

        // Delegate department & view scoping plus query filtering to the Fat Model
        $logs = AuditLog::visibleToFocalDepartment($departmentId)
            ->with('account:user_id,firstname,lastname,role,email')
            ->filter($filters)
            ->orderBy('created_at', 'desc')
            ->paginate(15)
            ->withQueryString();

        return Inertia::render('FocalPerson/AuditLogs', [
            'logs'    => $logs,
            'modules' => AuditLog::getDistinctModulesForDepartment($departmentId),
            'filters' => $filters
        ]);
    }

    public function clear()
    {
        $user = Auth::user();
        abort_unless($user && $user->department_id, 403);

        AuditLog::clearDepartmentLogs((int) $user->department_id);

        return redirect()->back()->with('success', 'All department audit logs have been successfully cleared from your view.');
    }
}