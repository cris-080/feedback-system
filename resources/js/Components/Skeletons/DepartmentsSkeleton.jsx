import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export function DepartmentsTableRowsSkeleton({ rows = 6, showActions = true }) {
    const nameWidths = ['w-48', 'w-40', 'w-56', 'w-44', 'w-52', 'w-36'];
    const descWidths = ['w-64', 'w-52', 'w-60', 'w-48', 'w-56', 'w-44'];
    const emailWidths = ['w-40', 'w-36', 'w-24', 'w-44', 'w-32', 'w-40'];

    return (
        <>
            {Array.from({ length: rows }).map((_, idx) => (
                <tr key={`dept-row-skeleton-${idx}`} className="border-l-4 border-l-transparent" aria-hidden="true">
                    {/* Department Name, Classification & Description */}
                    <td className="px-5 py-4 w-2/6">
                        <div className="flex items-start gap-3">
                            <Bar className="h-3.5 w-3.5 mt-1 shrink-0" />
                            <div className="space-y-2 flex-1 min-w-0">
                                <div className="flex items-center gap-2">
                                    <Bar className={`h-4 max-w-full ${nameWidths[idx % nameWidths.length]}`} />
                                    <Bar className="h-4 w-10 rounded shrink-0" />
                                </div>
                                <Bar className={`h-3 max-w-full ${descWidths[idx % descWidths.length]}`} />
                            </div>
                        </div>
                    </td>

                    {/* Focal Person */}
                    <td className="px-5 py-4">
                        <Bar className={`h-7 max-w-full rounded-md ${emailWidths[idx % emailWidths.length]}`} />
                    </td>

                    {/* Metric: Services */}
                    <td className="px-5 py-4 text-center">
                        <Bar className="h-8 w-20 rounded-lg mx-auto" />
                    </td>

                    {/* Metric: Positions */}
                    <td className="px-5 py-4 text-center">
                        <Bar className="h-8 w-20 rounded-lg mx-auto" />
                    </td>

                    {/* Metric: Providers */}
                    <td className="px-5 py-4 text-center">
                        <Bar className="h-8 w-20 rounded-lg mx-auto" />
                    </td>

                    {/* Actions */}
                    {showActions && (
                        <td className="px-5 py-4 text-center whitespace-nowrap">
                            <div className="inline-flex items-center justify-center gap-2">
                                <Bar className="w-8 h-8 rounded" />
                                <Bar className="w-8 h-8 rounded" />
                            </div>
                        </td>
                    )}
                </tr>
            ))}
        </>
    );
}

export default function DepartmentsSkeleton({ canManage = true }) {
    return (
        <div className="p-8 bg-gray-50 min-h-screen" aria-busy="true" aria-label="Loading departments">
            <div className="max-w-7xl mx-auto space-y-6">
                {/* Toolbar Skeleton */}
                <div className="flex flex-col xl:flex-row justify-between items-start xl:items-center bg-white p-4 rounded-lg shadow-sm border border-gray-200 gap-4">
                    <div className="flex items-center gap-2 w-full xl:w-auto">
                        <Bar className="h-10 w-full sm:w-80 rounded-lg" />
                        <Bar className="h-10 w-10 rounded-lg shrink-0" />
                    </div>

                    {canManage && (
                        <div className="flex flex-col sm:flex-row gap-2 w-full xl:w-auto">
                            <Bar className="h-10 w-full sm:w-44 rounded-md" />
                            <Bar className="h-10 w-full sm:w-28 rounded-md" />
                        </div>
                    )}
                </div>

                {/* Department Directory Table Skeleton */}
                <div className="bg-white rounded-lg shadow-sm border border-gray-200 overflow-hidden">
                    <div className="overflow-x-auto">
                        <table className="min-w-full divide-y divide-gray-200 text-sm">
                            <thead className="bg-[#009639]/85">
                                <tr>
                                    <th className="px-5 py-4"><div className="h-3 w-24 rounded bg-white/30" /></th>
                                    <th className="px-5 py-4"><div className="h-3 w-24 rounded bg-white/30" /></th>
                                    <th className="px-5 py-4"><div className="h-3 w-16 rounded bg-white/30 mx-auto" /></th>
                                    <th className="px-5 py-4"><div className="h-3 w-16 rounded bg-white/30 mx-auto" /></th>
                                    <th className="px-5 py-4"><div className="h-3 w-20 rounded bg-white/30 mx-auto" /></th>
                                    {canManage && (
                                        <th className="px-5 py-4"><div className="h-3 w-16 rounded bg-white/30 mx-auto" /></th>
                                    )}
                                </tr>
                            </thead>
                            <tbody className="bg-white divide-y divide-gray-200">
                                <DepartmentsTableRowsSkeleton rows={7} showActions={canManage} />
                            </tbody>
                        </table>
                    </div>

                    {/* Pagination Bar Skeleton */}
                    <div className="px-5 py-4 border-t border-gray-100 flex flex-col sm:flex-row items-center justify-between gap-3">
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