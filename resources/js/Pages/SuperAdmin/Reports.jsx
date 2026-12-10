import React, { useState, useEffect, useRef } from 'react';
import { Head, useForm, router, usePage } from '@inertiajs/react';
import SuperAdminLayout from '@/Layouts/SuperAdminLayout';
import Swal from 'sweetalert2';
import SearchFilter from '@/Components/SearchFilter';
import Pagination from '@/Components/Pagination';
import { ReportsTableRowsSkeleton } from '@/Components/Skeletons/ReportsSkeleton';
import SignatoryManagerModal from '@/Components/SignatoryManagerModal';
import useDelayedLoading from '@/Hooks/useDelayedLoading';

export default function Reports({ departments = [], reports = { data: [] }, counts = {}, filters = {}, signatoryConfig = null }) {
    const { flash, auth } = usePage().props;
    const rawRole = auth?.user?.role?.toLowerCase()?.trim() || '';
    const routePrefix = (rawRole === 'feedback committee' || rawRole === 'feedbackcommittee') ? 'feedback_committee' : 'superadmin';

    const currentYear = new Date().getFullYear();
    const [selectedYear, setSelectedYear] = useState(String(currentYear));
    const [selectedPreset, setSelectedPreset] = useState('');
    const [archiveSearch, setArchiveSearch] = useState(filters?.search || '');
    const [deptFilter, setDeptFilter] = useState(filters?.department || 'all');
    const [presetFilter, setPresetFilter] = useState(filters?.preset || '');
    const [typeFilter, setTypeFilter] = useState(filters?.report_type || '');
    const [statusFilter, setStatusFilter] = useState(filters?.status || '');
    const [sortBy, setSortBy] = useState(filters?.sort || 'newest');
    const [isModalOpen, setIsModalOpen] = useState(false);
    const [animateModal, setAnimateModal] = useState(false);
    const [isSignatoryModalOpen, setIsSignatoryModalOpen] = useState(false);
    const [showSignatoryOverrides, setShowSignatoryOverrides] = useState(false);
    const [isTableLoading, setIsTableLoading] = useState(false);
    const [isSubmittingReport, setIsSubmittingReport] = useState(false);
    const [readiness, setReadiness] = useState(null);
    const [isCheckingReadiness, setIsCheckingReadiness] = useState(false);
    const [readinessError, setReadinessError] = useState('');
    const showTableSkeleton = useDelayedLoading(isTableLoading, 150);
    const isInitialMount = useRef(true);

    const hasDropdownFilters = Boolean(
        (deptFilter && deptFilter !== 'all') ||
        typeFilter ||
        statusFilter ||
        (sortBy && sortBy !== 'newest')
    );
    const hasAnyFilters = Boolean(archiveSearch.trim() || presetFilter || hasDropdownFilters);

    const resetDropdownFilters = () => {
        setDeptFilter('all');
        setTypeFilter('');
        setStatusFilter('');
        setSortBy('newest');
    };

    const resetAllFilters = () => {
        setArchiveSearch('');
        setPresetFilter('');
        resetDropdownFilters();
    };

    const presetOptions = [
        {
            id: '',
            label: 'All Reports',
            count: counts?.all,
            icon: 'fa-solid fa-layer-group',
            activeClass: 'bg-[#1E6031] text-white border-[#1E6031] shadow-sm',
        },
        {
            id: 'pending_review',
            label: 'Pending Review',
            count: counts?.pending_review,
            icon: 'fa-solid fa-clock',
            activeClass: 'bg-blue-600 text-white border-blue-600 shadow-sm',
            highlight: (counts?.pending_review || 0) > 0,
        },
        {
            id: 'global',
            label: 'University-Wide',
            count: counts?.global,
            icon: 'fa-solid fa-globe',
            activeClass: 'bg-purple-600 text-white border-purple-600 shadow-sm',
        },
        {
            id: 'approved',
            label: 'Approved',
            count: counts?.approved,
            icon: 'fa-solid fa-circle-check',
            activeClass: 'bg-emerald-600 text-white border-emerald-600 shadow-sm',
        },
        {
            id: 'returned',
            label: 'Returned',
            count: counts?.returned,
            icon: 'fa-solid fa-rotate-left',
            activeClass: 'bg-rose-600 text-white border-rose-600 shadow-sm',
        },
        {
            id: 'drafts',
            label: 'Drafts',
            count: counts?.drafts,
            icon: 'fa-regular fa-file-lines',
            activeClass: 'bg-amber-600 text-white border-amber-600 shadow-sm',
        },
        {
            id: 'this_month',
            label: 'This Month',
            icon: 'fa-regular fa-calendar-check',
            activeClass: 'bg-teal-600 text-white border-teal-600 shadow-sm',
        },
    ];

    const openModal = () => {
        setIsModalOpen(true);
        setTimeout(() => setAnimateModal(true), 10);
    };

    const closeModal = () => {
        setAnimateModal(false);
        setTimeout(() => setIsModalOpen(false), 300);
    };

   const buildSignatoriesForTarget = (targetDeptId) => {
        const president = {
            full_name: signatoryConfig?.president?.full_name || '',
            designation: signatoryConfig?.president?.designation || 'President',
        };

        if (!targetDeptId || targetDeptId === 'all_cc' || targetDeptId === 'all_non_cc') {
            return {
                prepared_by: { full_name: '', designation: '(Unit Head)' },
                reviewed_by: { full_name: '', designation: '(Dean/Director)' },
                attested_by: { full_name: '', designation: 'Program (VP)' },
                president,
            };
        }

        const deptCfg = signatoryConfig?.byDepartment?.[String(targetDeptId)];

        return {
            prepared_by: {
                full_name: deptCfg?.prepared_by?.full_name || '',
                designation: deptCfg?.prepared_by?.designation || '(Unit Head)',
            },
            reviewed_by: {
                full_name: deptCfg?.reviewed_by?.full_name || '',
                designation: deptCfg?.reviewed_by?.designation || '(Dean/Director)',
            },
            attested_by: {
                full_name: deptCfg?.attested_by?.full_name || '',
                designation: deptCfg?.attested_by?.designation || 'Program (VP)',
            },
            president,
        };
    };

   const { data, setData, post, processing, errors } = useForm({
        report_name: '',
        department_id: '', // Force user to manually select a target
        start_date: '',
        end_date: '',
        report_type: 'cc',
        export_format: 'docx',
        signatories: buildSignatoriesForTarget(''),
    });

    const updateSignatoryField = (slot, field, value) => {
        setData('signatories', {
            ...data.signatories,
            [slot]: {
                ...(data.signatories?.[slot] || {}),
                [field]: value,
            },
        });
    };

  // Auto-sync Template Type (CC vs Non-CC) and Signatories when selecting a department
    const handleDepartmentChange = (e) => {
        const deptId = e.target.value;
        const resolvedSignatories = buildSignatoriesForTarget(deptId);

        if (deptId === 'all_non_cc') {
            setData((prev) => ({
                ...prev,
                department_id: 'all_non_cc',
                report_type: 'non-cc',
                signatories: resolvedSignatories,
            }));
            return;
        } else if (deptId === 'all_cc') {
            setData((prev) => ({
                ...prev,
                department_id: 'all_cc',
                report_type: 'cc',
                signatories: resolvedSignatories,
            }));
            return;
        }

        const matchedDept = departments.find((d) => String(d.department_id) === String(deptId));
        const inferredType = matchedDept?.default_report_type || 'cc';

        setData((prev) => ({
            ...prev,
            department_id: deptId,
            report_type: inferredType,
            signatories: resolvedSignatories,
        }));
    };

    const formatDateYMD = (year, monthIndex, day) => {
        const y = String(year);
        const m = String(monthIndex + 1).padStart(2, '0');
        const d = String(day).padStart(2, '0');
        return `${y}-${m}-${d}`;
    };

    const applyPeriodPreset = (periodKey, yearVal) => {
        const yr = parseInt(yearVal, 10);
        setSelectedPreset(periodKey);
        if (!periodKey) return;

        const now = new Date();

        if (periodKey === 'THIS_MONTH') {
            const mIdx = now.getMonth();
            const yNow = now.getFullYear();
            const lastDay = new Date(yNow, mIdx + 1, 0).getDate();
            setSelectedYear(String(yNow));
            setData((prev) => ({
                ...prev,
                start_date: formatDateYMD(yNow, mIdx, 1),
                end_date: formatDateYMD(yNow, mIdx, lastDay),
            }));
        } else if (periodKey === 'LAST_MONTH') {
            const lastMonthDate = new Date(now.getFullYear(), now.getMonth() - 1, 1);
            const mIdx = lastMonthDate.getMonth();
            const yLast = lastMonthDate.getFullYear();
            const lastDay = new Date(yLast, mIdx + 1, 0).getDate();
            setSelectedYear(String(yLast));
            setData((prev) => ({
                ...prev,
                start_date: formatDateYMD(yLast, mIdx, 1),
                end_date: formatDateYMD(yLast, mIdx, lastDay),
            }));
        } else if (periodKey >= '01' && periodKey <= '12') {
            const mIdx = parseInt(periodKey, 10) - 1;
            const lastDay = new Date(yr, mIdx + 1, 0).getDate();
            setData((prev) => ({
                ...prev,
                start_date: formatDateYMD(yr, mIdx, 1),
                end_date: formatDateYMD(yr, mIdx, lastDay),
            }));
        } else if (periodKey === 'Q1') {
            setData((prev) => ({ ...prev, start_date: `${yr}-01-01`, end_date: `${yr}-03-31` }));
        } else if (periodKey === 'Q2') {
            setData((prev) => ({ ...prev, start_date: `${yr}-04-01`, end_date: `${yr}-06-30` }));
        } else if (periodKey === 'Q3') {
            setData((prev) => ({ ...prev, start_date: `${yr}-07-01`, end_date: `${yr}-09-30` }));
        } else if (periodKey === 'Q4') {
            setData((prev) => ({ ...prev, start_date: `${yr}-10-01`, end_date: `${yr}-12-31` }));
        } else if (periodKey === 'SEM1') {
            setData((prev) => ({ ...prev, start_date: `${yr}-08-01`, end_date: `${yr}-12-31` }));
        } else if (periodKey === 'SEM2') {
            setData((prev) => ({ ...prev, start_date: `${yr}-01-01`, end_date: `${yr}-05-31` }));
        } else if (periodKey === 'FULL') {
            setData((prev) => ({ ...prev, start_date: `${yr}-01-01`, end_date: `${yr}-12-31` }));
        }
    };

    const handleYearChange = (e) => {
        const yr = e.target.value;
        setSelectedYear(yr);
        if (selectedPreset && !['THIS_MONTH', 'LAST_MONTH'].includes(selectedPreset)) {
            applyPeriodPreset(selectedPreset, yr);
        }
    };

   const isGlobalTarget = data.department_id === 'all_cc' || data.department_id === 'all_non_cc';
    const isFullYearRange =
        selectedPreset === 'FULL' ||
        Boolean(
            data.start_date &&
            data.end_date &&
            data.start_date.endsWith('-01-01') &&
            data.end_date.endsWith('-12-31')
        );

    const escapeHtml = (str) =>
        String(str ?? '')
            .replace(/&/g, '&amp;')
            .replace(/</g, '&lt;')
            .replace(/>/g, '&gt;')
            .replace(/"/g, '&quot;');

    const getReportsEndpoint = (action) => {
        try {
            return route(`${routePrefix}.reports.${action}`);
        } catch {
            const base = routePrefix === 'feedback_committee' ? '/feedback-committee' : '/superadmin';
            return `${base}/reports/${action}`;
        }
    };

    const postJson = async (url, payload) => {
        if (window.axios) {
            const res = await window.axios.post(url, payload);
            return res.data;
        }

        const metaToken = document.querySelector('meta[name="csrf-token"]')?.getAttribute('content') || '';
        const xsrfCookie = document.cookie
            .split('; ')
            .find((row) => row.startsWith('XSRF-TOKEN='))
            ?.split('=')[1];

        const headers = {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'X-Requested-With': 'XMLHttpRequest',
        };

        if (metaToken) {
            headers['X-CSRF-TOKEN'] = metaToken;
        } else if (xsrfCookie) {
            headers['X-XSRF-TOKEN'] = decodeURIComponent(xsrfCookie);
        }

        const res = await fetch(url, {
            method: 'POST',
            credentials: 'same-origin',
            headers,
            body: JSON.stringify(payload),
        });

        if (!res.ok) {
            throw new Error(`HTTP ${res.status}`);
        }
        return res.json();
    };

    // Live submission readiness check when University-Wide target + date range are chosen
    useEffect(() => {
        if (!isModalOpen || !isGlobalTarget || !data.start_date || !data.end_date || data.end_date < data.start_date) {
            setReadiness(null);
            setReadinessError('');
            setIsCheckingReadiness(false);
            return;
        }

        let cancelled = false;
        setIsCheckingReadiness(true);
        setReadinessError('');

        const timer = setTimeout(async () => {
            try {
                const result = await postJson(getReportsEndpoint('readiness'), {
                    department_id: data.department_id,
                    start_date: data.start_date,
                    end_date: data.end_date,
                    report_type: data.report_type,
                });
                if (!cancelled) {
                    setReadiness(result);
                    setReadinessError('');
                }
            } catch (err) {
                if (!cancelled) {
                    setReadiness(null);
                    setReadinessError(err?.message || 'Unable to load readiness status.');
                }
            } finally {
                if (!cancelled) setIsCheckingReadiness(false);
            }
        }, 250);

        return () => {
            cancelled = true;
            clearTimeout(timer);
        };
    }, [isModalOpen, isGlobalTarget, data.department_id, data.start_date, data.end_date, data.report_type]);

    const executeReportGeneration = (coverageSummary = '') => {
        setIsSubmittingReport(true);

        Swal.fire({
            title: 'Compiling Report Data...',
            html: 'Aggregating metrics and exporting official documents.<br><br><span class="text-sm font-bold text-[#009639]">This may take up to 30 seconds. Please do not close this window.</span>',
            allowOutsideClick: false,
            allowEscapeKey: false,
            showConfirmButton: false,
            didOpen: () => {
                Swal.showLoading();
            },
        });

        router.post(
            route(`${routePrefix}.reports.generate`),
            {
                ...data,
                coverage_summary: coverageSummary,
            },
            {
                preserveScroll: true,
                onSuccess: (page) => {
                    if (page.props?.flash?.error) {
                        Swal.fire({
                            icon: 'warning',
                            title: 'No Report Generated',
                            text: page.props.flash.error,
                            confirmButtonColor: '#dc2626',
                        });
                        return;
                    }

                    setData('report_name', '');
                    closeModal();

                    Swal.fire({
                        icon: 'success',
                        title: 'Report Generated!',
                        text: 'The report and its PDF files are now instantly available for download.',
                        timer: 3000,
                        showConfirmButton: false,
                    });
                },
                onError: (err) => {
                    const message = err.error || Object.values(err)[0] || 'Please check your inputs and try again.';
                    Swal.fire({
                        icon: 'warning',
                        title: 'No Report Generated',
                        text: message,
                        confirmButtonColor: '#dc2626',
                    });
                },
                onFinish: () => setIsSubmittingReport(false),
            }
        );
    };

    const handleBatchGenerateDrafts = async () => {
        Swal.fire({
            title: 'Generating Missing Drafts...',
            html: 'Compiling departmental draft reports for active offices without a report yet.',
            allowOutsideClick: false,
            allowEscapeKey: false,
            showConfirmButton: false,
            didOpen: () => Swal.showLoading(),
        });

        try {
            const res = await postJson(getReportsEndpoint('batch-drafts'), {
                department_id: data.department_id,
                start_date: data.start_date,
                end_date: data.end_date,
                report_type: data.report_type,
            });

            if (res?.readiness) {
                setReadiness(res.readiness);
            }

            router.reload({ only: ['reports', 'counts'], preserveScroll: true });

            Swal.fire({
                icon: 'success',
                title: 'Missing Drafts Generated',
                text: res?.message || 'Departmental drafts are now saved in the archive.',
                confirmButtonColor: '#009639',
            });
        } catch {
            Swal.fire({
                icon: 'error',
                title: 'Batch Generation Failed',
                text: 'Unable to generate missing departmental drafts. Please try again.',
                confirmButtonColor: '#dc2626',
            });
        }
    };

    const handleCompile = async (e) => {
        e.preventDefault();

        if (!isGlobalTarget) {
            executeReportGeneration('');
            return;
        }

        let currentReadiness = readiness;
        if (!currentReadiness && data.start_date && data.end_date) {
            try {
                currentReadiness = await postJson(getReportsEndpoint('readiness'), {
                    department_id: data.department_id,
                    start_date: data.start_date,
                    end_date: data.end_date,
                    report_type: data.report_type,
                });
                setReadiness(currentReadiness);
            } catch {
                currentReadiness = null;
            }
        }

        if (!currentReadiness || currentReadiness.incomplete_count === 0) {
            executeReportGeneration(currentReadiness?.coverage_summary || '');
            return;
        }

        const listBorderClass = isFullYearRange ? 'border-red-200 bg-red-50/60' : 'border-amber-200 bg-amber-50/60';
        const headerTextClass = isFullYearRange ? 'text-red-700' : 'text-amber-800';
        const badgeClass = isFullYearRange
            ? 'bg-red-100 text-red-800 border-red-200'
            : 'bg-amber-100 text-amber-800 border-amber-200';

        const officeItemsHtml = currentReadiness.incomplete
            .map(
                (office) => `
                    <li class="flex items-center justify-between gap-2 py-1.5 px-2.5 rounded-lg bg-white border ${isFullYearRange ? 'border-red-100' : 'border-amber-100'} text-xs">
                        <span class="font-semibold text-gray-800 text-left">${escapeHtml(office.department_name)} <span class="text-gray-400 font-normal">(${office.response_count} ${office.response_count === 1 ? 'response' : 'responses'})</span></span>
                        <span class="px-2 py-0.5 rounded-full text-[10px] font-bold border shrink-0 ${badgeClass}">${escapeHtml(office.status)}</span>
                    </li>
                `
            )
            .join('');

        const hasMissingDrafts = (currentReadiness.missing_draft_count || 0) > 0;
        const hasPendingReview = (currentReadiness.pending_review_count || 0) > 0;

        const result = await Swal.fire({
            icon: isFullYearRange ? 'error' : 'warning',
            title: isFullYearRange
                ? 'Full-Year Departmental Sign-Offs Incomplete'
                : 'Some Active Offices Are Not Yet Approved',
            html: `
                <div class="text-left space-y-3 mt-1">
                    <p class="text-xs ${headerTextClass} font-medium leading-relaxed">
                        ${
                            isFullYearRange
                                ? `<strong>${currentReadiness.incomplete_count}</strong> of <strong>${currentReadiness.active_total}</strong> active offices do not have an approved year-end report yet. Institutional ARTA totals may lack departmental sign-off.`
                                : `<strong>${currentReadiness.approved_count}</strong> of <strong>${currentReadiness.active_total}</strong> active offices are approved, while <strong>${currentReadiness.incomplete_count}</strong> still have unapproved feedback data:`
                        }
                    </p>
                    <ul class="max-h-44 overflow-y-auto space-y-1.5 p-2 rounded-xl border ${listBorderClass}">
                        ${officeItemsHtml}
                    </ul>
                    <p class="text-[11px] text-gray-500">
                        Compiling now will record a coverage note inside the report metadata.
                    </p>
                </div>
            `,
            showDenyButton: hasMissingDrafts,
            showCancelButton: true,
            confirmButtonText: 'Compile Overall Report Anyway',
            denyButtonText: `Batch-Generate Missing Drafts (${currentReadiness.missing_draft_count})`,
            cancelButtonText: hasPendingReview ? 'Review Pending Submissions First' : 'Cancel',
            confirmButtonColor: '#009639',
            denyButtonColor: '#1d4ed8',
            cancelButtonColor: '#6b7280',
            width: '34rem',
        });

        if (result.isConfirmed) {
            executeReportGeneration(currentReadiness.coverage_summary || '');
        } else if (result.isDenied) {
            await handleBatchGenerateDrafts();
        } else if (result.dismiss === Swal.DismissReason.cancel && hasPendingReview) {
            closeModal();
            setPresetFilter('pending_review');
        }
    };



    // Status Badge Formatter for Overseer View
    const getStatusBadge = (status, deptId) => {
        // If it has no department, it's a University-Wide global report
        if (!deptId) {
            return <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded text-[10px] font-bold bg-purple-100 text-purple-800 border border-purple-200"><i className="fa-solid fa-globe"></i> GLOBAL</span>;
        }
        
        if (status === 'Submitted') return <span className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full text-[10px] font-bold bg-blue-50 text-blue-700 border border-blue-200"><span className="w-1.5 h-1.5 rounded-full bg-blue-500 animate-pulse"></span> SUBMITTED</span>;
        if (status === 'Approved') return <span className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full text-[10px] font-bold bg-emerald-50 text-emerald-700 border border-emerald-200"><span className="w-1.5 h-1.5 rounded-full bg-emerald-500"></span> APPROVED</span>;
        if (status === 'Returned') return <span className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full text-[10px] font-bold bg-rose-50 text-rose-700 border border-rose-200"><span className="w-1.5 h-1.5 rounded-full bg-rose-500"></span> RETURNED</span>;
        
        return <span className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full text-[10px] font-bold bg-amber-50 text-amber-700 border border-amber-200"><span className="w-1.5 h-1.5 rounded-full bg-amber-500"></span> DRAFT</span>;
    };

   const handleApprove = (rep, title) => {
        Swal.fire({
            title: 'Mark as Approved?',
            text: `This will officially approve "${title}" and finalize it in the system.`,
            icon: 'question',
            showCancelButton: true,
            confirmButtonColor: '#009639',
            cancelButtonColor: '#6b7280',
            confirmButtonText: 'Yes, Approve Report',
        }).then((result) => {
            if (result.isConfirmed) {
                router.patch(route(`${routePrefix}.reports.approve`, rep.id), {}, {
                    preserveScroll: true,
                });
            }
        });
    };

    const handleReturn = (rep, title) => {
        Swal.fire({
            title: 'Return to Sender?',
            text: `This will return "${title}" back to the Focal Person for revisions.`,
            icon: 'warning',
            input: 'textarea',
            inputLabel: 'Reason for return',
            inputPlaceholder: 'Type your remarks here...',
            inputValidator: (value) => {
                if (!value || value.trim() === '') return 'Please provide a reason for returning this report.';
            },
            showCancelButton: true,
            confirmButtonColor: '#dc2626',
            cancelButtonColor: '#6b7280',
            confirmButtonText: 'Return Report',
        }).then((result) => {
            if (result.isConfirmed) {
                router.patch(route(`${routePrefix}.reports.return`, rep.id), { remarks: result.value }, {
                    preserveScroll: true,
                });
            }
        });
    };

    // Soft Delete confirmation
    const handleSoftDelete = (rep) => {
        const deptName = rep.report_data?.metadata?.department ?? rep.department?.department_name ?? 'All Departments';
        const periodText = rep.report_data?.metadata?.period ?? `${rep.start_date} to ${rep.end_date}`;
        const title = rep.report_data?.metadata?.report_name || `${deptName} (${periodText})`;

        Swal.fire({
            title: 'Archive this report?',
            text: `"${title}" will be archived.`,
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#dc2626',
            cancelButtonColor: '#6b7280',
            confirmButtonText: 'Yes, Archive',
            cancelButtonText: 'Cancel',
        }).then((result) => {
            if (result.isConfirmed) {
               router.delete(route(`${routePrefix}.reports.destroy`, rep.id), {
                    preserveScroll: true,
                });
            }
        });
    };

    useEffect(() => {
        if (isInitialMount.current) {
            isInitialMount.current = false;
            return;
        }

        const delayDebounce = setTimeout(() => {
            const trimmed = archiveSearch.trim();
            const params = {};

            if (trimmed) params.search = trimmed;
            if (deptFilter !== 'all') params.department = deptFilter;
            if (presetFilter) params.preset = presetFilter;
            if (typeFilter) params.report_type = typeFilter;
            if (statusFilter) params.status = statusFilter;
            if (sortBy && sortBy !== 'newest') params.sort = sortBy;

            router.get(
                route(`${routePrefix}.reports.index`),
                params,
                {
                    preserveState: true,
                    preserveScroll: true,
                    replace: true,
                    onStart: () => setIsTableLoading(true),
                    onFinish: () => setIsTableLoading(false),
                }
            );
        }, 300);

        return () => clearTimeout(delayDebounce);
    }, [archiveSearch, deptFilter, presetFilter, typeFilter, statusFilter, sortBy]);

    // Real-time updates for incoming Focal Person submissions, recalls, and status changes
    useEffect(() => {
        if (!window.Echo) return;

        const channel = window.Echo.private('fms-updates');

        const handleSystemUpdate = (e) => {
            if (['all', 'superadmin', 'feedbackcommittee'].includes(e?.targetRole)) {
                router.reload({ only: ['reports', 'counts'], preserveScroll: true });
            }
        };

        channel.listen('SystemDataUpdated', handleSystemUpdate);

        return () => {
            channel.stopListening('SystemDataUpdated', handleSystemUpdate);
        };
    }, []);

    const filteredArchive = reports?.data || [];

    return (
        <SuperAdminLayout headerTitle="ARTA Report Management">
            <Head title="Reports" />

            <div className="max-w-[1600px] mx-auto space-y-4">

                {/* Flash Messages */}
                {flash?.success && (
                    <div className="bg-green-50 border border-green-200 text-green-800 px-4 py-3 rounded-xl text-sm font-medium flex items-center shadow-sm">
                        <i className="fa-solid fa-circle-check mr-2.5 text-[#009639]"></i>
                        <span>{flash.success}</span>
                    </div>
                )}

                {flash?.error && (
                    <div className="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-xl text-sm font-medium flex items-center shadow-sm">
                        <i className="fa-solid fa-circle-exclamation mr-2.5 text-red-600"></i>
                        <span>{flash.error}</span>
                    </div>
                )}

                {/* ================= FULL WIDTH WORKSPACE: SAVED ARCHIVE ================= */}

            {/* --- TOOLBAR: SEARCH, FILTERS, COMPILE CTA & QUICK VIEW PILLS --- */}
                <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-4 space-y-4">
                    <div className="flex flex-col xl:flex-row justify-between items-start xl:items-center gap-3">
                        <div className="flex flex-col sm:flex-row items-start sm:items-center gap-3 w-full xl:w-auto">
                            <SearchFilter
                                searchValue={archiveSearch}
                                onSearchChange={setArchiveSearch}
                                searchPlaceholder="Search report name, office, ID, or period..."
                                hasActiveFilters={hasDropdownFilters}
                                onFilterReset={resetDropdownFilters}
                                filterTitle="Filter Reports"
                            >
                                <div className="space-y-3">
                                    <div>
                                        <label className="block text-xs font-semibold text-gray-600 mb-1">By Scope / Department</label>
                                        <select
                                            className="block w-full py-2 px-3 border border-gray-300 rounded-md text-xs focus:ring-[#009639] focus:border-[#009639] bg-white cursor-pointer"
                                            value={deptFilter}
                                            onChange={(e) => setDeptFilter(e.target.value)}
                                        >
                                            <option value="all">All Reports</option>
                                            <option value="global">Global / University-Wide Only</option>
                                            <optgroup label="Specific Departments">
                                                {departments.map((d) => (
                                                    <option key={d.department_id} value={d.department_id}>{d.department_name}</option>
                                                ))}
                                            </optgroup>
                                        </select>
                                    </div>

                                    <div>
                                        <label className="block text-xs font-semibold text-gray-600 mb-1">By Template Type</label>
                                        <select
                                            className="block w-full py-2 px-3 border border-gray-300 rounded-md text-xs focus:ring-[#009639] focus:border-[#009639] bg-white cursor-pointer"
                                            value={typeFilter}
                                            onChange={(e) => setTypeFilter(e.target.value)}
                                        >
                                            <option value="">All Templates</option>
                                            <option value="cc">With Citizen&apos;s Charter (CC)</option>
                                            <option value="non-cc">Non-CC</option>
                                        </select>
                                    </div>

                                    <div>
                                        <label className="block text-xs font-semibold text-gray-600 mb-1">By Pipeline Status</label>
                                        <select
                                            className="block w-full py-2 px-3 border border-gray-300 rounded-md text-xs focus:ring-[#009639] focus:border-[#009639] bg-white cursor-pointer"
                                            value={statusFilter}
                                            onChange={(e) => setStatusFilter(e.target.value)}
                                        >
                                            <option value="">All Statuses</option>
                                            <option value="Submitted">Submitted (Pending Review)</option>
                                            <option value="Approved">Approved</option>
                                            <option value="Returned">Returned</option>
                                            <option value="Draft">Draft</option>
                                        </select>
                                    </div>

                                    <div>
                                        <label className="block text-xs font-semibold text-gray-600 mb-1">Sort Order</label>
                                        <select
                                            className="block w-full py-2 px-3 border border-gray-300 rounded-md text-xs focus:ring-[#009639] focus:border-[#009639] bg-white cursor-pointer"
                                            value={sortBy}
                                            onChange={(e) => setSortBy(e.target.value)}
                                        >
                                            <option value="newest">Newest Compiled First</option>
                                            <option value="oldest">Oldest Compiled First</option>
                                            <option value="period_desc">Latest Coverage Period</option>
                                        </select>
                                    </div>
                                </div>
                            </SearchFilter>

                            {hasAnyFilters && (
                                <button
                                    type="button"
                                    onClick={resetAllFilters}
                                    className="px-3.5 py-2 rounded-lg text-xs font-semibold text-red-600 bg-red-50 hover:bg-red-100 border border-red-200 transition shrink-0"
                                >
                                    <i className="fa-solid fa-filter-circle-xmark mr-1.5"></i>
                                    Clear Filters
                                </button>
                            )}
                        </div>

                        <div className="flex flex-col sm:flex-row items-stretch sm:items-center gap-2.5 w-full xl:w-auto shrink-0">
                            <button
                                type="button"
                                onClick={() => setIsSignatoryModalOpen(true)}
                                className="bg-white hover:bg-gray-50 text-[#1E6031] border border-[#1E6031]/30 px-4 py-2.5 rounded-lg text-sm font-semibold transition shadow-xs flex items-center justify-center gap-2"
                            >
                                <i className="fa-solid fa-signature"></i> Manage Signatories
                            </button>
                            <button
                                type="button"
                                onClick={() => {
                                    setData('signatories', buildSignatoriesForTarget(data.department_id));
                                    openModal();
                                }}
                                className="bg-[#009639] hover:bg-[#1E6031] text-white px-5 py-2.5 rounded-lg text-sm font-semibold transition shadow-sm flex items-center justify-center gap-2"
                            >
                                <i className="fa-solid fa-file-circle-plus"></i> Compile New Report
                            </button>
                        </div>
                    </div>

                    {/* One-Click Preset Filter Pills */}
                    <div className="flex items-center gap-2 overflow-x-auto pt-3 border-t border-gray-100 pb-1">
                        <span className="text-[11px] font-bold uppercase tracking-wider text-gray-400 mr-1 shrink-0">
                            Quick View:
                        </span>
                        {presetOptions.map((preset) => {
                            const isActive = presetFilter === preset.id;
                            return (
                                <button
                                    key={preset.id || 'all'}
                                    type="button"
                                    onClick={() => setPresetFilter(preset.id)}
                                    className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-full text-xs font-semibold border transition-all shrink-0 ${
                                        isActive
                                            ? preset.activeClass
                                            : preset.highlight
                                                ? 'bg-blue-50 text-blue-700 border-blue-200 hover:bg-blue-100'
                                                : 'bg-gray-50 text-gray-600 border-gray-200 hover:bg-gray-100 hover:text-gray-900'
                                    }`}
                                >
                                    <i className={preset.icon}></i>
                                    <span>{preset.label}</span>
                                    {typeof preset.count === 'number' && (
                                        <span className={`ml-0.5 px-1.5 py-0.2 rounded-full text-[10px] font-bold ${
                                            isActive
                                                ? 'bg-white/20 text-white'
                                                : preset.highlight
                                                    ? 'bg-blue-600 text-white'
                                                    : 'bg-gray-200/80 text-gray-700'
                                        }`}>
                                            {preset.count}
                                        </span>
                                    )}
                                </button>
                            );
                        })}
                    </div>
                </div>

                {/* ================= REPORTS REPOSITORY TABLE ================= */}
                <div className="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
                    <div className="overflow-x-auto">
                        <table className="min-w-full text-left text-sm divide-y divide-gray-200">
                            <thead className="bg-[#009639] text-white">
                                <tr>
                                    <th className="px-5 py-3.5 font-bold uppercase text-[11px] tracking-wider">Report Name</th>
                                    <th className="px-5 py-3.5 font-bold uppercase text-[11px] tracking-wider">Department & Period</th>
                                    <th className="px-4 py-3.5 font-bold uppercase text-[11px] tracking-wider text-center">Template</th>
                                    <th className="px-4 py-3.5 font-bold uppercase text-[11px] tracking-wider text-center">Status</th>
                                    <th className="px-5 py-3.5 font-bold uppercase text-[11px] tracking-wider text-right">Actions</th>
                                </tr>
                            </thead>
                            <tbody className="divide-y divide-gray-100 bg-white">
                                {showTableSkeleton ? (
                                    <ReportsTableRowsSkeleton rows={6} />
                                ) : filteredArchive.length === 0 ? (
                                    <tr>
                                        <td colSpan={5} className="px-6 py-16 text-center text-gray-400">
                                            <div className="w-12 h-12 bg-gray-100 rounded-full flex items-center justify-center mx-auto mb-3 text-gray-400 text-lg">
                                                <i className="fa-solid fa-folder-open"></i>
                                            </div>
                                            <p className="font-semibold text-gray-700 text-sm">
                                                {hasAnyFilters ? 'No reports match your active filters' : 'No Saved Reports Found'}
                                            </p>
                                            <p className="text-xs text-gray-400 mt-1">
                                                {hasAnyFilters
                                                    ? 'Try switching Quick View tabs or clearing your filters.'
                                                    : 'Click "Compile New Report" above to generate a departmental or university-wide report.'}
                                            </p>
                                            {hasAnyFilters && (
                                                <button
                                                    type="button"
                                                    onClick={resetAllFilters}
                                                    className="mt-4 inline-flex items-center gap-1.5 px-3.5 py-1.5 bg-gray-100 hover:bg-gray-200 text-gray-700 text-xs font-semibold rounded-lg transition"
                                                >
                                                    <i className="fa-solid fa-arrow-rotate-left text-[10px]"></i>
                                                    Reset Filters
                                                </button>
                                            )}
                                        </td>
                                    </tr>
                                ) : (
                                    filteredArchive.map((rep) => {
                                        const deptName = rep.report_data?.metadata?.department ?? rep.department?.department_name ?? 'All Departments';
                                        const periodText = rep.report_data?.metadata?.period ?? `${rep.start_date} to ${rep.end_date}`;
                                        const customTitle = rep.report_data?.metadata?.report_name || `${deptName} — ${periodText}`;
                                        const respondentsCount = rep.report_data?.metadata?.total_respondents ?? 0;
                                        const returnRemarks = rep.report_data?.metadata?.return_remarks;
                                        const isPendingReview = Boolean(rep.department_id && rep.status === 'Submitted');

                                        return (
                                            <tr key={rep.id} className={`transition ${isPendingReview ? 'bg-blue-50/30 hover:bg-blue-50/60' : 'hover:bg-gray-50/80'}`}>
                                                {/* Report Name & Meta */}
                                                <td className="px-5 py-4">
                                                    <div className="font-bold text-gray-900 text-sm line-clamp-1" title={customTitle}>
                                                        {customTitle}
                                                    </div>
                                                    <div className="text-[11px] text-gray-400 mt-0.5 flex flex-wrap items-center gap-2">
                                                        <span>#{rep.id}</span>
                                                        <span>•</span>
                                                        <span><i className="fa-solid fa-users mr-1"></i>{respondentsCount} raters</span>
                                                        <span>•</span>
                                                        <span>{new Date(rep.created_at).toLocaleDateString()}</span>
                                                    </div>
                                                    {rep.status === 'Returned' && returnRemarks && (
                                                        <p className="text-[11px] text-rose-600 mt-1 line-clamp-1" title={returnRemarks}>
                                                            <i className="fa-solid fa-comment-dots mr-1"></i>
                                                            Return note: {returnRemarks}
                                                        </p>
                                                    )}
                                                </td>

                                                {/* Department & Period */}
                                                <td className="px-5 py-4">
                                                    <div className="text-xs font-semibold text-gray-800 line-clamp-1">
                                                        {deptName}
                                                    </div>
                                                    <div className="text-[11px] text-gray-500 mt-0.5">
                                                        <i className="fa-regular fa-calendar mr-1 text-gray-400"></i>
                                                        {periodText}
                                                    </div>
                                                </td>

                                                {/* Template Badge */}
                                                <td className="px-4 py-4 text-center whitespace-nowrap">
                                                    <span
                                                        className={`px-2.5 py-1 rounded-full text-[10px] font-bold uppercase ${
                                                            rep.report_type === 'cc'
                                                                ? 'bg-green-100 text-green-800'
                                                                : 'bg-gray-100 text-gray-700'
                                                        }`}
                                                    >
                                                        {rep.report_type === 'cc' ? 'With CC' : 'Non-CC'}
                                                    </span>
                                                </td>

                                                {/* Pipeline Status */}
                                                <td className="px-4 py-4 text-center whitespace-nowrap">
                                                    {getStatusBadge(rep.status, rep.department_id)}
                                                </td>

                                                {/* Direct 1-Click Actions */}
                                                <td className="px-5 py-4 text-right whitespace-nowrap">
                                                    <div className="inline-flex items-center justify-end gap-1.5">
                                                        <a
                                                            href={route(`${routePrefix}.reports.pdf`, rep.id)}
                                                            title="Download PDF"
                                                            className="w-8 h-8 rounded-lg bg-red-50 text-red-600 hover:bg-red-600 hover:text-white inline-flex items-center justify-center transition border border-red-100"
                                                        >
                                                            <i className="fa-solid fa-file-pdf text-xs"></i>
                                                        </a>

                                                        {isPendingReview && (
                                                            <>
                                                                <button
                                                                    type="button"
                                                                    onClick={() => handleApprove(rep, customTitle)}
                                                                    title="Approve Report"
                                                                    className="w-8 h-8 rounded-lg bg-emerald-50 text-emerald-600 hover:bg-emerald-600 hover:text-white inline-flex items-center justify-center transition border border-emerald-200"
                                                                >
                                                                    <i className="fa-solid fa-check text-xs"></i>
                                                                </button>
                                                                <button
                                                                    type="button"
                                                                    onClick={() => handleReturn(rep, customTitle)}
                                                                    title="Return to Sender"
                                                                    className="w-8 h-8 rounded-lg bg-amber-50 text-amber-600 hover:bg-amber-500 hover:text-white inline-flex items-center justify-center transition border border-amber-200"
                                                                >
                                                                    <i className="fa-solid fa-rotate-left text-xs"></i>
                                                                </button>
                                                            </>
                                                        )}

                                                        <button
                                                            type="button"
                                                            onClick={() => handleSoftDelete(rep)}
                                                            title="Archive Report"
                                                            className="w-8 h-8 rounded-lg bg-gray-100 text-gray-500 hover:bg-rose-600 hover:text-white inline-flex items-center justify-center transition border border-gray-200"
                                                        >
                                                            <i className="fa-solid fa-box-archive text-xs"></i>
                                                        </button>
                                                    </div>
                                                </td>
                                            </tr>
                                        );
                                    })
                                )}
                            </tbody>
                        </table>
                    </div>

                    {/* Component-Based Pagination */}
                    <Pagination dataObject={reports} />
                </div>
                </div>

            {/* --- MODAL: COMPILE NEW REPORT --- */}
            {isModalOpen && (
                <div
                    className={`fixed inset-0 z-50 flex items-center justify-center bg-gray-900/60 backdrop-blur-sm p-4 transition-opacity duration-300 ease-out ${animateModal ? 'opacity-100' : 'opacity-0'}`}
                    onClick={closeModal}
                >
                    <div
                        className={`bg-white rounded-2xl shadow-xl w-full max-w-lg overflow-hidden transition-all duration-300 ease-out flex flex-col max-h-[90vh] ${animateModal ? 'opacity-100 translate-y-0 scale-100' : 'opacity-0 translate-y-6 scale-95'}`}
                        onClick={(e) => e.stopPropagation()}
                    >
                        <div className="px-5 py-4 bg-gray-50 border-b border-gray-200 flex items-center justify-between shrink-0">
                            <div>
                                <h2 className="text-sm font-bold text-[#1E6031] flex items-center gap-2">
                                    <i className="fa-solid fa-sliders"></i> Compile New Report
                                </h2>
                                <p className="text-[11px] text-gray-500 mt-0.5">
                                    Configure parameters and save to archive
                                </p>
                            </div>
                            <button type="button" onClick={closeModal} className="text-gray-400 hover:text-gray-600 transition p-1">
                                <i className="fa-solid fa-xmark text-lg"></i>
                            </button>
                        </div>

                        <form onSubmit={handleCompile} className="p-5 space-y-4 max-h-[75vh] overflow-y-auto custom-scrollbar">
                            {/* 1. Custom Report Name */}
                            <div>
                                <label className="block text-xs font-bold uppercase tracking-wider text-gray-600 mb-1.5">
                                    1. Report Name <span className="text-[10px] font-normal text-gray-400 lowercase">(optional)</span>
                                </label>
                                <input
                                    type="text"
                                    placeholder="e.g., Q1 2026 Registrar ARTA Report"
                                    className="w-full border-gray-300 rounded-lg shadow-sm focus:ring-2 focus:ring-[#009639]/20 focus:border-[#009639] text-sm"
                                    value={data.report_name}
                                    onChange={(e) => setData('report_name', e.target.value)}
                                />
                                {errors.report_name && <p className="text-xs text-red-500 mt-1">{errors.report_name}</p>}
                            </div>

                            {/* 2. Target Department */}
                            <div>
                                <label className="block text-xs font-bold uppercase tracking-wider text-gray-600 mb-1.5">
                                    2. Target College / Office / Division *
                                </label>
                                <select
                                    className="w-full border-gray-300 rounded-lg shadow-sm focus:ring-2 focus:ring-[#009639]/20 focus:border-[#009639] text-sm"
                                    value={data.department_id}
                                    onChange={handleDepartmentChange}
                                    required
                                >
                                  <option value="" disabled>-- Select Target --</option>
                                    <option value="all_non_cc">University-Wide Summary (Non-CC)</option>
                                    <option value="all_cc">University-Wide Summary (With CC)</option>
                                    <optgroup label="Individual Departments">
                                        {departments.map((dept) => (
                                            <option key={dept.department_id} value={dept.department_id}>
                                                {dept.department_name} ({dept.default_report_type === 'non-cc' ? 'Non-CC' : 'CC'})
                                            </option>
                                        ))}
                                    </optgroup>
                                </select>
                                {errors.department_id && <p className="text-xs text-red-500 mt-1">{errors.department_id}</p>}
                            </div>

                            {/* 3. Evaluation Period Selector */}
                            <div className="space-y-3 pt-2 border-t border-gray-100">
                                <label className="block text-xs font-bold uppercase tracking-wider text-gray-600">
                                    3. Evaluation Period *
                                </label>
{/* Auto-Detected Template Indicator */}
                                {data.department_id && (
                                    <div className="flex items-center justify-between text-xs bg-gray-50 border border-gray-200 rounded-lg px-3 py-2">
                                        <span className="text-gray-500 font-medium">Selected Template:</span>
                                        <span className={`px-2 py-0.5 rounded-full text-[10px] font-bold uppercase ${
                                            data.report_type === 'cc' ? 'bg-green-100 text-green-800' : 'bg-gray-200 text-gray-700'
                                        }`}>
                                            {data.report_type === 'cc' ? "With Citizen's Charter (CC)" : 'Non-CC'}
                                        </span>
                                    </div>
                                )}

                                {/* Quick 1-Click Period Pills */}
                                <div className="flex flex-wrap gap-1.5">
                                    {[
                                        { id: 'THIS_MONTH', label: 'This Month' },
                                        { id: 'LAST_MONTH', label: 'Last Month' },
                                        { id: 'Q1', label: 'Q1' },
                                        { id: 'Q2', label: 'Q2' },
                                        { id: 'Q3', label: 'Q3' },
                                        { id: 'Q4', label: 'Q4' },
                                        { id: 'FULL', label: 'Full Year' },
                                    ].map((pill) => (
                                        <button
                                            key={pill.id}
                                            type="button"
                                            onClick={() => applyPeriodPreset(pill.id, selectedYear)}
                                            className={`px-2.5 py-1 rounded-md text-xs font-semibold transition border ${
                                                selectedPreset === pill.id
                                                    ? 'bg-[#1E6031] text-white border-[#1E6031]'
                                                    : 'bg-gray-50 text-gray-600 border-gray-200 hover:bg-gray-100'
                                            }`}
                                        >
                                            {pill.label}
                                        </button>
                                    ))}
                                </div>

                                {/* Month & Year Dropdowns */}
                                <div className="grid grid-cols-3 gap-2">
                                    <div className="col-span-2">
                                        <select
                                            className="w-full border-gray-300 rounded-lg shadow-sm focus:ring-[#009639] focus:border-[#009639] text-xs"
                                            value={selectedPreset}
                                            onChange={(e) => applyPeriodPreset(e.target.value, selectedYear)}
                                        >
                                            <option value="">-- Select Month --</option>
                                            <option value="01">January</option>
                                            <option value="02">February</option>
                                            <option value="03">March</option>
                                            <option value="04">April</option>
                                            <option value="05">May</option>
                                            <option value="06">June</option>
                                            <option value="07">July</option>
                                            <option value="08">August</option>
                                            <option value="09">September</option>
                                            <option value="10">October</option>
                                            <option value="11">November</option>
                                            <option value="12">December</option>
                                        </select>
                                    </div>
                                    <div>
                                        <select
                                            className="w-full border-gray-300 rounded-lg shadow-sm focus:ring-[#009639] focus:border-[#009639] text-xs"
                                            value={selectedYear}
                                            onChange={handleYearChange}
                                        >
                                            {[currentYear + 1, currentYear, currentYear - 1, currentYear - 2].map((yr) => (
                                                <option key={yr} value={yr}>{yr}</option>
                                            ))}
                                        </select>
                                    </div>
                                </div>

                                {/* Exact Start & End Date Inputs */}
                                <div className="grid grid-cols-2 gap-2.5">
                                    <div>
                                        <label className="block text-[11px] font-semibold text-gray-500 mb-1">Date From *</label>
                                        <input
                                            type="date"
                                            className="w-full border-gray-300 rounded-lg shadow-sm focus:ring-[#009639] focus:border-[#009639] text-xs"
                                            value={data.start_date}
                                            onChange={(e) => {
                                                setSelectedPreset('');
                                                setData('start_date', e.target.value);
                                            }}
                                            required
                                        />
                                    </div>
                                    <div>
                                        <label className="block text-[11px] font-semibold text-gray-500 mb-1">Date To *</label>
                                        <input
                                            type="date"
                                            className="w-full border-gray-300 rounded-lg shadow-sm focus:ring-[#009639] focus:border-[#009639] text-xs"
                                            value={data.end_date}
                                            onChange={(e) => {
                                                setSelectedPreset('');
                                                setData('end_date', e.target.value);
                                            }}
                                            required
                                        />
                                    </div>
                                </div>
                               {(errors.start_date || errors.end_date) && (
                                    <p className="text-xs text-red-500">{errors.start_date || errors.end_date}</p>
                                )}

                                {/* Live Departmental Submission Readiness Panel (University-Wide Targets) */}
                                {isGlobalTarget && data.start_date && data.end_date && (
                                    <div
                                        className={`mt-2 p-3.5 rounded-xl border space-y-2.5 ${
                                            isFullYearRange && (readiness?.incomplete_count || 0) > 0
                                                ? 'bg-red-50/70 border-red-200'
                                                : (readiness?.incomplete_count || 0) > 0
                                                    ? 'bg-amber-50/70 border-amber-200'
                                                    : 'bg-emerald-50/60 border-emerald-200'
                                        }`}
                                    >
                                        <div className="flex items-center justify-between gap-2">
                                            <span className="text-[11px] font-bold uppercase tracking-wider text-gray-700 flex items-center gap-1.5">
                                                <i className="fa-solid fa-clipboard-check text-[#1E6031]"></i>
                                                Departmental Submission Readiness
                                            </span>
                                            {isFullYearRange && (
                                                <span className="px-2 py-0.5 rounded text-[10px] font-bold uppercase bg-red-100 text-red-800 border border-red-200">
                                                    Full-Year Audit Check
                                                </span>
                                            )}
                                        </div>

                                        {isCheckingReadiness ? (
                                            <div className="text-xs text-gray-500 flex items-center gap-2 py-1">
                                                <i className="fa-solid fa-spinner fa-spin text-[#009639]"></i>
                                                <span>Checking office submission statuses...</span>
                                            </div>
                                        ) : readiness ? (
                                            <>
                                                <div className="flex flex-wrap gap-1.5 text-[11px] font-bold">
                                                    <span className="inline-flex items-center gap-1 px-2.5 py-1 rounded-full bg-emerald-100 text-emerald-800 border border-emerald-200">
                                                        <i className="fa-solid fa-circle-check text-[10px]"></i>
                                                        Approved ({readiness.approved_count})
                                                    </span>
                                                    <span
                                                        className={`inline-flex items-center gap-1 px-2.5 py-1 rounded-full border ${
                                                            readiness.incomplete_count > 0
                                                                ? isFullYearRange
                                                                    ? 'bg-red-100 text-red-800 border-red-200'
                                                                    : 'bg-amber-100 text-amber-800 border-amber-200'
                                                                : 'bg-gray-100 text-gray-600 border-gray-200'
                                                        }`}
                                                    >
                                                        <i className="fa-solid fa-triangle-exclamation text-[10px]"></i>
                                                        Incomplete ({readiness.incomplete_count})
                                                    </span>
                                                    <span className="inline-flex items-center gap-1 px-2.5 py-1 rounded-full bg-gray-100 text-gray-600 border border-gray-200">
                                                        <i className="fa-regular fa-circle text-[10px]"></i>
                                                        No Activity ({readiness.no_activity_count})
                                                    </span>
                                                </div>

                                                {readiness.incomplete_count > 0 ? (
                                                    <div className="space-y-1.5">
                                                        <p className={`text-[11px] font-medium ${isFullYearRange ? 'text-red-700' : 'text-amber-800'}`}>
                                                            {isFullYearRange
                                                                ? 'Unapproved offices for Full-Year institutional totals (highlighted for year-end review):'
                                                                : 'Active offices with responses not yet approved:'}
                                                        </p>
                                                        <div className="max-h-28 overflow-y-auto space-y-1 pr-1">
                                                            {readiness.incomplete.map((office) => (
                                                                <div
                                                                    key={office.department_id}
                                                                    className={`flex items-center justify-between gap-2 px-2.5 py-1 rounded-lg bg-white border text-[11px] ${
                                                                        isFullYearRange ? 'border-red-200' : 'border-amber-200'
                                                                    }`}
                                                                >
                                                                    <span className={`font-semibold truncate ${isFullYearRange ? 'text-red-900' : 'text-gray-800'}`}>
                                                                        {office.department_name}{' '}
                                                                        <span className="font-normal text-gray-400">
                                                                            ({office.response_count} {office.response_count === 1 ? 'response' : 'responses'})
                                                                        </span>
                                                                    </span>
                                                                    <span
                                                                        className={`px-2 py-0.5 rounded-full text-[10px] font-bold shrink-0 ${
                                                                            isFullYearRange
                                                                                ? 'bg-red-100 text-red-800'
                                                                                : 'bg-amber-100 text-amber-800'
                                                                        }`}
                                                                    >
                                                                        {office.status}
                                                                    </span>
                                                                </div>
                                                            ))}
                                                        </div>
                                                    </div>
                                                ) : (
                                                    <p className="text-[11px] text-emerald-700 font-medium">
                                                        All active offices with feedback responses are officially approved for this period.
                                                    </p>
                                                )}
                                            </>
                                        ) : readinessError ? (
                                            <p className="text-[11px] text-red-600 font-medium">
                                                Could not load readiness check ({readinessError}). Please refresh the page (`Ctrl + F5`).
                                            </p>
                                        ) : null}
                                    </div>
                                )}
                            </div>

                           {/* 4. Report Signatories (Auto-Filled / Optional OIC Override) */}
                            <div className="pt-2 border-t border-gray-100">
                                <button
                                    type="button"
                                    onClick={() => setShowSignatoryOverrides((v) => !v)}
                                    className="w-full flex items-center justify-between px-3 py-2 rounded-lg bg-gray-50 hover:bg-gray-100 border border-gray-200 text-xs font-bold text-gray-700 transition"
                                >
                                    <span className="flex items-center gap-2">
                                        <i className="fa-solid fa-signature text-[#009639]"></i>
                                        4. Signatories (Auto-Filled • Optional OIC Override)
                                    </span>
                                    <i className={`fa-solid ${showSignatoryOverrides ? 'fa-chevron-up' : 'fa-chevron-down'} text-gray-400`}></i>
                                </button>

                                {showSignatoryOverrides && (
                                    <div className="mt-2.5 p-3 rounded-lg bg-gray-50/70 border border-gray-200 space-y-2.5">
                                        <p className="text-[11px] text-gray-500">
                                            Changes here apply only to this report snapshot (useful for an OIC) and will not overwrite permanent defaults.
                                        </p>
                                        {[
                                            { key: 'prepared_by', label: 'Prepared by' },
                                            { key: 'reviewed_by', label: 'Reviewed by' },
                                            { key: 'attested_by', label: 'Attested (VP)' },
                                            { key: 'president', label: 'President' },
                                        ].map((slot) => (
                                            <div key={slot.key} className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                                                <input
                                                    type="text"
                                                    placeholder={`${slot.label} Full Name`}
                                                    value={data.signatories?.[slot.key]?.full_name || ''}
                                                    onChange={(e) => updateSignatoryField(slot.key, 'full_name', e.target.value)}
                                                    className="w-full border-gray-300 rounded-md text-xs bg-white focus:ring-[#009639] focus:border-[#009639]"
                                                />
                                                <input
                                                    type="text"
                                                    placeholder={`${slot.label} Designation`}
                                                    value={data.signatories?.[slot.key]?.designation || ''}
                                                    onChange={(e) => updateSignatoryField(slot.key, 'designation', e.target.value)}
                                                    className="w-full border-gray-300 rounded-md text-xs bg-white focus:ring-[#009639] focus:border-[#009639]"
                                                />
                                            </div>
                                        ))}
                                    </div>
                                )}
                            </div>

                            {/* Submit Button */}
                            <div className="pt-2">
                                <button
                                    type="submit"
                                    disabled={processing || isSubmittingReport}
                                    className="w-full bg-[#009639] hover:bg-[#1E6031] text-white py-2.5 px-4 rounded-lg font-bold text-sm transition shadow-sm disabled:opacity-50 flex items-center justify-center gap-2"
                                >
                                    {processing || isSubmittingReport ? (
                                        <><i className="fa-solid fa-spinner fa-spin"></i> Compiling Report...</>
                                    ) : (
                                        <><i className="fa-solid fa-plus"></i> Compile & Save Report</>
                                    )}
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            )}

            <SignatoryManagerModal
                isOpen={isSignatoryModalOpen}
                onClose={() => setIsSignatoryModalOpen(false)}
                isAdmin={true}
                routePrefix={routePrefix}
                departments={departments}
                signatoryConfig={signatoryConfig}
            />
        </SuperAdminLayout>
    );
}