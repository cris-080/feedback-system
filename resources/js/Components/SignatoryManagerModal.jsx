import React, { useEffect, useMemo, useRef, useState } from 'react';
import { router } from '@inertiajs/react';
import Swal from 'sweetalert2';

const DEFAULT_OFFICE_FIELDS = [
    {
        id: 'prepared_by',
        key: 'prepared_by',
        label: 'Prepared by (Unit Head)',
        slot_hint: 'Top-Left Slot',
        full_name: '',
        designation: '(Unit Head)',
        is_custom: false,
    },
    {
        id: 'reviewed_by',
        key: 'reviewed_by',
        label: 'Reviewed by (Dean / Director)',
        slot_hint: 'Bottom-Left Slot',
        full_name: '',
        designation: '(Dean/Director)',
        is_custom: false,
    },
    {
        id: 'attested_by',
        key: 'attested_by',
        label: 'Attested: Program (VP)',
        slot_hint: 'Top-Right Slot',
        full_name: '',
        designation: 'Program (VP)',
        is_custom: false,
    },
];

function normalizeFieldsFromSource(source) {
    if (Array.isArray(source?.fields)) {
        return source.fields.map((f, idx) => ({
            id: f.id ?? `${f.key || 'field'}_${idx}`,
            key: f.key || `custom_${idx + 1}`,
            label: f.label || `Additional Signatory #${idx + 1}`,
            slot_hint: f.slot_hint || (f.is_custom ? `Custom Field #${idx + 1}` : ''),
            full_name: f.full_name || '',
            designation: f.designation || '',
            is_custom: Boolean(f.is_custom),
        }));
    }

    return DEFAULT_OFFICE_FIELDS.map((def) => ({
        ...def,
        full_name: source?.[def.key]?.full_name || '',
        designation: source?.[def.key]?.designation || def.designation,
    }));
}

export default function SignatoryManagerModal({
    isOpen,
    onClose,
    isAdmin = false,
    routePrefix = 'superadmin',
    signatoryConfig = null,
}) {
    const departmentList = useMemo(() => {
        if (!isAdmin || !signatoryConfig?.byDepartment) return [];
        return Object.values(signatoryConfig.byDepartment).sort((a, b) =>
            String(a.department_name || '').localeCompare(String(b.department_name || ''))
        );
    }, [isAdmin, signatoryConfig]);

    const [selectedScope, setSelectedScope] = useState('');
    const [fields, setFields] = useState([]);
    const [presidentName, setPresidentName] = useState('');
    const [presidentDesignation, setPresidentDesignation] = useState('President');
    const [saving, setSaving] = useState(false);
    const [undoQueue, setUndoQueue] = useState(null);
    const undoTimerRef = useRef(null);

    useEffect(() => {
        if (!isOpen || !signatoryConfig) return;

        if (isAdmin) {
            const validScopes = new Set([
                ...departmentList.map((d) => String(d.department_id)),
                'global',
            ]);
            const nextScope = validScopes.has(selectedScope)
                ? selectedScope
                : (departmentList[0] ? String(departmentList[0].department_id) : 'global');

            if (nextScope !== selectedScope) {
                setSelectedScope(nextScope);
            }

            const targetData = nextScope === 'global'
                ? signatoryConfig
                : (signatoryConfig.byDepartment?.[nextScope] || {});

            setFields(normalizeFieldsFromSource(targetData));
        } else {
            setFields(normalizeFieldsFromSource(signatoryConfig));
        }

        setPresidentName(signatoryConfig.president?.full_name || '');
        setPresidentDesignation(signatoryConfig.president?.designation || 'President');
        setUndoQueue(null);
    }, [isOpen, isAdmin, signatoryConfig, departmentList, selectedScope]);

    useEffect(() => {
        return () => {
            if (undoTimerRef.current) clearTimeout(undoTimerRef.current);
        };
    }, []);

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

    const handleScopeChange = (nextScope) => {
        setSelectedScope(nextScope);
        setUndoQueue(null);
    };

    // FormBuilder-style Add Signatory Field
    const addSignatoryField = () => {
        const customCount = fields.filter((f) => f.is_custom).length + 1;
        const newField = {
            id: `custom_${Date.now()}`,
            key: `custom_${Date.now()}`,
            label: '',
            slot_hint: `Custom Field #${customCount}`,
            full_name: '',
            designation: '',
            is_custom: true,
        };
        setFields((prev) => [...prev, newField]);
    };

    // FormBuilder-style Remove Signatory Field with Undo Queue
    const removeSignatoryField = (fieldId) => {
        const originalIndex = fields.findIndex((f) => f.id === fieldId);
        if (originalIndex === -1) return;

        const fieldToDelete = fields[originalIndex];
        setFields((prev) => prev.filter((f) => f.id !== fieldId));

        if (undoTimerRef.current) clearTimeout(undoTimerRef.current);
        setUndoQueue({ field: fieldToDelete, index: originalIndex });
        undoTimerRef.current = setTimeout(() => setUndoQueue(null), 6000);
    };

    const undoRemoveField = () => {
        if (!undoQueue) return;
        if (undoTimerRef.current) clearTimeout(undoTimerRef.current);
        setFields((prev) => {
            const restored = [...prev];
            restored.splice(undoQueue.index, 0, undoQueue.field);
            return restored;
        });
        setUndoQueue(null);
    };

    const updateSignatoryField = (fieldId, prop, value) => {
        setFields((prev) =>
            prev.map((f) => (f.id === fieldId ? { ...f, [prop]: value } : f))
        );
    };

    const moveSignatoryField = (index, direction) => {
        const targetIndex = index + direction;
        if (targetIndex < 0 || targetIndex >= fields.length) return;
        setFields((prev) => {
            const updated = [...prev];
            const [moved] = updated.splice(index, 1);
            updated.splice(targetIndex, 0, moved);
            return updated;
        });
    };

    const handleSave = (e) => {
        e.preventDefault();
        setSaving(true);

        const serializedFields = fields.map((f, idx) => ({
            key: f.key,
            label: (f.label || '').trim() || `Additional Signatory #${idx + 1}`,
            full_name: (f.full_name || '').trim(),
            designation: (f.designation || '').trim(),
            is_custom: Boolean(f.is_custom),
        }));

        const payload = isAdmin
            ? {
                  department_id: selectedScope === 'global' ? null : Number(selectedScope),
                  fields: serializedFields,
                  president: {
                      full_name: presidentName.trim(),
                      designation: presidentDesignation.trim() || 'President',
                  },
              }
            : {
                  department_id: signatoryConfig?.department_id ?? null,
                  fields: serializedFields,
              };

        router.post(route(`${routePrefix}.signatories.department.save`), payload, {
            preserveScroll: true,
            preserveState: true,
            onSuccess: () => {
                setUndoQueue(null);
                showToast(
                    isAdmin
                        ? 'Office report signatories saved'
                        : 'Department report signatories saved'
                );
            },
            onError: (errs) =>
                showToast(Object.values(errs)[0] || 'Failed to save signatories', 'error'),
            onFinish: () => setSaving(false),
        });
    };

    const currentOfficeLabel = isAdmin
        ? selectedScope === 'global'
            ? 'University-Wide Summary (Global Reports)'
            : signatoryConfig?.byDepartment?.[selectedScope]?.department_name || 'Selected Office'
        : signatoryConfig?.department_name || 'My Department';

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
                                ? 'Add, edit, or remove fixed signatories per office/division and configure the University President.'
                                : 'Manage signatories specific to your office. University President is locked to Admin / Committee.'}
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
                    {isAdmin ? (
                        <div className="p-3.5 rounded-xl bg-emerald-50/70 border border-emerald-200 space-y-2">
                            <div className="flex items-center justify-between">
                                <label className="text-xs font-bold uppercase tracking-wider text-[#1E6031] flex items-center gap-1.5">
                                    <i className="fa-solid fa-building"></i>
                                    <span>Select Office / Division</span>
                                </label>
                                <span className="text-[10px] font-bold uppercase tracking-wider px-2 py-0.5 rounded bg-emerald-100 text-[#1E6031]">
                                    All Offices Access
                                </span>
                            </div>
                            <select
                                value={selectedScope}
                                onChange={(e) => handleScopeChange(e.target.value)}
                                className="w-full border-emerald-300 bg-white rounded-lg text-xs sm:text-sm font-semibold text-gray-800 focus:ring-[#009639] focus:border-[#009639]"
                            >
                                {departmentList.map((dept) => (
                                    <option key={dept.department_id} value={String(dept.department_id)}>
                                        {dept.department_name}
                                    </option>
                                ))}
                                <option value="global">University-Wide Summary (Global Reports)</option>
                            </select>
                        </div>
                    ) : (
                        <div className="px-3.5 py-2.5 rounded-xl bg-blue-50 border border-blue-200 text-xs text-blue-800 flex items-center justify-between gap-2">
                            <span>
                                <i className="fa-solid fa-building-user mr-1.5"></i>
                                Configuring signatories specific to <strong>{currentOfficeLabel}</strong>. Only the University President is locked.
                            </span>
                            <span className="text-[10px] font-bold uppercase tracking-wider px-2 py-0.5 rounded bg-blue-100 text-blue-900 shrink-0">
                                My Office Only
                            </span>
                        </div>
                    )}

                    {/* Dynamic Signatory Cards (FormBuilder-style Add / Remove / Reorder) */}
                    <div className="space-y-3">
                        {fields.length === 0 ? (
                            <div className="p-6 rounded-xl border-2 border-dashed border-gray-200 text-center text-xs text-gray-500">
                                No office signatory fields configured for <strong>{currentOfficeLabel}</strong>. Click &ldquo;Add Signatory Field&rdquo; below to add one.
                            </div>
                        ) : (
                            fields.map((field, index) => (
                                <div
                                    key={field.id}
                                    className={`p-4 rounded-xl border border-l-4 space-y-3 transition-all ${
                                        field.key === 'attested_by'
                                            ? 'bg-emerald-50/50 border-emerald-200 border-l-[#009639]'
                                            : field.is_custom
                                                ? 'bg-blue-50/40 border-blue-200 border-l-blue-500'
                                                : 'bg-gray-50 border-gray-200 border-l-[#1E6031]'
                                    }`}
                                >
                                    {/* Card Header: Order Controls & Remove */}
                                    <div className="flex items-center justify-between gap-2 pb-2 border-b border-gray-200/80">
                                        <div className="flex items-center gap-2">
                                            <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded bg-white border border-gray-200 text-[11px] font-bold text-gray-600">
                                                #{index + 1}
                                            </span>
                                            <div className="inline-flex items-center rounded border border-gray-200 bg-white overflow-hidden">
                                                <button
                                                    type="button"
                                                    onClick={() => moveSignatoryField(index, -1)}
                                                    disabled={index === 0}
                                                    className="px-2 py-0.5 text-gray-500 hover:bg-gray-100 hover:text-[#1E6031] disabled:opacity-30 disabled:cursor-not-allowed transition text-[11px]"
                                                    title="Move Up"
                                                >
                                                    <i className="fa-solid fa-arrow-up"></i>
                                                </button>
                                                <button
                                                    type="button"
                                                    onClick={() => moveSignatoryField(index, 1)}
                                                    disabled={index === fields.length - 1}
                                                    className="px-2 py-0.5 text-gray-500 hover:bg-gray-100 hover:text-[#1E6031] border-l border-gray-200 disabled:opacity-30 disabled:cursor-not-allowed transition text-[11px]"
                                                    title="Move Down"
                                                >
                                                    <i className="fa-solid fa-arrow-down"></i>
                                                </button>
                                            </div>
                                            {!field.is_custom && (
                                                <span className="text-xs font-bold uppercase tracking-wider text-[#1E6031]">
                                                    {field.label}
                                                </span>
                                            )}
                                        </div>

                                        <div className="flex items-center gap-2">
                                            {field.slot_hint && (
                                                <span className="hidden sm:inline text-[10px] text-gray-400 font-semibold">
                                                    {field.slot_hint}
                                                </span>
                                            )}
                                            <button
                                                type="button"
                                                onClick={() => removeSignatoryField(field.id)}
                                                className="text-red-500 hover:text-red-700 text-xs font-bold flex items-center gap-1 px-2 py-0.5 rounded hover:bg-red-50 transition"
                                            >
                                                <i className="fa-solid fa-xmark"></i>
                                                <span>Remove</span>
                                            </button>
                                        </div>
                                    </div>

                                    {/* Editable Signatory Role Label for Custom Added Fields */}
                                    {field.is_custom && (
                                        <div>
                                            <label className="block text-[11px] font-semibold text-gray-600 mb-1">
                                                Signatory Role / Header Label <span className="text-red-500">*</span>
                                            </label>
                                            <input
                                                type="text"
                                                value={field.label}
                                                onChange={(e) => updateSignatoryField(field.id, 'label', e.target.value)}
                                                placeholder="e.g., Noted by, Recommending Approval, Verified by"
                                                required
                                                className="w-full border-blue-200 bg-white rounded-lg text-xs sm:text-sm focus:ring-[#009639] focus:border-[#009639]"
                                            />
                                        </div>
                                    )}

                                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
                                        <div>
                                            <label className="block text-[11px] font-semibold text-gray-600 mb-1">Full Name</label>
                                            <input
                                                type="text"
                                                value={field.full_name}
                                                onChange={(e) => updateSignatoryField(field.id, 'full_name', e.target.value)}
                                                placeholder="e.g., JUAN A. DELA CRUZ"
                                                className="w-full border-gray-300 bg-white rounded-lg text-xs sm:text-sm focus:ring-[#009639] focus:border-[#009639]"
                                            />
                                        </div>
                                        <div>
                                            <label className="block text-[11px] font-semibold text-gray-600 mb-1">Designation</label>
                                            <input
                                                type="text"
                                                value={field.designation}
                                                onChange={(e) => updateSignatoryField(field.id, 'designation', e.target.value)}
                                                placeholder="e.g., (Unit Head), (Dean/Director)"
                                                className="w-full border-gray-300 bg-white rounded-lg text-xs sm:text-sm focus:ring-[#009639] focus:border-[#009639]"
                                            />
                                        </div>
                                    </div>
                                </div>
                            ))
                        )}
                    </div>

                    {/* Add Signatory Field Button (FormBuilder-style) */}
                    <div>
                        <button
                            type="button"
                            onClick={addSignatoryField}
                            className="w-full sm:w-auto px-4 py-2 border-2 border-[#009639]/40 text-[#1E6031] rounded-xl hover:bg-emerald-50 text-xs font-bold transition flex items-center justify-center gap-2"
                        >
                            <i className="fa-solid fa-plus"></i>
                            <span>Add Signatory Field</span>
                        </button>
                    </div>

                    {/* University President (Editable by Admin/FC only, Locked for Focal Person) */}
                    <div className="p-4 rounded-xl bg-amber-50/60 border border-amber-200 space-y-3">
                        <div className="flex items-center justify-between">
                            <span className="text-xs font-bold uppercase tracking-wider text-amber-900 flex items-center gap-1.5">
                                <i className="fa-solid fa-crown text-amber-600"></i>
                                University President (All Reports)
                            </span>
                            {isAdmin ? (
                                <span className="text-[10px] text-amber-800 font-semibold">Bottom-Right Slot (Institutional)</span>
                            ) : (
                                <span className="inline-flex items-center gap-1 text-[10px] font-bold uppercase tracking-wider px-2 py-0.5 rounded bg-amber-100 text-amber-900">
                                    <i className="fa-solid fa-lock text-[9px]"></i>
                                    Locked
                                </span>
                            )}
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

                    {/* Undo Bar for Removed Signatory Field */}
                    {undoQueue && (
                        <div className="px-4 py-2.5 rounded-xl bg-gray-900 text-white text-xs flex items-center justify-between gap-3">
                            <span>
                                <i className="fa-solid fa-trash-can mr-1.5 text-gray-400"></i>
                                Signatory field &ldquo;{undoQueue.field.label || 'Untitled'}&rdquo; removed.
                            </span>
                            <button
                                type="button"
                                onClick={undoRemoveField}
                                className="text-emerald-400 font-bold hover:text-emerald-300 bg-gray-800 px-3 py-1 rounded-lg transition shrink-0"
                            >
                                <i className="fa-solid fa-rotate-left mr-1"></i> Undo
                            </button>
                        </div>
                    )}

                    {/* Footer Actions */}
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
                            disabled={saving}
                            className="px-5 py-2 rounded-lg text-xs font-bold bg-[#009639] hover:bg-[#1E6031] text-white shadow-sm transition disabled:opacity-50 flex items-center gap-2"
                        >
                            <i className={`fa-solid ${saving ? 'fa-spinner fa-spin' : 'fa-floppy-disk'}`}></i>
                            <span>
                                {saving
                                    ? 'Saving...'
                                    : isAdmin
                                        ? 'Save Office Signatories'
                                        : 'Save My Office Signatories'}
                            </span>
                        </button>
                    </div>
                </form>
            </div>
        </div>
    );
}