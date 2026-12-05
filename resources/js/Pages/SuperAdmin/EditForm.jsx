import { useState, useEffect } from 'react';
import { Head, Link, useForm, usePage } from '@inertiajs/react';
import SuperAdminLayout from '@/Layouts/SuperAdminLayout';
import Swal from 'sweetalert2';

export default function EditForm({ currentForm, existingFields, departments, departmentServices, departmentProviders}) {
    const { flash, auth } = usePage().props;
    const rawRole = auth?.user?.role?.toLowerCase()?.trim() || '';
    const routePrefix = (rawRole === 'feedback committee' || rawRole === 'feedbackcommittee') ? 'feedback_committee' : 'superadmin';

    const formDetails = currentForm?.data || currentForm || {};

   const formattedFields = (existingFields || []).map(f => {
        let mappedOptions = f.options?.map(option => typeof option === 'object' ? option?.option_label : option).filter(Boolean) || [];
        
        if (f.field_label.toUpperCase().includes('SQD')) {
            mappedOptions = mappedOptions.filter(opt => opt !== 'N/A' && opt !== 'n/a');
        }

        return {
            field_id: f.field_id,
            step_number: f.step_number || 4,
            field_label: f.field_label,
            input_type: f.input_type,
            is_required: f.is_required === 1,
            options: mappedOptions
        };
    });

    const { data, setData, post, processing, transform } = useForm({
        header_1: formDetails?.header_1 || 'Republic of the Philippines',
        header_2: formDetails?.header_2 || 'CENTRAL LUZON STATE UNIVERSITY',
        header_3: formDetails?.header_3 || 'Science City of Muñoz, Nueva Ecija',
        title: formDetails?.title || "CITIZEN'S CHARTER FEEDBACK FORM", 
        tagline: formDetails?.tagline || 'HELP US SERVE YOU BETTER!',
        department_id: formDetails?.department_id || '',
        form_type: formDetails?.form_type || 'CC',
        description: formDetails?.description || '',
        fields: formattedFields,
        step_1_instruction: formDetails?.step_1_instruction || 'This Client Satisfaction Measurement (CSM) tracks the customer experience of government offices. Your feedback on your recently concluded transaction will help this office provide a better service. Personal information shared will be kept confidential and you always have the option to not answer this form.',
        step_2_instruction: formDetails?.step_2_instruction || 'The Citizen’s Charter is an official document that reflects the services of a government agency/office including its requirements, fees and processing times among others.',
    });

   const [undoQueue, setUndoQueue] = useState(null);
    
    // --- NEW: Track Unlocked Fields ---
    const [unlockedFields, setUnlockedFields] = useState([]);

    // --- Drag-and-Drop Reordering State ---
    const [draggableFieldId, setDraggableFieldId] = useState(null);
    const [draggedField, setDraggedField] = useState(null);
    const [dragOverFieldId, setDragOverFieldId] = useState(null);

   const selectedDepartmentName = departments?.find(d => String(d.department_id) === String(data.department_id))?.department_name || '(Select a Department)';

    const buildFormTitle = (formType, deptName) => {
        const baseTitle = formType === 'CC' ? "CITIZEN'S CHARTER FEEDBACK FORM" : "FEEDBACK FORM";
        const cleanDept = (deptName || '').trim();
        if (!cleanDept || cleanDept === '(Select a Department)' || cleanDept.toLowerCase() === 'general') {
            return baseTitle;
        }
        return `${cleanDept.toUpperCase()} ${baseTitle}`;
    };

    useEffect(() => {
        const expectedTitle = buildFormTitle(data.form_type, selectedDepartmentName);
        if (data.title !== expectedTitle) {
            setData('title', expectedTitle);
        }
    }, [data.form_type, selectedDepartmentName]);

    // --- UPDATED: Dynamic Sync now skips unlocked fields ---
    useEffect(() => {
        if (data.department_id) {
            const services = departmentServices[data.department_id] || [];
            const providers = departmentProviders ? (departmentProviders[data.department_id] || []) : [];
            
            setData(currentData => {
                const updatedFields = currentData.fields.map(field => {
                    
                    if (unlockedFields.includes(field.field_id)) {
                        return field;
                    }

                    const normalizedLabel = field.field_label.trim().replace(/:$/, '');
                    
                    if (normalizedLabel.toLowerCase().includes('service availed')) {
                        const newOptions = services.length > 0 ? services : ['General Transaction'];
                        return { ...field, input_type: 'dropdown', options: newOptions };
                    }
                    
                    if (normalizedLabel === 'Name of Office/Department') {
                        return { ...field, input_type: 'text', options: [selectedDepartmentName] };
                    }

                    if (normalizedLabel === 'Name of Service Provider') {
                        const providerNames = providers.length > 0 ? providers.map(p => p.name) : ['(No providers configured)'];
                        return { ...field, input_type: 'text', options: providerNames };
                    }

                    if (normalizedLabel === 'Position of Service Provider') {
                        return { ...field, input_type: 'text', options: ['(Auto-filled based on provider)'] };
                    }
                    
                    return field;
                });
                return { ...currentData, fields: updatedFields };
            });
        }
    }, [data.department_id, departmentServices, departmentProviders, departments, selectedDepartmentName, unlockedFields]);

    const getStepTitle = (step) => {
        const isCC = data.form_type === 'CC';
        switch(step) {
            case 1: return "Step 1: General Transaction Profile";
            case 2: return "Step 2: Citizen's Charter (CC) Questions";
            case 3: return isCC ? "Step 3: Service Quality Dimensions (SQD)" : "Step 2: Service Quality Dimensions (SQD)";
            case 4: return isCC ? "Step 4: Overall Institutional Experience" : "Step 3: Overall Institutional Experience";
            default: return `Step ${step}`;
        }
    };

    const addQuestion = (stepNumber) => {
        const newField = {
            field_id: Date.now(), 
            step_number: stepNumber,
            field_label: '',
            input_type: 'text',
            is_required: true,
            options: ['Option 1']
        };
        setData('fields', [...data.fields, newField]);

        Swal.fire({
            title: 'Question Added',
            text: `A new question was added to Step ${stepNumber}.`,
            icon: 'success',
            toast: true,
            position: 'top-end',
            timer: 2000,
            showConfirmButton: false,
            timerProgressBar: true
        });
    };

    const removeQuestion = (fieldId) => {
        const fieldToDelete = data.fields.find(f => f.field_id === fieldId);

        Swal.fire({
            title: 'Remove Question?',
            text: fieldToDelete?.field_label 
                ? `Are you sure you want to remove "${fieldToDelete.field_label}"?` 
                : 'Are you sure you want to remove this question?',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#dc2626',
            cancelButtonColor: '#6b7280',
            confirmButtonText: 'Yes, Remove'
        }).then((result) => {
            if (result.isConfirmed) {
                setData('fields', data.fields.filter(f => f.field_id !== fieldId));
                setUndoQueue(fieldToDelete);
                setTimeout(() => setUndoQueue(null), 6000);

                Swal.fire({
                    title: 'Question Removed',
                    text: 'You can undo this action within the next few seconds.',
                    icon: 'info',
                    toast: true,
                    position: 'top-end',
                    timer: 3000,
                    showConfirmButton: false,
                    timerProgressBar: true
                });
            }
        });
    };

    const undoRemove = () => {
        if (undoQueue) {
            setData('fields', [...data.fields, undoQueue].sort((a, b) => a.display_order - b.display_order));
            setUndoQueue(null);

            Swal.fire({
                title: 'Restored',
                text: 'The question has been restored.',
                icon: 'success',
                toast: true,
                position: 'top-end',
                timer: 2000,
                showConfirmButton: false,
                timerProgressBar: true
            });
        }
    };

    const updateField = (fieldId, key, value) => {
        setData('fields', data.fields.map(f => f.field_id === fieldId ? { ...f, [key]: value } : f));
    };

    const addOption = (fieldId) => {
        const field = data.fields.find(f => f.field_id === fieldId);
        const newOptions = [...(field.options || []), `Option ${(field.options?.length || 0) + 1}`];
        updateField(fieldId, 'options', newOptions);
    };

    const removeOption = (fieldId, optionIndex) => {
        const field = data.fields.find(f => f.field_id === fieldId);
        if (field?.options?.length <= 1) {
            Swal.fire({
                title: 'Action Denied',
                text: 'A selectable question must contain at least one option.',
                icon: 'warning',
                confirmButtonColor: '#f59e0b',
                confirmButtonText: 'Understood'
            });
            return;
        }

        const newOptions = field.options.filter((_, idx) => idx !== optionIndex);
        updateField(fieldId, 'options', newOptions);
    };

    const updateOption = (fieldId, optionIndex, value) => {
        const field = data.fields.find(f => f.field_id === fieldId);
        const newOptions = [...field.options];
        newOptions[optionIndex] = value;
        updateField(fieldId, 'options', newOptions);
    };

    // --- Toggle Lock Mechanism ---
    const toggleLock = (fieldId) => {
        if (unlockedFields.includes(fieldId)) {
            setUnlockedFields(unlockedFields.filter(id => id !== fieldId));
            Swal.fire({
                title: 'Field Locked',
                text: 'Field configuration is locked and re-synced with defaults.',
                icon: 'info',
                toast: true,
                position: 'top-end',
                timer: 2000,
                showConfirmButton: false
            });
        } else {
            Swal.fire({
                title: 'Unlock Auto-Sync?',
                text: 'Unlocking allows you to manually edit this field and its options. If you change the question label, it will completely detach from the system and become a standard question.',
                icon: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#f59e0b',
                cancelButtonColor: '#6b7280',
                confirmButtonText: 'Yes, Unlock it'
            }).then((result) => {
                if (result.isConfirmed) {
                    setUnlockedFields([...unlockedFields, fieldId]);
                }
            });
        }
    };

    // --- Drag-and-Drop & Up/Down Reordering (Within Step) ---
    const reorderStepField = (stepNumber, sourceFieldId, targetFieldId) => {
        if (!sourceFieldId || !targetFieldId || sourceFieldId === targetFieldId) return;

        setData((currentData) => {
            const stepFields = currentData.fields.filter((f) => f.step_number === stepNumber);
            const fromIndex = stepFields.findIndex((f) => f.field_id === sourceFieldId);
            const toIndex = stepFields.findIndex((f) => f.field_id === targetFieldId);

            if (fromIndex === -1 || toIndex === -1 || fromIndex === toIndex) {
                return currentData;
            }

            const reorderedStep = [...stepFields];
            const [movedItem] = reorderedStep.splice(fromIndex, 1);
            reorderedStep.splice(toIndex, 0, movedItem);

            let stepCursor = 0;
            const nextFields = currentData.fields.map((f) =>
                f.step_number === stepNumber ? reorderedStep[stepCursor++] : f
            );

            return { ...currentData, fields: nextFields };
        });
    };

    const moveQuestion = (stepNumber, fieldId, direction) => {
        const stepFields = data.fields.filter((f) => f.step_number === stepNumber);
        const currentIndex = stepFields.findIndex((f) => f.field_id === fieldId);
        const targetIndex = currentIndex + direction;
        if (currentIndex === -1 || targetIndex < 0 || targetIndex >= stepFields.length) return;
        reorderStepField(stepNumber, fieldId, stepFields[targetIndex].field_id);
    };

    const handleDragStart = (e, stepNumber, fieldId) => {
        setDraggedField({ stepNumber, fieldId });
        e.dataTransfer.effectAllowed = 'move';
        e.dataTransfer.setData('text/plain', String(fieldId));
    };

    const handleDragOver = (e, stepNumber, fieldId) => {
        if (!draggedField || draggedField.stepNumber !== stepNumber) return;
        e.preventDefault();
        e.dataTransfer.dropEffect = 'move';
        if (dragOverFieldId !== fieldId) {
            setDragOverFieldId(fieldId);
        }
    };

    const handleDrop = (e, stepNumber, targetFieldId) => {
        e.preventDefault();
        if (draggedField && draggedField.stepNumber === stepNumber) {
            reorderStepField(stepNumber, draggedField.fieldId, targetFieldId);
        }
        setDraggedField(null);
        setDragOverFieldId(null);
        setDraggableFieldId(null);
    };

    const handleDragEnd = () => {
        setDraggedField(null);
        setDragOverFieldId(null);
        setDraggableFieldId(null);
    };

   const submitForm = (e) => {
        e.preventDefault();
        const formId = currentForm?.data?.form_id || currentForm?.form_id || currentForm?.id;
        
        if (!formId) {
            Swal.fire({
                title: 'Missing Identifier',
                text: 'Form ID is undefined. Unable to process changes.',
                icon: 'error',
                confirmButtonColor: '#dc2626'
            });
            return;
        }

       transform((currentData) => ({
            ...currentData,
            fields: currentData.form_type === 'Non-CC'
                ? currentData.fields.filter(f => f.step_number !== 2)
                : currentData.fields,
        }));

        post(route(`${routePrefix}.forms.update`, formId), {
            preserveScroll: true,
            replace: true,
            onError: (errs) => {
                Swal.fire({
                    title: 'Save Failed',
                    text: Object.values(errs)[0] || 'Unable to update form. Please verify input fields.',
                    icon: 'error',
                    confirmButtonColor: '#dc2626'
                });
            }
        });
    };

    useEffect(() => {
        if (flash?.success) {
            Swal.fire({
                title: 'Success!',
                text: flash.success,
                icon: 'success',
                toast: true,
                position: 'top-end',
                timer: 3000,
                showConfirmButton: false
            });
        }
        if (flash?.error) {
            Swal.fire({
                title: 'Cannot Update Form',
                text: flash.error,
                icon: 'error',
                confirmButtonColor: '#dc2626'
            });
        }
    }, [flash]);

    return (
        <SuperAdminLayout headerTitle="Edit Form Builder">
            <Head title={`Edit Form - ${data.title}`} />
            
           <div className="max-w-7xl mx-auto space-y-8 pb-24">
                <div className="bg-amber-50 border-l-4 border-amber-500 p-4 rounded text-amber-800 text-sm mb-4 shadow-sm">
                    <strong><i className="fa-solid fa-circle-info mr-2"></i> Invisible Versioning Active:</strong> Saving changes will automatically archive the current version and generate a new active version to protect historical analytics.
                </div>

                <div className="bg-white p-8 rounded-lg shadow-sm border border-gray-200">
                    <form onSubmit={submitForm}>
                        
                        <div className="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
                            <div>
                                <label className="block text-sm font-semibold text-gray-700 mb-2">Target Department</label>
                                <select className="w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500" 
                                    value={data.department_id || ''}
                                   onChange={e => {
                                        const newDeptId = e.target.value;
                                        const selectedDept = departments?.find(d => String(d.department_id) === String(newDeptId));
                                        const classification = selectedDept?.classification || data.form_type;
                                        setData(prev => ({
                                            ...prev,
                                            department_id: newDeptId,
                                            form_type: classification,
                                            title: buildFormTitle(classification, selectedDept?.department_name || ''),
                                        }));
                                    }} required>
                                    <option value="" disabled>-- Select a Department --</option>
                                    {departments?.map(dept => (
                                        <option key={dept.department_id} value={dept.department_id}>{dept.department_name}</option>
                                    ))}
                                </select>
                            </div>
                            <div>
                                <label className="block text-sm font-semibold text-gray-700 mb-2">Form Type &amp; Title</label>
                                <select className="w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 font-semibold" 
                                    value={data.form_type}
                                    onChange={e => {
                                        const nextType = e.target.value;
                                        setData(prev => ({
                                            ...prev,
                                            form_type: nextType,
                                            title: buildFormTitle(nextType, selectedDepartmentName),
                                        }));
                                    }} required>
                                    <option value="CC">{buildFormTitle('CC', selectedDepartmentName)} (CC)</option>
                                    <option value="Non-CC">{buildFormTitle('Non-CC', selectedDepartmentName)} (Non-CC)</option>
                                </select>
                            </div>
                            <div>
                                <label className="block text-sm font-semibold text-gray-700 mb-2">Landing Page Tagline</label>
                                <input type="text" className="w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 uppercase"
                                    value={data.tagline} onChange={e => setData('tagline', e.target.value)} placeholder="HELP US SERVE YOU BETTER!" />
                            </div>
                            <div>
                                <label className="block text-sm font-semibold text-gray-700 mb-2">Form Description (Optional)</label>
                                <textarea className="w-full border-gray-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500" rows="1"
                                    value={data.description} onChange={e => setData('description', e.target.value)}></textarea>
                            </div>
                        </div>

                        <hr className="my-8 border-gray-200" />
                        <div className="text-center mb-8">
                            <h4 className="text-xl font-bold text-gray-800">Construct Your Form Canvas</h4>
                            <p className="inline-flex items-center gap-2 mt-2 px-4 py-1.5 rounded-full bg-blue-50 border border-blue-200 text-xs font-medium text-blue-800">
                                <i className="fa-solid fa-grip-vertical text-blue-600"></i>
                                <span>Drag and drop question cards using the grip handle (or click the up/down arrows) to reorder questions within each step.</span>
                            </p>
                        </div>
                        
                        {[1, 2, 3, 4].map(step => {
                            if (step === 2 && data.form_type === 'Non-CC') return null;

                            return (
                                <div key={`step-${step}`} className="bg-white p-6 rounded-lg border-2 border-blue-600 mb-8 shadow-sm">
                                    <h3 className="text-lg font-bold text-blue-700 border-b pb-3 mb-6">{getStepTitle(step)}</h3>
                                    
                                    {/* RESTORED: Step 1 Instruction Edit Field */}
                                    {step === 1 && (
                                        <div className="mb-6 space-y-3">
                                            <div className="bg-blue-50 border border-blue-200 p-4 rounded-md">
                                                <label className="block text-sm font-bold text-blue-800 mb-2"><i className="fa-solid fa-circle-info mr-1"></i> Step 1 Instructions</label>
                                                <textarea className="w-full border-blue-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 text-sm text-gray-700" rows="3" value={data.step_1_instruction} onChange={e => setData('step_1_instruction', e.target.value)}></textarea>
                                            </div>
                                            <div className="bg-emerald-50 border border-emerald-200 px-4 py-2.5 rounded-md text-xs text-emerald-800">
                                                <i className="fa-solid fa-lock mr-1.5"></i>
                                                <strong>Built-in Step 1 Fields:</strong> <em>Email Address</em> and <em>Date of Transaction</em> are automatically included on the live form—no need to add them below.
                                            </div>
                                        </div>
                                    )}

                                    {/* RESTORED: Step 2 Instruction Edit Field */}
                                    {step === 2 && data.form_type === 'CC' && (
                                        <div className="mb-6 bg-blue-50 border border-blue-200 p-4 rounded-md">
                                            <label className="block text-sm font-bold text-blue-800 mb-2"><i className="fa-solid fa-circle-info mr-1"></i> Step 2 Instructions</label>
                                            <textarea className="w-full border-blue-300 rounded-md shadow-sm focus:ring-blue-500 focus:border-blue-500 text-sm text-gray-700" rows="2" value={data.step_2_instruction} onChange={e => setData('step_2_instruction', e.target.value)}></textarea>
                                        </div>
                                    )}
                                    
                                    {data.fields.filter(f => f.step_number === step).map((field, index, stepFields) => {
                                        
                                        // --- UPDATED LOCK LOGIC ---
                                        const normalizedLabel = field.field_label.trim().replace(/:$/, '');
                                        const isSystemManaged = [
                                            'Name of Office/Department', 'Service Availed', 
                                            'Name of Service Provider', 'Position of Service Provider'
                                        ].includes(normalizedLabel) || normalizedLabel.toLowerCase().includes('service availed');
                                        
                                        const isLocked = isSystemManaged && !unlockedFields.includes(field.field_id); 
                                        const requiresOptions = ['dropdown', 'radio', 'radio_card', 'multiselect'].includes(field.input_type);
                                        const isDragging = draggedField?.fieldId === field.field_id;
                                        const isDragOver = dragOverFieldId === field.field_id && draggedField?.stepNumber === step && !isDragging;

                                        return (
                                            <div
                                                key={`field-${step}-${field.field_id}`}
                                                draggable={draggableFieldId === field.field_id}
                                                onDragStart={(e) => handleDragStart(e, step, field.field_id)}
                                                onDragOver={(e) => handleDragOver(e, step, field.field_id)}
                                                onDrop={(e) => handleDrop(e, step, field.field_id)}
                                                onDragEnd={handleDragEnd}
                                                className={`p-5 mb-5 rounded-md border transition-all relative ${
                                                    isLocked ? 'bg-gray-100 border-gray-300 border-l-4 border-l-gray-500' : 'bg-gray-50 border-gray-200 border-l-4 border-l-blue-500'
                                                } ${isDragging ? 'opacity-40 scale-[0.99]' : ''} ${
                                                    isDragOver ? 'ring-2 ring-blue-500 border-blue-400 bg-blue-50/40' : ''
                                                }`}
                                            >
                                                
                                                {/* CARD HEADER: DRAG HANDLE, MOVE CONTROLS & LOCK/REMOVE */}
                                                <div className="flex items-center justify-between gap-2 pb-3 mb-4 border-b border-gray-200/80">
                                                    <div className="flex items-center gap-2">
                                                        <span
                                                            onMouseEnter={() => setDraggableFieldId(field.field_id)}
                                                            onMouseLeave={() => { if (!draggedField) setDraggableFieldId(null); }}
                                                            className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded bg-white border border-gray-200 text-gray-500 hover:text-blue-600 hover:border-blue-300 cursor-grab active:cursor-grabbing select-none text-xs font-semibold shadow-xs transition"
                                                            title="Drag to reorder question"
                                                        >
                                                            <i className="fa-solid fa-grip-vertical"></i>
                                                            <span>#{index + 1}</span>
                                                        </span>
                                                        <div className="inline-flex items-center rounded border border-gray-200 bg-white overflow-hidden">
                                                            <button
                                                                type="button"
                                                                onClick={() => moveQuestion(step, field.field_id, -1)}
                                                                disabled={index === 0}
                                                                className="px-2 py-1 text-gray-500 hover:bg-gray-100 hover:text-blue-600 disabled:opacity-30 disabled:cursor-not-allowed transition text-xs"
                                                                title="Move Up"
                                                            >
                                                                <i className="fa-solid fa-arrow-up"></i>
                                                            </button>
                                                            <button
                                                                type="button"
                                                                onClick={() => moveQuestion(step, field.field_id, 1)}
                                                                disabled={index === stepFields.length - 1}
                                                                className="px-2 py-1 text-gray-500 hover:bg-gray-100 hover:text-blue-600 border-l border-gray-200 disabled:opacity-30 disabled:cursor-not-allowed transition text-xs"
                                                                title="Move Down"
                                                            >
                                                                <i className="fa-solid fa-arrow-down"></i>
                                                            </button>
                                                        </div>
                                                    </div>

                                                    {isSystemManaged ? (
                                                        <button type="button" onClick={() => toggleLock(field.field_id)} 
                                                            className={`px-3 py-1.5 rounded text-xs font-bold transition flex items-center ${isLocked ? 'bg-gray-200 text-gray-600 hover:bg-amber-100 hover:text-amber-700' : 'bg-amber-100 text-amber-700 hover:bg-gray-200 hover:text-gray-600'}`}>
                                                            <i className={`fa-solid ${isLocked ? 'fa-lock' : 'fa-unlock'} mr-1.5`}></i> 
                                                            {isLocked ? 'Auto-Synced' : 'Unlocked'}
                                                        </button>
                                                    ) : (
                                                        <button type="button" onClick={() => removeQuestion(field.field_id)} className="text-red-500 hover:text-red-700 text-sm font-bold">
                                                            <i className="fa-solid fa-xmark mr-1"></i> Remove
                                                        </button>
                                                    )}
                                                </div>

                                                <div className="grid grid-cols-1 md:grid-cols-12 gap-6">
                                                    <div className="md:col-span-7">
                                                        <label className="block text-sm font-semibold text-gray-700 mb-2">Question Label</label>
                                                        <input type="text" className={`w-full border-gray-300 rounded-md shadow-sm ${isLocked ? 'bg-gray-200 text-gray-500 cursor-not-allowed' : ''}`}
                                                            value={field.field_label} onChange={e => updateField(field.field_id, 'field_label', e.target.value)} 
                                                            disabled={isLocked} required />
                                                    </div>
                                                    
                                                    <div className="md:col-span-5">
                                                        <label className="block text-sm font-semibold text-gray-700 mb-2">Input Type</label>
                                                       <select className={`w-full border-gray-300 rounded-md shadow-sm ${isLocked ? 'bg-gray-200 text-gray-500 cursor-not-allowed' : ''}`}
                                                            value={field.input_type} onChange={e => updateField(field.field_id, 'input_type', e.target.value)} 
                                                            disabled={isLocked}>
                                                            <option value="text">Short Text</option>
                                                            <option value="number">Number</option>
                                                            <option value="dropdown">Dropdown Menu</option>
                                                            <option value="radio">Normal Radio Buttons</option>
                                                            <option value="radio_card">Card/Chip Options</option>
                                                            <option value="star_rating">Star Rating (1–5)</option>
                                                            <option value="multiselect">Multi-Select</option>
                                                        </select>
                                                    </div>
                                                </div>

                                                <div className="mt-4 flex items-center">
                                                    <input type="checkbox" className="h-4 w-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500 disabled:opacity-50"
                                                        checked={field.is_required} onChange={e => updateField(field.field_id, 'is_required', e.target.checked)} 
                                                        disabled={isLocked} />
                                                    <label className="ml-2 block text-sm text-gray-900">Make this question required</label>
                                                </div>

                                                {requiresOptions && (
                                                    <div className="mt-6 pt-6 border-t border-dashed border-gray-300">
                                                        <label className="block text-sm font-semibold text-gray-700 mb-3">Choices / Options</label>
                                                        
                                                        <div className="space-y-3">
                                                            {field.options && field.options.map((opt, idx) => (
                                                                <div key={idx} className="flex items-center space-x-2">
                                                                    <input type="text" className={`flex-1 border-gray-300 rounded-md shadow-sm ${isLocked ? 'bg-gray-200 cursor-not-allowed' : ''}`}
                                                                        value={opt} onChange={e => updateOption(field.field_id, idx, e.target.value)} 
                                                                        disabled={isLocked} placeholder={`Option ${idx + 1}`} required />
                                                                    
                                                                    {!isLocked && (
                                                                        <button type="button" onClick={() => removeOption(field.field_id, idx)} className="px-3 py-2 bg-red-100 text-red-600 hover:bg-red-200 rounded-md">
                                                                            <i className="fa-solid fa-trash"></i>
                                                                        </button>
                                                                    )}
                                                                </div>
                                                            ))}
                                                        </div>
                                                        
                                                        {!isLocked ? (
                                                            <button type="button" onClick={() => addOption(field.field_id)} className="mt-4 px-4 py-2 text-sm bg-gray-100 text-gray-700 hover:bg-gray-200 rounded-md font-medium">
                                                                <i className="fa-solid fa-plus mr-2"></i> Add Option
                                                            </button>
                                                        ) : (
                                                            <p className="mt-3 text-xs text-amber-700 bg-amber-50 border border-amber-200 p-2 rounded flex items-center">
                                                                <i className="fa-solid fa-lock mr-2"></i> Auto-synced options. Click "Auto-Synced" above to override.
                                                            </p>
                                                        )}
                                                    </div>
                                                )}
                                            </div>
                                        );
                                    })}

                                    <button type="button" onClick={() => addQuestion(step)} className="mt-2 px-4 py-2 border-2 border-blue-200 text-blue-700 rounded-md hover:bg-blue-50 font-medium">
                                        <i className="fa-solid fa-plus mr-2"></i> Add Question to {getStepTitle(step).split(':')[0]}
                                    </button>
                                </div>
                            );
                        })}
                        
                    {/* --- REPLACE THE OLD BUTTONS WITH THIS --- */}
                        <div className="py-6 text-center text-gray-400 font-medium text-sm">
                            <i className="fa-solid fa-check-circle mr-1"></i> Form canvas complete. Use the floating action menu to save.
                        </div>

                        {/* Floating Action Menu (Always visible) */}
                        <div className="fixed bottom-8 right-8 z-50 flex items-center space-x-4 bg-white/95 backdrop-blur-md p-4 rounded-2xl shadow-[0_10px_40px_-10px_rgba(0,0,0,0.3)] border border-gray-200 hover:shadow-[0_10px_40px_-10px_rgba(0,0,0,0.4)] transition-shadow">
                            <div className="hidden sm:block pr-4 border-r border-gray-200">
                                <p className="text-xs font-bold text-gray-500 uppercase tracking-widest text-right">Unsaved Changes</p>
                                <p className="text-sm font-bold text-[#009639]">Ready to Save</p>
                            </div>
                           <Link href={route(`${routePrefix}.forms.index`)} className="px-5 py-2.5 text-gray-700 bg-gray-100 hover:bg-gray-200 rounded-xl font-bold transition flex items-center border border-gray-200">
                                <i className="fa-solid fa-xmark mr-2 text-red-500"></i> Cancel
                            </Link>
                            <button type="submit" disabled={processing} className="bg-[#009639] text-white px-8 py-2.5 rounded-xl font-bold hover:bg-[#1E6031] transition shadow-md disabled:opacity-75 flex items-center">
                                {processing ? (
                                    <><i className="fa-solid fa-spinner fa-spin mr-2"></i> Saving...</>
                                ) : (
                                    <><i className="fa-solid fa-floppy-disk mr-2"></i> Save Changes</>
                                )}
                            </button>
                        </div>
                    </form>
                </div>
            </div>

            {undoQueue && (
                <div className="fixed bottom-8 left-1/2 transform -translate-x-1/2 bg-gray-900/95 backdrop-blur-sm text-white px-6 py-4 rounded-full shadow-2xl flex items-center space-x-6 z-[60]">
                    <span className="font-medium"><i className="fa-solid fa-trash-can mr-2 text-gray-400"></i> Question removed.</span>
                    <button type="button" onClick={undoRemove} className="text-emerald-400 font-bold hover:text-emerald-300 bg-gray-800 px-3 py-1.5 rounded-full transition">
                        <i className="fa-solid fa-rotate-left mr-1"></i> Undo
                    </button>
                </div>
            )}
        </SuperAdminLayout>
    );
}