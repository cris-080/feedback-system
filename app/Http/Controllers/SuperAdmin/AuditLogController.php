<?php

namespace App\Http\Controllers\SuperAdmin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\AuditLog;
use Inertia\Inertia;

class AuditLogController extends Controller
{
    public function index(Request $request)
    {
        $role = strtolower(trim(auth()->user()->role ?? ''));
        $filters = $request->only(['search', 'role', 'module', 'date_from', 'date_to']);

        $logs = AuditLog::visibleToRole($role)
            ->with('account:user_id,firstname,lastname,role,email')
            ->filter($filters)
            ->orderBy('created_at', 'desc')
            ->paginate(15)
            ->withQueryString();

        return Inertia::render('SuperAdmin/AuditLogs', [
            'logs'    => $logs,
            'modules' => AuditLog::getDistinctModules($role),
            'filters' => $filters
        ]);
    }

    public function clear()
    {
        $role = strtolower(trim(auth()->user()->role ?? ''));
        AuditLog::clearAllLogs($role);

        return redirect()->back()->with('success', 'All system audit logs have been successfully cleared from your view.');
    }
}