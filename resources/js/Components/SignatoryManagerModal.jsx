import React, { useEffect, useState } from 'react';
import { router } from '@inertiajs/react';
import Swal from 'sweetalert2';

export default function SignatoryManagerModal({
    isOpen,
    onClose,
    isAdmin = false,
    routePrefix = 'superadmin',
    departments = [],
    signatoryConfig = null,
}) {
    const [activeTab, setActiveTab] = useState(isAdmin ? 'departments' : 'departments');
    const [selectedDeptId, setSelectedDeptId] = useState('');

    // Department form state
    const [preparedName, setPreparedName] = useState('');
    const [preparedDesignation, setPreparedDesignation] = useState('(Unit Head)');
    const [reviewedName, setReviewedName] = useState('');
    const [reviewedDesignation, setReviewedDesignation] = useState('(Dean/Director)');
    const [vpSignatoryId, setVpSignatoryId] = useState('');
    const [savingDept, setSavingDept] = useState(false);

    // President form state (Admin/FC)
    const [presidentName, setPresidentName] = useState('');
    const [presidentDesignation, setPresidentDesignation] = useState('President');
    const [savingPresident, setSavingPresident] = useState(false);

    // Program VPs state (Admin/FC)
    const [newVpName, setNewVpName] = useState('');
    const [newVpDesignation, setNewVpDesignation] = useState('');
    const [addingVp, setAddingVp] = useState(false);
    const [editingVpId, setEditingVpId] = useState(null);
    const [editVpName, setEditVpName] = useState('');
    const [editVpDesignation, setEditVpDesignation] = useState('');
    const [updatingVp, setUpdatingVp] = useState(false);

    const vps = signatoryConfig?.vps || [];
    const byDepartment = signatoryConfig?.byDepartment || {};

    // Initialize default department selection for Admins
    useEffect(() => {
        if (!isOpen) return;

        if (isAdmin) {
            setPresidentName(signatoryConfig?.president?.full_name || '');
            setPresidentDesignation(signatoryConfig?.president?.designation || 'President');

            if (!selectedDeptId && departments.length > 0) {
                setSelectedDeptId(String(departments[0].department_id));
            }
        } else if (signatoryConfig) {
            setSelectedDeptId(String(signatoryConfig.department_id || ''));
            setPreparedName(signatoryConfig.prepared_by?.full_name || '');
            setPreparedDesignation(signatoryConfig.prepared_by?.designation || '(Unit Head)');
            setReviewedName(signatoryConfig.reviewed_by?.full_name || '');
            setReviewedDesignation(signatoryConfig.reviewed_by?.designation || '(Dean/Director)');
        }
    }, [isOpen, isAdmin, signatoryConfig, departments]);

    // Sync department fields whenever selectedDeptId or signatoryConfig changes (Admin/FC)
    useEffect(() => {
        if (!isAdmin || !selectedDeptId) return;

        const deptCfg = byDepartment[String(selectedDeptId)];
        setPreparedName(deptCfg?.prepared_by?.full_name || '');
        setPreparedDesignation(deptCfg?.prepared_by?.designation || '(Unit Head)');
        setReviewedName(deptCfg?.reviewed_by?.full_name || '');
        setReviewedDesignation(deptCfg?.reviewed_by?.designation || '(Dean/Director)');
        setVpSignatoryId(deptCfg?.vp_signatory_id ? String(deptCfg.vp_signatory_id) : '');
    }, [isAdmin, selectedDeptId, signatoryConfig]);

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

    const handleSaveDepartment = (e) => {
        e.preventDefault();
        if (!selectedDeptId) return;

        const payload = {
            department_id: Number(selectedDeptId),
            prepared_by: {
                full_name: preparedName.trim(),
                designation: preparedDesignation.trim(),
            },
            reviewed_by: {
                full_name: reviewedName.trim(),
                designation: reviewedDesignation.trim(),
            },
        };

        if (isAdmin) {
            payload.vp_signatory_id = vpSignatoryId ? Number(vpSignatoryId) : null;
        }

        setSavingDept(true);
        router.post(route(`${routePrefix}.signatories.department.save`), payload, {
            preserveScroll: true,
            preserveState: true,
            onSuccess: () => showToast('Department signatories saved'),
            onError: (errs) => showToast(Object.values(errs)[0] || 'Failed to save signatories', 'error'),
            onFinish: () => setSavingDept(false),
        });
    };

    const handleSavePresident = (e) => {
        e.preventDefault();
        setSavingPresident(true);

        router.post(
            route(`${routePrefix}.signatories.president.save`),
            {
                full_name: presidentName.trim(),
                designation: presidentDesignation.trim() || 'President',
            },
            {
                preserveScroll: true,
                preserveState: true,
                onSuccess: () => showToast('University President saved'),
                onError: (errs) => showToast(Object.values(errs)[0] || 'Failed to save President', 'error'),
                onFinish: () => setSavingPresident(false),
            }
        );
    };

    const handleAddVp = (e) => {
        e.preventDefault();
        if (!newVpName.trim()) return;

        setAddingVp(true);
        router.post(
            route(`${routePrefix}.signatories.vps.store`),
            {
                full_name: newVpName.trim(),
                designation: newVpDesignation.trim() || 'Program (VP)',
            },
            {
                preserveScroll: true,
                preserveState: true,
                onSuccess: () => {
                    setNewVpName('');
                    setNewVpDesignation('');
                    showToast('Program VP added');
                },
                onError: (errs) => showToast(Object.values(errs)[0] || 'Failed to add Program VP', 'error'),
                onFinish: () => setAddingVp(false),
            }
        );
    };

    const startEditVp = (vp) => {
        setEditingVpId(vp.id);
        setEditVpName(vp.full_name || '');
        setEditVpDesignation(vp.designation || 'Program (VP)');
    };

    const handleUpdateVp = (vpId) => {
        if (!editVpName.trim()) return;

        setUpdatingVp(true);
        router.put(
            route(`${routePrefix}.signatories.vps.update`, vpId),
            {
                full_name: editVpName.trim(),
                designation: editVpDesignation.trim() || 'Program (VP)',
            },
            {
                preserveScroll: true,
                preserveState: true,
                onSuccess: () => {
                    setEditingVpId(null);
                    showToast('Program VP updated');
                },
                onError: (errs) => showToast(Object.values(errs)[0] || 'Failed to update Program VP', 'error'),
                onFinish: () => setUpdatingVp(false),
            }
        );
    };

    const handleDeleteVp = (vp) => {
        Swal.fire({
            title: 'Remove Program VP?',
            text: `"${vp.full_name}" will be removed from the directory and unassigned from linked offices. Previously compiled reports keep their saved snapshot.`,
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#dc2626',
            cancelButtonColor: '#6b7280',
            confirmButtonText: 'Yes, Remove',
        }).then((result) => {
            if (result.isConfirmed) {
                router.delete(route(`${routePrefix}.signatories.vps.destroy`, vp.id), {
                    preserveScroll: true,
                    preserveState: true,
                    onSuccess: () => showToast('Program VP removed'),
                });
            }
        });
    };

    const selectedVpPreview = isAdmin
        ? vps.find((v) => String(v.id) === String(vpSignatoryId)) || null
        : signatoryConfig?.attested_by || null;

    const presidentPreview = isAdmin
        ? { full_name: presidentName, designation: presidentDesignation || 'President' }
        : signatoryConfig?.president || { full_name: '', designation: 'President' };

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
                            <span>{isAdmin ? 'Report Signatory Directory' : 'Department Report Signatories'}</span>
                        </h2>
                        <p className="text-[11px] text-white/80 mt-0.5">
                            {isAdmin
                                ? 'Manage office signatories, Program VPs, and the University President for printed report outputs.'
                                : `Configure Prepared by and Reviewed by officials for ${signatoryConfig?.department_name || 'your department'}.`}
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

                {/* Tabs (Admin & Feedback Committee only) */}
                {isAdmin && (
                    <div className="px-6 pt-3 bg-gray-50 border-b border-gray-200 flex items-center gap-2 shrink-0">
                        <button
                            type="button"
                            onClick={() => setActiveTab('departments')}
                            className={`px-4 py-2 text-xs font-bold rounded-t-lg border-b-2 transition ${
                                activeTab === 'departments'
                                    ? 'border-[#009639] text-[#1E6031] bg-white'
                                    : 'border-transparent text-gray-500 hover:text-gray-800'
                            }`}
                        >
                            <i className="fa-solid fa-building mr-1.5"></i>
                            Department Signatories
                        </button>
                        <button
                            type="button"
                            onClick={() => setActiveTab('institutional')}
                            className={`px-4 py-2 text-xs font-bold rounded-t-lg border-b-2 transition ${
                                activeTab === 'institutional'
                                    ? 'border-[#009639] text-[#1E6031] bg-white'
                                    : 'border-transparent text-gray-500 hover:text-gray-800'
                            }`}
                        >
                            <i className="fa-solid fa-landmark mr-1.5"></i>
                            Institutional Officials (VP &amp; President)
                        </button>
                    </div>
                )}

                {/* Body */}
                <div className="p-6 overflow-y-auto space-y-5 flex-1">
                    {(!isAdmin || activeTab === 'departments') ? (
                        <form onSubmit={handleSaveDepartment} className="space-y-5">
                            {isAdmin && (
                                <div>
                                    <label className="block text-xs font-bold uppercase tracking-wider text-gray-600 mb-1.5">
                                        Select Office / Department
                                    </label>
                                    <select
                                        value={selectedDeptId}
                                        onChange={(e) => setSelectedDeptId(e.target.value)}
                                        className="w-full border-gray-300 rounded-lg text-sm focus:ring-2 focus:ring-[#009639]/20 focus:border-[#009639]"
                                        required
                                    >
                                        {departments.map((d) => (
                                            <option key={d.department_id} value={d.department_id}>
                                                {d.department_name}
                                            </option>
                                        ))}
                                    </select>
                                </div>
                            )}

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
                                            value={preparedName}
                                            onChange={(e) => setPreparedName(e.target.value)}
                                            placeholder="e.g., JUAN A. DELA CRUZ"
                                            className="w-full border-gray-300 rounded-lg text-xs sm:text-sm focus:ring-[#009639] focus:border-[#009639]"
                                        />
                                    </div>
                                    <div>
                                        <label className="block text-[11px] font-semibold text-gray-600 mb-1">Designation</label>
                                        <input
                                            type="text"
                                            value={preparedDesignation}
                                            onChange={(e) => setPreparedDesignation(e.target.value)}
                                            placeholder="(Unit Head)"
                                            className="w-full border-gray-300 rounded-lg text-xs sm:text-sm focus:ring-[#009639] focus:border-[#009639]"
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
                                            value={reviewedName}
                                            onChange={(e) => setReviewedName(e.target.value)}
                                            placeholder="e.g., DR. MARIA S. SANTOS"
                                            className="w-full border-gray-300 rounded-lg text-xs sm:text-sm focus:ring-[#009639] focus:border-[#009639]"
                                        />
                                    </div>
                                    <div>
                                        <label className="block text-[11px] font-semibold text-gray-600 mb-1">Designation</label>
                                        <input
                                            type="text"
                                            value={reviewedDesignation}
                                            onChange={(e) => setReviewedDesignation(e.target.value)}
                                            placeholder="(Dean/Director)"
                                            className="w-full border-gray-300 rounded-lg text-xs sm:text-sm focus:ring-[#009639] focus:border-[#009639]"
                                        />
                                    </div>
                                </div>
                            </div>

                            {/* Admin VP Assignment OR Focal Person Read-Only Institutional Preview */}
                            {isAdmin ? (
                                <div className="p-4 rounded-xl bg-emerald-50/60 border border-emerald-200 space-y-2.5">
                                    <div className="flex items-center justify-between">
                                        <span className="text-xs font-bold uppercase tracking-wider text-[#1E6031]">
                                            Attested: Assigned Program (VP)
                                        </span>
                                        <span className="text-[10px] text-emerald-700 font-semibold">Top-Right Slot</span>
                                    </div>
                                    <select
                                        value={vpSignatoryId}
                                        onChange={(e) => setVpSignatoryId(e.target.value)}
                                        className="w-full border-emerald-300 rounded-lg text-xs sm:text-sm bg-white focus:ring-[#009639] focus:border-[#009639]"
                                    >
                                        <option value="">-- None Assigned (Use "Program (VP)" placeholder) --</option>
                                        {vps.map((vp) => (
                                            <option key={vp.id} value={vp.id}>
                                                {vp.full_name} — {vp.designation}
                                            </option>
                                        ))}
                                    </select>
                                    {vps.length === 0 && (
                                        <p className="text-[11px] text-amber-700">
                                            No Program VPs added yet. Switch to the <strong>Institutional Officials</strong> tab to add VPs first.
                                        </p>
                                    )}
                                </div>
                            ) : (
                                <div className="p-4 rounded-xl bg-blue-50/60 border border-blue-200 space-y-2.5">
                                    <div className="flex items-center justify-between">
                                        <span className="text-xs font-bold uppercase tracking-wider text-blue-900">
                                            Institutional Signatories (Read-Only)
                                        </span>
                                        <span className="text-[10px] text-blue-700 font-semibold">
                                            <i className="fa-solid fa-lock mr-1"></i>Managed by Committee / Admin
                                        </span>
                                    </div>
                                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 text-xs">
                                        <div className="bg-white rounded-lg p-3 border border-blue-100">
                                            <p className="text-[10px] font-bold uppercase text-gray-400">Attested:</p>
                                            <p className="font-bold text-gray-900 uppercase mt-1">
                                                {selectedVpPreview?.full_name || 'Not yet assigned'}
                                            </p>
                                            <p className="text-gray-500 text-[11px]">
                                                {selectedVpPreview?.designation || 'Program (VP)'}
                                            </p>
                                        </div>
                                        <div className="bg-white rounded-lg p-3 border border-blue-100">
                                            <p className="text-[10px] font-bold uppercase text-gray-400">University President</p>
                                            <p className="font-bold text-gray-900 uppercase mt-1">
                                                {presidentPreview?.full_name || 'Not yet configured'}
                                            </p>
                                            <p className="text-gray-500 text-[11px]">
                                                {presidentPreview?.designation || 'President'}
                                            </p>
                                        </div>
                                    </div>
                                </div>
                            )}

                            <div className="flex items-center justify-end gap-2.5 pt-2 border-t border-gray-100">
                                <button
                                    type="button"
                                    onClick={onClose}
                                    className="px-4 py-2 rounded-lg text-xs font-bold text-gray-600 hover:bg-gray-100 transition"
                                >
                                    Close
                                </button>
                                <button
                                    type="submit"
                                    disabled={savingDept}
                                    className="px-5 py-2 rounded-lg text-xs font-bold bg-[#009639] hover:bg-[#1E6031] text-white shadow-sm transition disabled:opacity-50 flex items-center gap-2"
                                >
                                    <i className={`fa-solid ${savingDept ? 'fa-spinner fa-spin' : 'fa-floppy-disk'}`}></i>
                                    <span>{savingDept ? 'Saving...' : 'Save Department Signatories'}</span>
                                </button>
                            </div>
                        </form>
                    ) : (
                        <div className="space-y-6">
                            {/* University President */}
                            <form onSubmit={handleSavePresident} className="p-4 rounded-xl bg-amber-50/60 border border-amber-200 space-y-3">
                                <div className="flex items-center justify-between">
                                    <h3 className="text-xs font-bold uppercase tracking-wider text-amber-900 flex items-center gap-1.5">
                                        <i className="fa-solid fa-crown text-amber-600"></i>
                                        University President (All Reports)
                                    </h3>
                                    <span className="text-[10px] text-amber-800 font-semibold">Bottom-Right Slot</span>
                                </div>
                                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                                    <div>
                                        <label className="block text-[11px] font-semibold text-gray-600 mb-1">Full Name</label>
                                        <input
                                            type="text"
                                            value={presidentName}
                                            onChange={(e) => setPresidentName(e.target.value)}
                                            placeholder="e.g., DR. EVARISTO A. ABELLA"
                                            className="w-full border-gray-300 rounded-lg text-xs sm:text-sm bg-white focus:ring-[#009639] focus:border-[#009639]"
                                        />
                                    </div>
                                    <div>
                                        <label className="block text-[11px] font-semibold text-gray-600 mb-1">Title / Label</label>
                                        <input
                                            type="text"
                                            value={presidentDesignation}
                                            onChange={(e) => setPresidentDesignation(e.target.value)}
                                            placeholder="President"
                                            className="w-full border-gray-300 rounded-lg text-xs sm:text-sm bg-white focus:ring-[#009639] focus:border-[#009639]"
                                        />
                                    </div>
                                </div>
                                <div className="flex justify-end">
                                    <button
                                        type="submit"
                                        disabled={savingPresident}
                                        className="px-4 py-2 rounded-lg text-xs font-bold bg-[#1E6031] hover:bg-[#144823] text-white transition disabled:opacity-50 flex items-center gap-1.5"
                                    >
                                        <i className={`fa-solid ${savingPresident ? 'fa-spinner fa-spin' : 'fa-check'}`}></i>
                                        <span>{savingPresident ? 'Saving...' : 'Save President'}</span>
                                    </button>
                                </div>
                            </form>

                            {/* Program VPs Directory */}
                            <div className="p-4 rounded-xl bg-gray-50 border border-gray-200 space-y-4">
                                <div>
                                    <h3 className="text-xs font-bold uppercase tracking-wider text-[#1E6031]">
                                        Program Vice Presidents (Attested)
                                    </h3>
                                    <p className="text-[11px] text-gray-500 mt-0.5">
                                        Add CLSU Vice Presidents once here, then assign each office to its overseeing VP under Department Signatories.
                                    </p>
                                </div>

                                {/* Add VP Form */}
                                <form onSubmit={handleAddVp} className="grid grid-cols-1 sm:grid-cols-12 gap-2.5 items-end">
                                    <div className="sm:col-span-5">
                                        <label className="block text-[11px] font-semibold text-gray-600 mb-1">VP Full Name *</label>
                                        <input
                                            type="text"
                                            value={newVpName}
                                            onChange={(e) => setNewVpName(e.target.value)}
                                            placeholder="e.g., DR. RHODORA I. CRUZ"
                                            className="w-full border-gray-300 rounded-lg text-xs bg-white focus:ring-[#009639] focus:border-[#009639]"
                                            required
                                        />
                                    </div>
                                    <div className="sm:col-span-5">
                                        <label className="block text-[11px] font-semibold text-gray-600 mb-1">Program / Designation</label>
                                        <input
                                            type="text"
                                            value={newVpDesignation}
                                            onChange={(e) => setNewVpDesignation(e.target.value)}
                                            placeholder="e.g., VP for Academic Affairs"
                                            className="w-full border-gray-300 rounded-lg text-xs bg-white focus:ring-[#009639] focus:border-[#009639]"
                                        />
                                    </div>
                                    <div className="sm:col-span-2">
                                        <button
                                            type="submit"
                                            disabled={addingVp}
                                            className="w-full py-2 px-3 rounded-lg text-xs font-bold bg-[#009639] hover:bg-[#1E6031] text-white transition disabled:opacity-50"
                                        >
                                            {addingVp ? <i className="fa-solid fa-spinner fa-spin"></i> : '+ Add'}
                                        </button>
                                    </div>
                                </form>

                                {/* Saved VPs List */}
                                <div className="space-y-2">
                                    {vps.length === 0 ? (
                                        <p className="text-xs text-gray-400 text-center py-4 bg-white rounded-lg border border-dashed border-gray-200">
                                            No Program VPs registered yet.
                                        </p>
                                    ) : (
                                        vps.map((vp) => (
                                            <div
                                                key={vp.id}
                                                className="bg-white border border-gray-200 rounded-lg p-3 flex flex-col sm:flex-row sm:items-center justify-between gap-2.5"
                                            >
                                                {editingVpId === vp.id ? (
                                                    <div className="flex-1 grid grid-cols-1 sm:grid-cols-2 gap-2">
                                                        <input
                                                            type="text"
                                                            value={editVpName}
                                                            onChange={(e) => setEditVpName(e.target.value)}
                                                            className="w-full border-gray-300 rounded-md text-xs"
                                                        />
                                                        <input
                                                            type="text"
                                                            value={editVpDesignation}
                                                            onChange={(e) => setEditVpDesignation(e.target.value)}
                                                            className="w-full border-gray-300 rounded-md text-xs"
                                                        />
                                                    </div>
                                                ) : (
                                                    <div>
                                                        <div className="text-xs font-bold text-gray-900 uppercase">{vp.full_name}</div>
                                                        <div className="text-[11px] text-gray-500">{vp.designation}</div>
                                                    </div>
                                                )}

                                                <div className="flex items-center gap-1.5 shrink-0">
                                                    {editingVpId === vp.id ? (
                                                        <>
                                                            <button
                                                                type="button"
                                                                onClick={() => handleUpdateVp(vp.id)}
                                                                disabled={updatingVp}
                                                                className="px-2.5 py-1 rounded text-[11px] font-bold bg-[#009639] text-white hover:bg-[#1E6031]"
                                                            >
                                                                Save
                                                            </button>
                                                            <button
                                                                type="button"
                                                                onClick={() => setEditingVpId(null)}
                                                                className="px-2.5 py-1 rounded text-[11px] font-semibold bg-gray-100 text-gray-600 hover:bg-gray-200"
                                                            >
                                                                Cancel
                                                            </button>
                                                        </>
                                                    ) : (
                                                        <>
                                                            <button
                                                                type="button"
                                                                onClick={() => startEditVp(vp)}
                                                                className="w-7 h-7 rounded bg-gray-100 text-gray-600 hover:bg-blue-600 hover:text-white inline-flex items-center justify-center transition text-xs"
                                                                title="Edit VP"
                                                            >
                                                                <i className="fa-solid fa-pen"></i>
                                                            </button>
                                                            <button
                                                                type="button"
                                                                onClick={() => handleDeleteVp(vp)}
                                                                className="w-7 h-7 rounded bg-red-50 text-red-600 hover:bg-red-600 hover:text-white inline-flex items-center justify-center transition text-xs"
                                                                title="Remove VP"
                                                            >
                                                                <i className="fa-solid fa-trash"></i>
                                                            </button>
                                                        </>
                                                    )}
                                                </div>
                                            </div>
                                        ))
                                    )}
                                </div>
                            </div>
                        </div>
                    )}
                </div>
            </div>
        </div>
    );
}