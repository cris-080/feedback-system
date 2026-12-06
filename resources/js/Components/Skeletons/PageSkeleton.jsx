import React from 'react';
import DashboardSkeleton from './DashboardSkeleton';
import ReportsSkeleton from './ReportsSkeleton';
import FeedbackSkeleton from './FeedbackSkeleton';
import DepartmentsSkeleton from './DepartmentsSkeleton';
import FormsSkeleton from './FormsSkeleton';
import AccountsSkeleton from './AccountsSkeleton';
import ArchivesSkeleton from './ArchivesSkeleton';  
import AuditLogsSkeleton from './AuditLogsSkeleton';
import FormBuilderSkeleton from './FormBuilderSkeleton';
import RequestsSkeleton from './RequestsSkeleton';
import DepartmentConfigSkeleton from './DepartmentConfigSkeleton';
import FocalPersonFormsSkeleton from './FocalPersonFormsSkeleton';

export function resolveSuperGroupSkeleton(pathname) {
    const cleanPath = (pathname || '').replace(/\/+$/, '').toLowerCase();

    const isFocal = cleanPath.startsWith('/focal');

    if (
        !cleanPath.startsWith('/superadmin') &&
        !cleanPath.startsWith('/feedback-committee') &&
        !isFocal
    ) {
        return null;
    }

    if (cleanPath.endsWith('/dashboard')) {
        return 'dashboard';
    }

    if (cleanPath.endsWith('/reports')) {
        return 'reports';
    }

    if (cleanPath.endsWith('/feedbacks')) {
        return 'feedbacks';
    }

    if (isFocal && cleanPath.endsWith('/department')) {
        return 'focal-department';
    }

    if (cleanPath.endsWith('/departments')) {
        return 'departments';
    }

    if (isFocal && cleanPath.endsWith('/forms')) {
        return 'focal-forms';
    }

    if (cleanPath.endsWith('/forms')) {
        return 'forms';
    }

   if (cleanPath.endsWith('/form-builder')) {
        return 'form-builder';
    }

   if (/\/forms\/[^/]+\/edit$/.test(cleanPath)) {
        return 'form-edit';
    }

    if (cleanPath.endsWith('/users') || cleanPath.endsWith('/accounts')) {
        return 'accounts';
    }

    if (cleanPath.endsWith('/archives')) {
        return 'archives';
    }

    if (cleanPath.endsWith('/audit-logs')) {
        return 'audit-logs';
    }

    if (cleanPath.endsWith('/requests')) {
        return 'requests';
    }

    return null;
}

function GenericPageSkeleton() {
    return (
        <div className="max-w-7xl mx-auto space-y-6 pb-10" aria-busy="true" aria-label="Loading page">
            <div className="bg-white p-4 rounded-xl shadow-sm border border-gray-200 flex flex-col sm:flex-row justify-between items-center gap-4">
                <div className="skeleton-shimmer h-10 w-full sm:w-80 rounded-lg" />
                <div className="skeleton-shimmer h-10 w-full sm:w-36 rounded-lg" />
            </div>
            <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-6 space-y-4">
                {[0, 1, 2, 3, 4, 5].map((idx) => (
                    <div key={`generic-row-${idx}`} className="flex items-center gap-4">
                        <div className="skeleton-shimmer h-4 w-1/4 rounded-md" />
                        <div className="skeleton-shimmer h-4 w-1/3 rounded-md" />
                        <div className="skeleton-shimmer h-4 flex-1 rounded-md" />
                    </div>
                ))}
            </div>
        </div>
    );
}

export default function PageSkeleton({ pageKey, isSuperAdmin, isSuperGroup }) {
    switch (pageKey) {
        case 'dashboard':
            return <DashboardSkeleton isSuperAdmin={isSuperAdmin} isSuperGroup={isSuperGroup} />;
        case 'reports':
            return <ReportsSkeleton />;
        case 'feedbacks':
            return <FeedbackSkeleton isSuperGroup={isSuperGroup} />;
       case 'focal-department':
            return <DepartmentConfigSkeleton />;
        case 'departments':
            return <DepartmentsSkeleton canManage={isSuperGroup} />;
        case 'focal-forms':
            return <FocalPersonFormsSkeleton />;
        case 'forms':
            return <FormsSkeleton canManage={isSuperGroup} />;
        case 'form-builder':
            return <FormBuilderSkeleton />;
        case 'form-edit':
            return <FormBuilderSkeleton isEditing />;
        case 'accounts':
            return <AccountsSkeleton />;
        case 'archives':
            return <ArchivesSkeleton />;
        case 'audit-logs':
            return <AuditLogsSkeleton />;
        case 'requests':
            return <RequestsSkeleton />;
        case 'generic':
            return <GenericPageSkeleton />;
        default:
            return null;
    }
}