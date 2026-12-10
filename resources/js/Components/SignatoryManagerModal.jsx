import React, { useEffect, useState } from 'react';
import { router } from '@inertiajs/react';
import Swal from 'sweetalert2';

export default function SignatoryManagerModal({
    isOpen,
    onClose,
    isAdmin = false,
    routePrefix = 'superadmin',
    signatoryConfig = null,
}) {
    const [preparedName, setPreparedName] = useState('');
    const [preparedDesignation, setPreparedDesignation] = useState('(Unit Head)');
    const [reviewedName, setReviewedName] = useState('');
    const [reviewedDesignation, setReviewedDesignation] = useState('(Dean/Director)');
    const [attestedName, setAttestedName] = useState('');
    const [attestedDesignation, setAttestedDesignation] = useState('Program (VP)');
    const [presidentName, setPresidentName] = useState('');
    const [presidentDesignation, setPresidentDesignation] = useState('President');
    const [saving, setSaving] = useState(false);

    useEffect(() => {
        if (!isOpen || !signatoryConfig) return;

        setPreparedName(signatoryConfig.prepared_by?.full_name || '');
        setPreparedDesignation(signatoryConfig.prepared_by?.designation || '(Unit Head)');
        setReviewedName(signatoryConfig.reviewed_by?.full_name || '');
        setReviewedDesignation(signatoryConfig.reviewed_by?.designation || '(Dean/Director)');
        setAttestedName(signatoryConfig.attested_by?.full_name || '');
        setAttestedDesignation(signatoryConfig.attested_by?.designation || 'Program (VP)');
        setPresidentName(signatoryConfig.president?.full_name || '');
        setPresidentDesignation(signatoryConfig.president?.designation || 'President');
    }, [isOpen, signatoryConfig]);

    if (!isOpen) return null;

    const showToast = (title, icon = 'success') => {
        Swal.fire({
            toast: true,
            position: 'top-end',
            icon,
            title,
            showConfirmButton: false,
            timer: 2600,
            timerProgressBar: true,
        });
    };

    const handleSave = (e) => {
        e.preventDefault();
        if (!isAdmin) return;

        setSaving(true);
        router.post(
            route(`${routePrefix}.signatories.department.save`),
            {
                prepared_by: {
                    full_name: preparedName.trim(),
                    designation: preparedDesignation.trim() || '(Unit Head)',
                },
                reviewed_by: {
                    full_name: reviewedName.trim(),
                    designation: reviewedDesignation.trim() || '(Dean/Director)',
                },
                attested_by: {
                    full_name: attestedName.trim(),
                    designation: attestedDesignation.trim() || 'Program (VP)',
                },
                president: {
                    full_name: presidentName.trim(),
                    designation: presidentDesignation.trim() || 'President',
                },
            },
            {
                preserveScroll: true,
                preserveState: true,
                onSuccess: () => showToast('Global report signatories saved'),
                onError: (errs) => showToast(Object.values(errs)[0] || 'Failed to save signatories', 'error'),
                onFinish: () => setSaving(false),
            }
        );
    };

    return (
        <div
            className="fixed inset-0 z-50 flex items-center justify-center bg-gray-900/60 backdrop-blur-sm p-4"
            onClick={onClose}
        >
            <div
                className="bg-white rounded-2xl shadow-2xl w-full max-w-2xl overflow-hidden flex flex-col max-h-[90vh] border border-gray-200"
                onClick={(e) => e.stopPropagation()}
            >
                {/* Header */}
                <div className="px-6 py-4 bg-[#1E6031] text-white border-b-4 border-[#FFD700] flex items-center justify-between shrink-0">
                    <div>
                        <h2 className="text-base font-bold flex items-center gap-2">
                            <i className="fa-solid fa-signature text-[#FFD700]"></i>
                            <span>Report Signatory Directory</span>
                        </h2>
                        <p className="text-[11px] text-white/80 mt-0.5">
                            {isAdmin
                                ? 'Configure the standardized signatories applied across all offices and printed report outputs.'
                                : 'Standardized signatories applied across all offices and reports (Managed by Committee / Admin).'}
                        </p>
                    </div>
                    <button
                        type="button"
                        onClick={onClose}
                        className="text-white/70 hover:text-white transition p-1"
                    >
                        <i className="fa-solid fa-xmark text-lg"></i>
                    </button>
                </div>

                {/* Body */}
                <form onSubmit={handleSave} className="p-6 overflow-y-auto space-y-4 flex-1">
                    <div className="px-3.5 py-2.5 rounded-xl bg-blue-50 border border-blue-200 text-xs text-blue-800 flex items-center justify-between gap-2">
                        <span>
                            <i className={`fa-solid ${isAdmin ? 'fa-globe' : 'fa-lock'} mr-1.5`}></i>
                            {isAdmin
                                ? 'Changes here apply globally to every office and all newly compiled reports.'
                                : 'These global signatories are set by the Feedback Committee / SuperAdmin and apply automatically to all reports.'}
                        </span>
                        <span className="text-[10px] font-bold uppercase tracking-wider px-2 py-0.5 rounded bg-blue-100 text-blue-900 shrink-0">
                            {isAdmin ? 'All Offices' : 'Read-Only'}
                        </span>
                    </div>

                    {/* Prepared by */}
                    <div className="p-4 rounded-xl bg-gray-50 border border-gray-200 space-y-3">
                        <div className="flex items-center justify-between">
                            <span className="text-xs font-bold uppercase tracking-wider text-[#1E6031]">
                                Prepared by (Unit Head)
                            </span>
                            <span className="text-[10px] text-gray-400 font-semibold">Top-Left Slot</span>
                        </div>
                        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label className="block text-[11px] font-semibold text-gray-600 mb-1">Full Name</label>
                                <input
                                    type="text"
                                    value={isAdmin ? preparedName : (preparedName || 'Not yet assigned')}
                                    onChange={(e) => setPreparedName(e.target.value)}
                                    placeholder="e.g., JUAN A. DELA CRUZ"
                                    disabled={!isAdmin}
                                    className={`w-full border-gray-300 rounded-lg text-xs sm:text-sm ${
                                        isAdmin
                                            ? 'focus:ring-[#009639] focus:border-[#009639]'
                                            : 'bg-gray-100 text-gray-700 font-semibold cursor-not-allowed'
                                    }`}
                                />
                            </div>
                            <div>
                                <label className="block text-[11px] font-semibold text-gray-600 mb-1">Designation</label>
                                <input
                                    type="text"
                                    value={preparedDesignation}
                                    onChange={(e) => setPreparedDesignation(e.target.value)}
                                    placeholder="(Unit Head)"
                                    disabled={!isAdmin}
                                    className={`w-full border-gray-300 rounded-lg text-xs sm:text-sm ${
                                        isAdmin
                                            ? 'focus:ring-[#009639] focus:border-[#009639]'
                                            : 'bg-gray-100 text-gray-700 cursor-not-allowed'
                                    }`}
                                />
                            </div>
                        </div>
                    </div>

                    {/* Reviewed by */}
                    <div className="p-4 rounded-xl bg-gray-50 border border-gray-200 space-y-3">
                        <div className="flex items-center justify-between">
                            <span className="text-xs font-bold uppercase tracking-wider text-[#1E6031]">
                                Reviewed by (Dean / Director)
                            </span>
                            <span className="text-[10px] text-gray-400 font-semibold">Bottom-Left Slot</span>
                        </div>
                        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label className="block text-[11px] font-semibold text-gray-600 mb-1">Full Name</label>
                                <input
                                    type="text"
                                    value={isAdmin ? reviewedName : (reviewedName || 'Not yet assigned')}
                                    onChange={(e) => setReviewedName(e.target.value)}
                                    placeholder="e.g., DR. MARIA S. SANTOS"
                                    disabled={!isAdmin}
                                    className={`w-full border-gray-300 rounded-lg text-xs sm:text-sm ${
                                        isAdmin
                                            ? 'focus:ring-[#009639] focus:border-[#009639]'
                                            : 'bg-gray-100 text-gray-700 font-semibold cursor-not-allowed'
                                    }`}
                                />
                            </div>
                            <div>
                                <label className="block text-[11px] font-semibold text-gray-600 mb-1">Designation</label>
                                <input
                                    type="text"
                                    value={reviewedDesignation}
                                    onChange={(e) => setReviewedDesignation(e.target.value)}
                                    placeholder="(Dean/Director)"
                                    disabled={!isAdmin}
                                    className={`w-full border-gray-300 rounded-lg text-xs sm:text-sm ${
                                        isAdmin
                                            ? 'focus:ring-[#009639] focus:border-[#009639]'
                                            : 'bg-gray-100 text-gray-700 cursor-not-allowed'
                                    }`}
                                />
                            </div>
                        </div>
                    </div>

                    {/* Attested (Program VP) */}
                    <div className="p-4 rounded-xl bg-emerald-50/60 border border-emerald-200 space-y-3">
                        <div className="flex items-center justify-between">
                            <span className="text-xs font-bold uppercase tracking-wider text-[#1E6031]">
                                Attested: Program (VP)
                            </span>
                            <span className="text-[10px] text-emerald-700 font-semibold">Top-Right Slot</span>
                        </div>
                        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label className="block text-[11px] font-semibold text-gray-600 mb-1">Full Name</label>
                                <input
                                    type="text"
                                    value={isAdmin ? attestedName : (attestedName || 'Not yet assigned')}
                                    onChange={(e) => setAttestedName(e.target.value)}
                                    placeholder="e.g., DR. JANE DOE"
                                    disabled={!isAdmin}
                                    className={`w-full border-emerald-200 rounded-lg text-xs sm:text-sm ${
                                        isAdmin
                                            ? 'bg-white focus:ring-[#009639] focus:border-[#009639]'
                                            : 'bg-gray-100 text-gray-700 font-semibold cursor-not-allowed'
                                    }`}
                                />
                            </div>
                            <div>
                                <label className="block text-[11px] font-semibold text-gray-600 mb-1">Program / Designation</label>
                                <input
                                    type="text"
                                    value={attestedDesignation}
                                    onChange={(e) => setAttestedDesignation(e.target.value)}
                                    placeholder="Program (VP)"
                                    disabled={!isAdmin}
                                    className={`w-full border-emerald-200 rounded-lg text-xs sm:text-sm ${
                                        isAdmin
                                            ? 'bg-white focus:ring-[#009639] focus:border-[#009639]'
                                            : 'bg-gray-100 text-gray-700 cursor-not-allowed'
                                    }`}
                                />
                            </div>
                        </div>
                    </div>

                    {/* University President */}
                    <div className="p-4 rounded-xl bg-amber-50/60 border border-amber-200 space-y-3">
                        <div className="flex items-center justify-between">
                            <span className="text-xs font-bold uppercase tracking-wider text-amber-900 flex items-center gap-1.5">
                                <i className="fa-solid fa-crown text-amber-600"></i>
                                University President (All Reports)
                            </span>
                            <span className="text-[10px] text-amber-800 font-semibold">Bottom-Right Slot</span>
                        </div>
                        <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                            <div>
                                <label className="block text-[11px] font-semibold text-gray-600 mb-1">Full Name</label>
                                <input
                                    type="text"
                                    value={isAdmin ? presidentName : (presidentName || 'Not yet assigned')}
                                    onChange={(e) => setPresidentName(e.target.value)}
                                    placeholder="e.g., DR. EVARISTO A. ABELLA"
                                    disabled={!isAdmin}
                                    className={`w-full border-amber-200 rounded-lg text-xs sm:text-sm ${
                                        isAdmin
                                            ? 'bg-white focus:ring-[#009639] focus:border-[#009639]'
                                            : 'bg-gray-100 text-gray-700 font-semibold cursor-not-allowed'
                                    }`}
                                />
                            </div>
                            <div>
                                <label className="block text-[11px] font-semibold text-gray-600 mb-1">Title / Label</label>
                                <input
                                    type="text"
                                    value={presidentDesignation}
                                    onChange={(e) => setPresidentDesignation(e.target.value)}
                                    placeholder="President"
                                    disabled={!isAdmin}
                                    className={`w-full border-amber-200 rounded-lg text-xs sm:text-sm ${
                                        isAdmin
                                            ? 'bg-white focus:ring-[#009639] focus:border-[#009639]'
                                            : 'bg-gray-100 text-gray-700 cursor-not-allowed'
                                    }`}
                                />
                            </div>
                        </div>
                    </div>

                    {/* Footer Actions */}
                    <div className="flex items-center justify-end gap-2.5 pt-2 border-t border-gray-100">
                        <button
                            type="button"
                            onClick={onClose}
                            className="px-4 py-2 rounded-lg text-xs font-bold text-gray-600 hover:bg-gray-100 transition"
                        >
                            Close
                        </button>
                        {isAdmin && (
                            <button
                                type="submit"
                                disabled={saving}
                                className="px-5 py-2 rounded-lg text-xs font-bold bg-[#009639] hover:bg-[#1E6031] text-white shadow-sm transition disabled:opacity-50 flex items-center gap-2"
                            >
                                <i className={`fa-solid ${saving ? 'fa-spinner fa-spin' : 'fa-floppy-disk'}`}></i>
                                <span>{saving ? 'Saving...' : 'Save Global Signatories'}</span>
                            </button>
                        )}
                    </div>
                </form>
            </div>
        </div>
    );
}