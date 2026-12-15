import React from 'react';
import { useState, useEffect, useRef } from 'react';
import { Head, Link, router, usePage, useForm } from '@inertiajs/react';
import SuperAdminLayout from '../../Layouts/SuperAdminLayout';
import Swal from 'sweetalert2';
import SearchFilter from '@/Components/SearchFilter';
import Pagination from '@/Components/Pagination';
import { FormsTableRowsSkeleton } from '@/Components/Skeletons/FormsSkeleton';
import useDelayedLoading from '@/Hooks/useDelayedLoading';

export default function ManageForms({forms, uniqueDepartments, filters, isSuperAdmin }) {
    const { flash, auth } = usePage().props; // <-- auth is defined here
    const userRole = auth?.user?.role?.toLowerCase()?.trim() || '';
    const isFeedbackCommittee = userRole === 'feedback committee' || userRole === 'feedbackcommittee';
    const canManage = Boolean(isSuperAdmin || isFeedbackCommittee);
    const routePrefix = isFeedbackCommittee ? 'feedback_committee' : 'superadmin';
    // Safely fallback to an empty array if uniqueDepartments is undefined
    const safeDepartments = uniqueDepartments || [];


    // --- SERVER-SIDE SEARCH & FILTER STATE ---
    const [searchQuery, setSearchQuery] = useState(filters?.search || '');
    const [statusFilter, setStatusFilter] = useState(filters?.status || '');
    const [departmentFilter, setDepartmentFilter] = useState(filters?.department || '');
    const [isTableLoading, setIsTableLoading] = useState(false);
    const showTableSkeleton = useDelayedLoading(isTableLoading, 150);

    const isInitialRender = useRef(true);

   
    useEffect(() => {
        if (!canManage) return;

        if (isInitialRender.current) {
            isInitialRender.current = false;
            return;
        }

        const timeout = setTimeout(() => {
            const queryParams = {};
            if (searchQuery) queryParams.search = searchQuery;
            if (statusFilter) queryParams.status = statusFilter;
            if (departmentFilter) queryParams.department = departmentFilter;

            router.get(
                route(`${routePrefix}.forms.index`),
                queryParams,
                {
                    preserveState: true,
                    preserveScroll: true,
                    replace: true,
                    onStart: () => setIsTableLoading(true),
                    onFinish: () => setIsTableLoading(false),
                }
            );
        }, 300);

        return () => clearTimeout(timeout);
    }, [searchQuery, statusFilter, departmentFilter, canManage, routePrefix]);

    // --- SWEETALERT2 TOAST NOTIFICATIONS ---
    useEffect(() => {
        if (flash?.success) {
            Swal.fire({
                title: 'Success!',
                text: flash.success,
                icon: 'success',
                timer: 3000,
                timerProgressBar: true,
                showConfirmButton: false,
                toast: true,
                position: 'top-end'
            });
        }
    }, [flash]);

    // --- SWEETALERT2 ACTION HANDLERS ---
    const handlePublish = (formId, formTitle) => {
        Swal.fire({
            title: 'Publish Form?',
            text: `Are you sure you want to publish "${formTitle}"? It will become active for the department.`,
            icon: 'question',
            showCancelButton: true,
            confirmButtonColor: '#16a34a',
            cancelButtonColor: '#6b7280',
            confirmButtonText: '<i class="fa-solid fa-upload"></i> Yes, Publish it!'
        }).then((result) => {
            if (result.isConfirmed) {
                router.put(route(`${routePrefix}.forms.publish`, formId), {}, { 
                    preserveScroll: true,
                    onSuccess: () => {
                        Swal.fire({
                            title: 'Published!',
                            text: `"${formTitle}" has been successfully published.`,
                            icon: 'success',
                            toast: true,
                            position: 'top-end',
                            timer: 3000,
                            timerProgressBar: true,
                            showConfirmButton: false
                        });
                    }
                });
            }
        });
    };

    const handleUnpublish = (formId, formTitle) => {
        Swal.fire({
            title: 'Unpublish Form?',
            text: `"${formTitle}" will be taken offline and reverted to Draft status.`,
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#ea580c',
            cancelButtonColor: '#6b7280',
            confirmButtonText: '<i class="fa-solid fa-eye-slash"></i> Yes, Unpublish it!'
        }).then((result) => {
            if (result.isConfirmed) {
                router.put(route(`${routePrefix}.forms.unpublish`, formId), {}, { 
                    preserveScroll: true,
                    onSuccess: () => {
                        Swal.fire({
                            title: 'Unpublished!',
                            text: `"${formTitle}" has been reverted to Draft.`,
                            icon: 'success',
                            toast: true,
                            position: 'top-end',
                            timer: 3000,
                            timerProgressBar: true,
                            showConfirmButton: false
                        });
                    }
                });
            }
        });
    };

    const handleArchive = (formId, formTitle) => {
        Swal.fire({
            title: 'Archive Form?',
            text: `"${formTitle}" will be hidden from the public portal.`,
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#f59e0b',
            cancelButtonColor: '#6b7280',
            confirmButtonText: '<i class="fa-solid fa-box-archive"></i> Yes, Archive it!'
        }).then((result) => {
            if (result.isConfirmed) {
                router.put(route(`${routePrefix}.forms.archive`, formId), {}, { 
                    preserveScroll: true,
                    onSuccess: () => {
                        Swal.fire({
                            title: 'Archived!',
                            text: `"${formTitle}" has been successfully archived.`,
                            icon: 'success',
                            toast: true,
                            position: 'top-end',
                            timer: 3000,
                            timerProgressBar: true,
                            showConfirmButton: false
                        });
                    }
                });
            }
        });
    };
   
    // --- DEPLOYMENT KIT MODAL STATE & HANDLERS ---
    const [isDeployModalOpen, setIsDeployModalOpen] = useState(false);
    const [isSending, setIsSending] = useState(false);

    const { data: deployData, setData: setDeployData, reset: resetDeploy } = useForm({
        department_id: '',
        department_name: '', 
        label: '',
        focal_person_email: ''
    });

  
    

    // Check if any filters are active
    const hasActiveFilters = Boolean(statusFilter || departmentFilter);
    const formList = forms?.data || forms || [];

    const getDisplayTitle = (form) => {
        const baseTitle = (form?.title || 'FEEDBACK FORM').trim();
        const dept = (form?.department_name || '').trim();

        if (!dept || dept.toLowerCase() === 'general') {
            return baseTitle;
        }

        if (baseTitle.toLowerCase().includes(dept.toLowerCase())) {
            return baseTitle;
        }

        return `${dept.toUpperCase()} ${baseTitle}`;
    };

    return (
        <SuperAdminLayout headerTitle={canManage ? "Manage Evaluation Forms" : "Department Evaluation Forms"}>
            <Head title="Manage Forms" />
            <div className="p-8 bg-gray-50 min-h-screen">
                
                <div className="max-w-7xl mx-auto space-y-6">
                    
                    {/* --- TOOLBAR SECTION (SuperAdmin & Feedback Committee) --- */}
                    {canManage && (
                        <div className="flex flex-col xl:flex-row justify-between items-start xl:items-center bg-white p-4 rounded-lg shadow-sm border border-gray-200 gap-4">
                            
                           <div className="flex flex-col sm:flex-row items-center gap-3 w-full xl:w-auto flex-wrap md:flex-nowrap">
                                
                                {/* Combined Search & Filter Component */}
                                <SearchFilter 
                                    searchValue={searchQuery}
                                    onSearchChange={setSearchQuery}
                                    searchPlaceholder="Search form title, ID..."
                                    hasActiveFilters={hasActiveFilters}
                                    onFilterReset={() => { setStatusFilter(''); setDepartmentFilter(''); }}
                                    filterTitle="Filter Forms"
                                >
                                    {/* Status Filter */}
                                    <div>
                                        <label className="block text-xs font-semibold text-gray-600 mb-1">By Status</label>
                                        <select 
                                            className="block w-full py-2 px-3 border border-gray-300 rounded-md text-xs focus:ring-[#009639] focus:border-[#009639] bg-white cursor-pointer"
                                            value={statusFilter}
                                            onChange={(e) => setStatusFilter(e.target.value)}
                                        >
                                            <option value="">All Statuses</option>
                                            <option value="Active">Active</option>
                                            <option value="Draft">Draft</option>
                                            {/* Removed the Archived option! */}
                                        </select>
                                    </div>

                                    {/* Department Filter */}
                                    <div>
                                        <label className="block text-xs font-semibold text-gray-600 mb-1">By Department</label>
                                        <select 
                                            className="block w-full py-2 px-3 border border-gray-300 rounded-md text-xs focus:ring-[#009639] focus:border-[#009639] bg-white cursor-pointer"
                                            value={departmentFilter}
                                            onChange={(e) => setDepartmentFilter(e.target.value)}
                                        >
                                            <option value="">All Departments</option>
                                            {safeDepartments.map(dept => (
                                                <option key={dept} value={dept}>
                                                    {dept}
                                                </option>
                                            ))}
                                        </select>
                                    </div>
                                </SearchFilter>

                            </div>

                          

                            {/* Action Buttons */}
                            <div className="flex w-full xl:w-auto gap-3 flex-col sm:flex-row">
                                <Link href={route(`${routePrefix}.forms.builder`)} className="bg-blue-600 hover:bg-blue-700 text-white px-6 py-2 rounded-md font-semibold text-sm transition shadow-sm w-full sm:w-auto text-center flex items-center justify-center whitespace-nowrap">
                                    <i className="fa-solid fa-plus mr-2"></i> Create Form
                                </Link>
                                
                            </div>
                        </div>
                    )}

                    {/* Forms Data Table */}
                    <div className="bg-white rounded-lg shadow overflow-hidden border border-gray-200">
                        <div className="overflow-x-auto">
                            <table className="min-w-full divide-y divide-gray-200">
                                <thead className="bg-[#009639] text-white">
                                    <tr>
                                        <th className="px-6 py-4 text-left text-xs font-bold uppercase tracking-wider">ID</th>
                                        <th className="px-6 py-4 text-left text-xs font-bold uppercase tracking-wider">Form Title</th>
                                        <th className="px-6 py-4 text-left text-xs font-bold uppercase tracking-wider">Offices/Departments</th>
                                        <th className="px-6 py-4 text-left text-xs font-bold uppercase tracking-wider">Status</th>
                                        <th className="px-6 py-4 text-center text-xs font-bold uppercase tracking-wider">Actions</th>
                                    </tr>
                                </thead>
                                <tbody className="bg-white divide-y divide-gray-200">
                                    {showTableSkeleton ? (
                                        <FormsTableRowsSkeleton rows={6} canManage={canManage} />
                                    ) : !(forms?.data || forms).length ? (
                                        <tr>
                                            <td colSpan={5} className="px-6 py-12 text-center text-gray-500">
                                                <i className="fa-solid fa-filter-circle-xmark text-4xl mb-4 block text-gray-300"></i>
                                                <p className="text-base font-semibold">No forms found</p>
                                                <p className="text-sm mt-1">Try adjusting your search or filter settings.</p>
                                            </td>
                                        </tr>
                                    ) : (
                                        (forms.data || forms).map((form) => {
                                            const displayTitle = getDisplayTitle(form);

                                            return (
                                            <tr key={form.form_id} className="hover:bg-gray-50 transition">
                                                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900">{form.form_id}</td>
                                                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-900 font-semibold">{displayTitle}</td>
                                                <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-600">
                                                    {form.department_name || 'General'}
                                                </td>
                                                <td className="px-6 py-4 whitespace-nowrap">
                                                    {form.status === 'Active' && <span className="px-3 py-1 inline-flex text-xs font-bold rounded-full bg-green-100 text-green-800">Active</span>}
                                                    {form.status === 'Draft' && <span className="px-3 py-1 inline-flex text-xs font-bold rounded-full bg-yellow-100 text-yellow-800">Draft</span>}
                                                    {form.status === 'Archived' && <span className="px-3 py-1 inline-flex text-xs font-bold rounded-full bg-gray-100 text-gray-800">Archived</span>}
                                                </td>
                                                <td className="px-6 py-4 whitespace-nowrap text-center text-sm font-medium space-x-2">
                                                    
                                                   {/* Preview Button */}
                                                    <a href={route(`${routePrefix}.forms.preview`, form.form_id)} 
                                                        target="_blank" 
                                                        rel="noreferrer"
                                                        className="w-8 h-8 bg-purple-100 text-purple-600 hover:bg-purple-600 hover:text-white rounded inline-flex justify-center items-center transition" 
                                                        title="Preview Live Form">
                                                        <i className="fa-solid fa-up-right-from-square"></i>
                                                    </a>
                                                    
                                                    {/* Modification Buttons (SuperAdmin & Feedback Committee) */}
                                                    {canManage && (
                                                        <>
                                                            {form.status === 'Draft' && (
                                                                <button onClick={() => handlePublish(form.form_id, displayTitle)} 
                                                                    className="w-8 h-8 bg-green-100 text-green-600 hover:bg-green-600 hover:text-white rounded inline-flex justify-center items-center transition" title="Publish">
                                                                    <i className="fa-solid fa-upload"></i>
                                                                </button>
                                                            )}

                                                            {form.status === 'Active' && (
                                                                <button onClick={() => handleUnpublish(form.form_id, displayTitle)} 
                                                                    className="w-8 h-8 bg-orange-100 text-orange-600 hover:bg-orange-600 hover:text-white rounded inline-flex justify-center items-center transition" title="Unpublish">
                                                                    <i className="fa-solid fa-eye-slash"></i>
                                                                </button>
                                                            )}
                                                            
                                                            <button onClick={() => handleArchive(form.form_id, displayTitle)} 
                                                                className="w-8 h-8 bg-amber-100 text-amber-600 hover:bg-amber-500 hover:text-white rounded inline-flex justify-center items-center transition" title="Archive">
                                                                <i className="fa-solid fa-box-archive"></i>
                                                            </button>

                                                            <Link href={route(`${routePrefix}.forms.edit`, form.form_id)}
                                                                className="w-8 h-8 bg-gray-100 text-gray-600 hover:bg-gray-600 hover:text-white rounded inline-flex justify-center items-center transition" title="Edit">
                                                                <i className="fa-solid fa-pen"></i>
                                                            </Link>
                                                        </>
                                                    )}
                                                </td>
                                            </tr>
                                            );
                                        })
                                    )}
                                </tbody>
                            </table>
                        </div>

                            {/* Server-Side Pagination */}
                                            <Pagination dataObject={forms} />
                    </div>
                </div>

                {/* --- DEPLOYMENT KIT MODAL UI --- */}
                {isDeployModalOpen && (
                    <div className="fixed inset-0 z-50 flex items-center justify-center bg-black bg-opacity-50 backdrop-blur-sm px-4">
                        <div className="bg-white rounded-xl shadow-2xl w-full max-w-lg overflow-hidden transform transition-all">
                            
                            {/* Modal Header */}
                            <div className="bg-green-600 px-6 py-4 flex justify-between items-center">
                                <h3 className="text-xl font-bold text-white">Deploy Evaluation Kit</h3>
                                <button 
                                    onClick={() => setIsDeployModalOpen(false)} 
                                    className="text-white hover:text-gray-200 focus:outline-none"
                                >
                                    <i className="fa-solid fa-xmark text-xl"></i>
                                </button>
                            </div>

                            {/* Modal Body */}
                            <form onSubmit={submitDeployment} className="p-6 space-y-5">
                                
                                {/* Synced Department (Read-Only) */}
                                <div>
                                    <label className="block text-sm font-semibold text-gray-700 mb-1">Target Department (Synced)</label>
                                    <div className="w-full bg-gray-100 border border-gray-300 rounded-md px-4 py-2 text-gray-600 font-medium">
                                        <i className="fa-solid fa-building mr-2"></i>
                                        {deployData.department_name}
                                    </div>
                                </div>

                                {/* Editable QR Label */}
                                <div>
                                    <label className="block text-sm font-semibold text-gray-700 mb-1">
                                        QR Code Label / Location <span className="text-red-500">*</span>
                                    </label>
                                    <input 
                                        type="text" 
                                        className="w-full border-gray-300 rounded-md shadow-sm focus:ring-green-500 focus:border-green-500"
                                        value={deployData.label} 
                                        onChange={e => setDeployData('label', e.target.value)} 
                                        required 
                                    />
                                    <p className="text-xs text-gray-500 mt-1">You can edit this to specify the exact desk (e.g., "Registrar Window 2").</p>
                                </div>

                                {/* Synced Focal Person Email (Read-Only) */}
                                <div>
                                    <label className="block text-sm font-semibold text-gray-700 mb-1">
                                        Focal Person Email Address (Synced)
                                    </label>
                                    <div className="w-full bg-gray-100 border border-gray-300 rounded-md px-4 py-2 text-gray-600 font-medium">
                                        <i className="fa-solid fa-envelope mr-2 text-gray-500"></i>
                                        {deployData.focal_person_email ? (
                                            <span>{deployData.focal_person_email}</span>
                                        ) : (
                                            <span className="text-red-500 italic text-sm">No email assigned in database</span>
                                        )}
                                    </div>
                                    <p className="text-xs text-gray-500 mt-1">The QR Code and direct link will be sent to this official address.</p>
                                </div>

                                {/* Modal Actions */}
                                <div className="pt-4 flex justify-end space-x-3 border-t">
                                    <button 
                                        type="button" 
                                        onClick={() => setIsDeployModalOpen(false)}
                                        className="px-5 py-2.5 bg-gray-200 text-gray-800 rounded-lg font-semibold hover:bg-gray-300 transition"
                                        disabled={isSending}
                                    >
                                        Cancel
                                    </button>
                                    <button 
                                        type="submit" 
                                
                                        disabled={isSending || !deployData.focal_person_email}
                                        className={`px-5 py-2.5 rounded-lg text-white font-semibold transition flex items-center ${
                                            (isSending || !deployData.focal_person_email) ? 'bg-green-400 cursor-not-allowed' : 'bg-green-600 hover:bg-green-700'
                                        }`}
                                    >
                                        {isSending ? (
                                            <>
                                                <i className="fa-solid fa-spinner fa-spin mr-2"></i> Deploying...
                                            </>
                                        ) : (
                                            <>
                                                <i className="fa-solid fa-paper-plane mr-2"></i> Send Kit
                                            </>
                                        )}
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                )}
            </div>
        </SuperAdminLayout>
    );
}