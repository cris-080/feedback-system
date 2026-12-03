import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export function FormsTableRowsSkeleton({ rows = 6, canManage = true }) {
    const titleWidths = ['w-56', 'w-48', 'w-64', 'w-52', 'w-60', 'w-44'];
    const deptWidths = ['w-44', 'w-36', 'w-48', 'w-40', 'w-32', 'w-44'];

    return (
        <>
            {Array.from({ length: rows }).map((_, idx) => (
                <tr key={`forms-row-skeleton-${idx}`} aria-hidden="true">
                    {/* ID */}
                    <td className="px-6 py-4 whitespace-nowrap">
                        <Bar className="h-4 w-8" />
                    </td>

                    {/* Form Title */}
                    <td className="px-6 py-4 whitespace-nowrap">
                        <Bar className={`h-4 max-w-full ${titleWidths[idx % titleWidths.length]}`} />
                    </td>

                    {/* Offices / Departments */}
                    <td className="px-6 py-4 whitespace-nowrap">
                        <Bar className={`h-4 max-w-full ${deptWidths[idx % deptWidths.length]}`} />
                    </td>

                    {/* Status Badge */}
                    <td className="px-6 py-4 whitespace-nowrap">
                        <Bar className="h-6 w-16 rounded-full" />
                    </td>

                    {/* Actions */}
                    <td className="px-6 py-4 whitespace-nowrap text-center">
                        <div className="inline-flex items-center justify-center gap-2">
                            <Bar className="w-8 h-8 rounded" />
                            {canManage && (
                                <>
                                    <Bar className="w-8 h-8 rounded" />
                                    <Bar className="w-8 h-8 rounded" />
                                </>
                            )}
                        </div>
                    </td>
                </tr>
            ))}
        </>
    );
}

export default function FormsSkeleton({ canManage = true }) {
    return (
        <div className="p-8 bg-gray-50 min-h-screen" aria-busy="true" aria-label="Loading evaluation forms">
            <div className="max-w-7xl mx-auto space-y-6">
                {/* Toolbar Skeleton */}
                {canManage && (
                    <div className="flex flex-col xl:flex-row justify-between items-start xl:items-center bg-white p-4 rounded-lg shadow-sm border border-gray-200 gap-4">
                        <div className="flex items-center gap-2 w-full xl:w-auto">
                            <Bar className="h-10 w-full sm:w-80 rounded-lg" />
                            <Bar className="h-10 w-10 rounded-lg shrink-0" />
                        </div>

                        <Bar className="h-9 w-full sm:w-36 rounded-md shrink-0" />
                    </div>
                )}

                {/* Forms Data Table Skeleton */}
                <div className="bg-white rounded-lg shadow overflow-hidden border border-gray-200">
                    <div className="overflow-x-auto">
                        <table className="min-w-full divide-y divide-gray-200">
                            <thead className="bg-[#009639]/85">
                                <tr>
                                    <th className="px-6 py-4"><div className="h-3 w-8 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-24 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-36 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-14 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-16 rounded bg-white/30 mx-auto" /></th>
                                </tr>
                            </thead>
                            <tbody className="bg-white divide-y divide-gray-200">
                                <FormsTableRowsSkeleton rows={7} canManage={canManage} />
                            </tbody>
                        </table>
                    </div>

                    {/* Pagination Bar Skeleton */}
                    <div className="px-6 py-4 border-t border-gray-100 flex flex-col sm:flex-row items-center justify-between gap-3">
                        <Bar className="h-4 w-44" />
                        <div className="flex items-center gap-1.5">
                            <Bar className="h-8 w-16 rounded-md" />
                            <Bar className="h-8 w-8 rounded-md" />
                            <Bar className="h-8 w-8 rounded-md" />
                            <Bar className="h-8 w-16 rounded-md" />
                        </div>
                    </div>
                </div>
            </div>
        </div>
    );
}