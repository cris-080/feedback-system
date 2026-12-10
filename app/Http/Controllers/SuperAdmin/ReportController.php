<?php

namespace App\Http\Controllers\SuperAdmin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use App\Models\Report;
use App\Models\Department;
use App\Events\SystemDataUpdated;
use App\Services\ReportGenerationService;
use Illuminate\Support\Facades\File;
use App\Services\DocumentGenerationService;
use App\Models\AuditLog;
use App\Models\Signatory;
use Inertia\Inertia;

class ReportController extends Controller
{
    /**
     * @var DocumentGenerationService
     */
    protected $documentService;

    public function __construct(DocumentGenerationService $documentService)
    {
        $this->documentService = $documentService;
    }

    private function getRoutePrefix(): string
    {
        $role = strtolower(trim(auth()->user()->role ?? ''));
        return in_array($role, ['feedback committee', 'feedbackcommittee']) ? 'feedback_committee' : 'superadmin';
    }

    public function index(Request $request)
    {
        $departments = $this->getDepartmentsWithTemplateType();
        $search      = trim((string) $request->query('search', ''));
        $deptFilter  = $request->query('department', 'all');
        $preset      = $request->query('preset', '');
        $reportType  = $request->query('report_type', '');
        $status      = $request->query('status', '');
        $sort        = $request->query('sort', 'newest');

        // Base query for active (non-archived) reports
        $baseQuery = Report::query();

        if (Schema::hasColumn('reports', 'deleted_at')) {
            $baseQuery->whereNull('deleted_at');
        }

        $baseQuery->where(function ($q) {
            $q->whereNull('report_data->metadata->is_deleted')
              ->orWhere('report_data->metadata->is_deleted', false);
        });

        // Live badge counts for Quick View preset pills
        $counts = [
            'all'            => (clone $baseQuery)->count(),
            'pending_review' => (clone $baseQuery)->whereNotNull('department_id')->where('status', 'Submitted')->count(),
            'global'         => (clone $baseQuery)->whereNull('department_id')->count(),
            'approved'       => (clone $baseQuery)->where('status', 'Approved')->count(),
            'returned'       => (clone $baseQuery)->where('status', 'Returned')->count(),
            'drafts'         => (clone $baseQuery)->whereNotNull('department_id')->where('status', 'Draft')->count(),
        ];

        $query = (clone $baseQuery)->with(['department', 'generator']);

        // 1. One-click Preset Filters
        if ($preset === 'pending_review') {
            $query->whereNotNull('department_id')->where('status', 'Submitted');
        } elseif ($preset === 'global') {
            $query->whereNull('department_id');
        } elseif ($preset === 'approved') {
            $query->where('status', 'Approved');
        } elseif ($preset === 'returned') {
            $query->where('status', 'Returned');
        } elseif ($preset === 'drafts') {
            $query->whereNotNull('department_id')->where('status', 'Draft');
        } elseif ($preset === 'this_month') {
            $query->whereYear('created_at', now()->year)
                  ->whereMonth('created_at', now()->month);
        }

        // 2. Scope / Department Filter
        if ($deptFilter === 'global') {
            $query->whereNull('department_id');
        } elseif ($deptFilter !== 'all' && $deptFilter !== '') {
            $query->where('department_id', $deptFilter);
        }

        // 3. Template Type Filter (CC vs Non-CC)
        if (in_array($reportType, ['cc', 'non-cc'], true)) {
            $query->where('report_type', $reportType);
        }

        // 4. Pipeline Status Filter
        if (in_array($status, ['Draft', 'Submitted', 'Approved', 'Returned'], true)) {
            $query->where('status', $status);
        }

        // 5. Search Filter
        if ($search !== '') {
            $like = '%' . $search . '%';
            $hasReportNameCol = Schema::hasColumn('reports', 'report_name');

            $query->where(function ($q) use ($search, $like, $hasReportNameCol) {
                $q->where('id', 'LIKE', $like)
                  ->orWhere('report_type', 'LIKE', $like)
                  ->orWhere('start_date', 'LIKE', $like)
                  ->orWhere('end_date', 'LIKE', $like)
                  ->orWhereRaw("JSON_UNQUOTE(JSON_EXTRACT(report_data, '$.metadata.report_name')) LIKE ?", [$like])
                  ->orWhereRaw("JSON_UNQUOTE(JSON_EXTRACT(report_data, '$.metadata.department')) LIKE ?", [$like])
                  ->orWhereRaw("JSON_UNQUOTE(JSON_EXTRACT(report_data, '$.metadata.period')) LIKE ?", [$like])
                  ->orWhereHas('department', function ($dq) use ($like) {
                      $dq->where('department_name', 'LIKE', $like);
                  });

                if ($hasReportNameCol) {
                    $q->orWhere('report_name', 'LIKE', $like);
                }

                if (str_contains(strtolower('all departments'), strtolower($search))) {
                    $q->orWhereNull('department_id');
                }
            });
        }

        // 6. Sorting
        if ($sort === 'oldest') {
            $query->orderBy('created_at', 'asc');
        } elseif ($sort === 'period_desc') {
            $query->orderBy('end_date', 'desc')->orderBy('created_at', 'desc');
        } else {
            $query->orderBy('created_at', 'desc');
        }

        return Inertia::render('SuperAdmin/Reports', [
            'departments'     => $departments,
            'reports'         => $query->paginate(10)->withQueryString(),
            'counts'          => $counts,
            'signatoryConfig' => Signatory::getManagementPayloadForAdmin(),
            'filters'         => [
                'search'      => $search,
                'department'  => $deptFilter,
                'preset'      => $preset,
                'report_type' => $reportType,
                'status'      => $status,
                'sort'        => $sort,
            ],
        ]);
    }

    public function generate(Request $request, ReportGenerationService $reportService)
    {
        $validated = $request->validate([
            'report_name'                         => 'nullable|string|max:255',
            'department_id'                       => 'required',
            'start_date'                          => 'required|date',
            'end_date'                            => 'required|date|after_or_equal:start_date',
            'report_type'                         => 'required|in:cc,non-cc',
            'export_format'                       => 'nullable|in:pdf,excel,docx',
            'coverage_summary'                    => 'nullable|string|max:2000',
            'signatories'                         => 'nullable|array',
            'signatories.prepared_by.full_name'   => 'nullable|string|max:255',
            'signatories.prepared_by.designation' => 'nullable|string|max:255',
            'signatories.reviewed_by.full_name'   => 'nullable|string|max:255',
            'signatories.reviewed_by.designation' => 'nullable|string|max:255',
            'signatories.attested_by.full_name'   => 'nullable|string|max:255',
            'signatories.attested_by.designation' => 'nullable|string|max:255',
            'signatories.president.full_name'     => 'nullable|string|max:255',
            'signatories.president.designation'   => 'nullable|string|max:255',
        ]);

        $validated['export_format'] = $validated['export_format'] ?? 'docx';
        $validated['signatories'] = [];
        $validated['allow_institutional_signatory_overrides'] = false;

        $report = in_array($validated['department_id'], ['all_non_cc', 'all_cc'])
            ? $reportService->generateGlobalSnapshot($validated)
            : $reportService->generateLocalSnapshot($validated);

        if (!$report) {
            $typeLabel = strtoupper($validated['report_type']);
            return back()->withErrors([
                'error' => "No {$typeLabel} feedback data found for the selected target and date range. Please adjust your filters and try again.",
            ]);
        }

        try {
            $this->documentService->compileDocuments($report);
        } catch (\Throwable $e) {
            \Illuminate\Support\Facades\Log::error("Document pre-compile failed for Report {$report->id}: " . $e->getMessage());
        }

        AuditLog::logAction('Created', 'Reports', "Generated new report: {$report->report_data['metadata']['report_name']} (ID: {$report->id}).");
$this->broadcastSafe('superadmin',$validated['department_id']);
$this->broadcastSafe('feedbackcommittee',$validated['department_id']);

    return redirect()->route($this->getRoutePrefix() . '.reports.index')
        ->with('success', 'Report "' . $report->report_data['metadata']['report_name'] . '" compiled and saved to archive.');
}

public function checkReadiness(Request $request, ReportGenerationService $reportService)
{
    $validated = $request->validate([
        'department_id' => 'required|in:all_cc,all_non_cc',
        'start_date'    => 'required|date',
        'end_date'      => 'required|date|after_or_equal:start_date',
        'report_type'   => 'required|in:cc,non-cc',
    ]);

    return response()->json(
        $reportService->checkGlobalReadiness(
            $validated['department_id'],
            $validated['start_date'],
            $validated['end_date'],
            $validated['report_type']
        )
    );
}

public function batchGenerateDrafts(Request $request, ReportGenerationService $reportService)
{
    $validated = $request->validate([
        'department_id' => 'required|in:all_cc,all_non_cc',
        'start_date'    => 'required|date',
        'end_date'      => 'required|date|after_or_equal:start_date',
        'report_type'   => 'required|in:cc,non-cc',
    ]);

    $createdReports = $reportService->batchGenerateMissingDrafts($validated);

    foreach ($createdReports as $report) {
        try {
            $this->documentService->compileDocuments($report);
        } catch (\Throwable $e) {
            \Illuminate\Support\Facades\Log::error("Batch draft PDF pre-compile failed for Report {$report->id}: " . $e->getMessage());
        }

        if ($report->department_id) {
            $this->broadcastSafe('focalperson', $report->department_id);
        }
    }

    if (count($createdReports) > 0) {
        AuditLog::logAction(
            'Created',
            'Reports',
            'Batch-generated ' . count($createdReports) . " missing departmental draft report(s) ({$validated['start_date']} to {$validated['end_date']})."
        );
        $this->broadcastSafe('superadmin', null);
        $this->broadcastSafe('feedbackcommittee', null);
    }

    $updatedReadiness = $reportService->checkGlobalReadiness(
        $validated['department_id'],
        $validated['start_date'],
        $validated['end_date'],
        $validated['report_type']
    );

    return response()->json([
        'generated_count' => count($createdReports),
        'message'         => count($createdReports) > 0
            ? 'Generated ' . count($createdReports) . ' missing departmental draft report(s).'
            : 'No uncompiled active offices required new drafts.',
        'readiness'       => $updatedReadiness,
    ]);
}

public function approve($id)
{
    $report = Report::where('id', $id)->where('status', 'Submitted')->firstOrFail();$report->status = 'Approved';

    $reportData =$report->report_data ?? [];
    unset($reportData['metadata']['return_remarks'], $reportData['metadata']['returned_at']);$reportData['metadata']['approved_at'] = now()->toDateTimeString();
    $report->report_data =$reportData;
    $report->save();

    $reportName =$report->report_name ?? ($report->report_data['metadata']['report_name'] ?? "Report #{$report->id}");
    AuditLog::logAction('Approved', 'Reports', "Approved departmental report: {$reportName}");

    $this->broadcastSafe('focalperson',$report->department_id);
    $this->broadcastSafe('superadmin',$report->department_id);
    $this->broadcastSafe('feedbackcommittee',$report->department_id);

    return back()->with('success', 'Report has been officially approved.');
}

public function returnToSender(Request $request,$id)
{
    $request->validate(['remarks' => 'required|string']);

    $report = Report::where('id', $id)->where('status', 'Submitted')->firstOrFail();$report->status = 'Returned';

    $reportData =$report->report_data ?? [];
    $reportData['metadata']['return_remarks'] = $request->input('remarks');$reportData['metadata']['returned_at'] = now()->toDateTimeString();
    $report->report_data =$reportData;
    $report->save();

    $reportName =$report->report_name ?? ($report->report_data['metadata']['report_name'] ?? "Report #{$report->id}");
    AuditLog::logAction('Returned', 'Reports', "Returned report '{$reportName}' to Focal Person for revisions.");

    $this->broadcastSafe('focalperson',$report->department_id);
    $this->broadcastSafe('superadmin',$report->department_id);
    $this->broadcastSafe('feedbackcommittee',$report->department_id);

    return back()->with('success', 'Report returned to Focal Person successfully.');
}

public function destroy($id)
{
    $report = Report::findOrFail($id);
    $reportName =$report->report_name ?? ($report->report_data['metadata']['report_name'] ?? 'Unnamed Report');$report->archiveReport();
    
    AuditLog::logAction('Deleted', 'Reports', "Deleted report from archive: {$reportName} (ID: {$id}).");
    $this->broadcastReportMutation($report->department_id);

    return back()->with('success', 'Report removed from active archive.');
}

public function restore($id)
{
    $report = Report::findOrFail($id);$report->restoreFromArchive();

    $reportName = $report->report_name ?? ($report->report_data['metadata']['report_name'] ?? 'Unnamed Report');
    AuditLog::logAction('Restored', 'Reports', "Restored report from archive: {$reportName} (ID: {$id}).");
    $this->broadcastReportMutation($report->department_id);

    return back()->with('success', 'Report successfully restored to active dashboards.');
}

public function forceDelete($id)
{
    $report = Report::findOrFail($id);
    $departmentId =$report->department_id;
    $reportName = $report->report_name ?? ($report->report_data['metadata']['report_name'] ?? 'Unnamed Report');

    if (File::exists(storage_path("app/reports/{$report->id}.pdf"))) {
        File::delete(storage_path("app/reports/{$report->id}.pdf"));
    }
    if (File::exists(storage_path("app/reports/{$report->id}.docx"))) {
        File::delete(storage_path("app/reports/{$report->id}.docx"));
    }

    $report->delete();
    AuditLog::logAction('Permanently Deleted', 'Reports', "Force-deleted report and removed physical files: {$reportName} (ID: {$id}).");
    $this->broadcastReportMutation($departmentId);

    return back()->with('success', 'Report and all associated files permanently erased.');
}

private function broadcastReportMutation($departmentId): void
{
    if (!is_null($departmentId)) {
        $this->broadcastSafe('focalperson',$departmentId);
    }
    $this->broadcastSafe('superadmin',$departmentId);
    $this->broadcastSafe('feedbackcommittee',$departmentId);
}

private function broadcastSafe(string $targetRole,$departmentId = null): void
{
    try {
        event(new SystemDataUpdated($targetRole,$departmentId));
    } catch (\Throwable $e) {
        \Illuminate\Support\Facades\Log::warning("Broadcast failed for {$targetRole}: " . $e->getMessage());
    }
}

    public function downloadDocx(Request $request, $id)
    {
        return $this->downloadPdf($request, $id);
    }

    public function downloadPdf(Request $request, $id)
    {
        $report = Report::findOrFail($id);
        $pdfPath = storage_path('app/reports/' . $report->id . '.pdf');

        if (!file_exists($pdfPath) || filesize($pdfPath) === 0) {
            try {
                $pdfPath = $this->documentService->generatePdf($report);
            } catch (\Throwable $e) {
                \Illuminate\Support\Facades\Log::error("On-demand PDF generation failed for Report {$report->id}: " . $e->getMessage());
                return back()->with('error', 'Failed to generate PDF report. Please check the application logs.');
            }
        }

        if (!file_exists($pdfPath) || filesize($pdfPath) === 0) {
            return back()->with('error', 'PDF could not be generated. Please try again.');
        }

        $baseTitle = $report->report_data['metadata']['report_name']
            ?? "CSM_Report_{$report->report_data['metadata']['department']}_{$report->report_data['metadata']['period']}";

        return response()->download($pdfPath, preg_replace('/[^A-Za-z0-9_\-]/', '_', $baseTitle) . '.pdf');
    }

    private function getDepartmentsWithTemplateType()
    {
        $departments = Department::orderBy('department_name')->get();
        $formFieldsByDept = DB::table('forms')->join('form_fields', 'forms.form_id', '=', 'form_fields.form_id')
            ->select('forms.department_id', 'form_fields.field_label')->get()->groupBy('department_id');

        return $departments->map(function ($dept) use ($formFieldsByDept) {
            $attrs = $dept->getAttributes();
            $detectedType = null;

            foreach (['classification', 'report_type', 'template_type', 'charter_type', 'type', 'category'] as $col) {
                if (isset($attrs[$col]) && $attrs[$col] !== '') {
                    $val = strtolower(trim((string) $attrs[$col]));
                    if (in_array($val, ['non-cc', 'non_cc', 'noncc', 'without_cc', '0', 'false', 'no'])) { $detectedType = 'non-cc'; break; }
                    if (in_array($val, ['cc', 'with_cc', '1', 'true', 'yes'])) { $detectedType = 'cc'; break; }
                }
            }

            if (!$detectedType && $formFieldsByDept->has($dept->department_id)) {
                $hasCCField = $formFieldsByDept->get($dept->department_id)->pluck('field_label')->contains(function ($label) {
                    $clean = strtolower(str_replace([' ', '_', '-', '.'], '', (string) $label));
                    return str_contains($clean, 'cc1') || str_contains($clean, 'cc2') || str_contains($clean, 'cc3') || str_contains($clean, 'citizen');
                });
                $detectedType = $hasCCField ? 'cc' : 'non-cc';
            }

            $dept->default_report_type = $detectedType ?? 'cc';
            return $dept;
        });
    }
}