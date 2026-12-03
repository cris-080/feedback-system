import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export function AuditLogsTableRowsSkeleton({ rows = 7 }) {
    const actorWidths = ['w-28', 'w-24', 'w-32', 'w-24', 'w-28', 'w-20', 'w-32'];
    const detailWidths = ['w-11/12', 'w-4/5', 'w-full', 'w-3/4', 'w-5/6', 'w-2/3', 'w-11/12'];

    return (
        <>
            {Array.from({ length: rows }).map((_, idx) => (
                <tr key={`audit-log-row-skeleton-${idx}`} aria-hidden="true">
                    {/* Timestamp / IP */}
                    <td className="px-5 py-3.5">
                        <div className="space-y-1.5">
                            <Bar className="h-3.5 w-24" />
                            <div className="flex items-center gap-1.5">
                                <Bar className="h-2.5 w-14" />
                                <Bar className="h-3 w-16 rounded" />
                            </div>
                        </div>
                    </td>

                    {/* User Actor */}
                    <td className="px-5 py-3.5">
                        <div className="flex items-center gap-2.5 min-w-0">
                            <Bar className="w-8 h-8 rounded-lg shrink-0" />
                            <div className="space-y-1.5 flex-1 min-w-0">
                                <Bar className={`h-3.5 max-w-full ${actorWidths[idx % actorWidths.length]}`} />
                                <Bar className="h-2.5 w-20" />
                            </div>
                        </div>
                    </td>

                    {/* Module Badge */}
                    <td className="px-5 py-3.5">
                        <Bar className="h-6 w-24 rounded-lg" />
                    </td>

                    {/* Action Badge */}
                    <td className="px-5 py-3.5">
                        <Bar className="h-6 w-28 rounded-lg" />
                    </td>

                    {/* Activity Details */}
                    <td className="px-5 py-3.5">
                        <Bar className={`h-3.5 ${detailWidths[idx % detailWidths.length]}`} />
                    </td>

                    {/* Inspect Button */}
                    <td className="px-5 py-3.5 text-right">
                        <Bar className="h-7 w-9 rounded-lg ml-auto" />
                    </td>
                </tr>
            ))}
        </>
    );
}

export default function AuditLogsSkeleton() {
    return (
        <div className="p-4 sm:p-8 bg-gray-50 min-h-screen" aria-busy="true" aria-label="Loading system audit logs">
            <div className="max-w-7xl mx-auto space-y-6">
                {/* Filter & Preset Toolbar Skeleton */}
                <div className="bg-white rounded-2xl p-5 shadow-xs border border-gray-200/90 space-y-4">
                    <div className="grid grid-cols-1 md:grid-cols-12 gap-3">
                        <div className="md:col-span-5">
                            <Bar className="h-9 w-full rounded-xl" />
                        </div>
                        <div className="md:col-span-2">
                            <Bar className="h-9 w-full rounded-xl" />
                        </div>
                        <div className="md:col-span-2">
                            <Bar className="h-9 w-full rounded-xl" />
                        </div>
                        <div className="md:col-span-3 flex items-center gap-1.5">
                            <Bar className="h-9 w-1/2 rounded-xl" />
                            <Bar className="h-9 w-1/2 rounded-xl" />
                        </div>
                    </div>

                    <div className="flex flex-wrap items-center justify-between gap-2 pt-2 border-t border-gray-100">
                        <div className="flex flex-wrap items-center gap-1.5 w-full">
                            <Bar className="h-3 w-14 mr-1" />
                            <Bar className="h-7 w-16 rounded-lg" />
                            <Bar className="h-7 w-24 rounded-lg" />
                            <Bar className="h-7 w-24 rounded-lg" />

                            <div className="flex items-center gap-2 ml-auto">
                                <Bar className="h-8 w-40 rounded-xl" />
                                <Bar className="h-8 w-32 rounded-xl" />
                            </div>
                        </div>
                    </div>
                </div>

                {/* Audit Logs Table Skeleton */}
                <div className="bg-white rounded-2xl shadow-xs border border-gray-200/90 overflow-hidden">
                    <div className="w-full">
                        <table className="w-full table-fixed divide-y divide-gray-200 text-xs sm:text-sm">
                            <thead className="bg-[#009639]/85 select-none">
                                <tr>
                                    <th className="w-40 px-5 py-3.5"><div className="h-3 w-24 rounded bg-white/30" /></th>
                                    <th className="w-48 px-5 py-3.5"><div className="h-3 w-20 rounded bg-white/30" /></th>
                                    <th className="w-40 px-5 py-3.5"><div className="h-3 w-16 rounded bg-white/30" /></th>
                                    <th className="w-44 px-5 py-3.5"><div className="h-3 w-16 rounded bg-white/30" /></th>
                                    <th className="px-5 py-3.5"><div className="h-3 w-28 rounded bg-white/30" /></th>
                                    <th className="w-20 px-5 py-3.5"><div className="h-3 w-12 rounded bg-white/30 ml-auto" /></th>
                                </tr>
                            </thead>
                            <tbody className="bg-white divide-y divide-gray-100">
                                <AuditLogsTableRowsSkeleton rows={8} />
                            </tbody>
                        </table>
                    </div>

                    {/* Pagination Bar Skeleton */}
                    <div className="px-5 py-3 border-t border-gray-100 bg-gray-50/50 flex flex-col sm:flex-row items-center justify-between gap-3">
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