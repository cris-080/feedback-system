import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export function RequestsTableRowsSkeleton({ tab = 'inbox', rows = 6 }) {
    const nameWidths = ['w-32', 'w-28', 'w-36', 'w-24', 'w-32', 'w-28'];
    const detailWidths = ['w-64', 'w-56', 'w-72', 'w-60', 'w-52', 'w-64'];

    return (
        <>
            {Array.from({ length: rows }).map((_, idx) => {
                if (tab === 'car') {
                    return (
                        <tr key={`car-row-skeleton-${idx}`} className="align-top" aria-hidden="true">
                            {/* Department + Priority/Due Date */}
                            <td className="px-5 py-4">
                                <div className="space-y-2">
                                    <Bar className={`h-4 ${nameWidths[idx % nameWidths.length]}`} />
                                    <div className="flex items-center gap-1.5">
                                        <Bar className="h-4 w-14 rounded-full" />
                                        <Bar className="h-3 w-20" />
                                    </div>
                                </div>
                            </td>

                            {/* Category & Concern */}
                            <td className="px-5 py-4 whitespace-normal min-w-[240px]">
                                <div className="space-y-2">
                                    <Bar className="h-3.5 w-40" />
                                    <Bar className={`h-3 max-w-full ${detailWidths[idx % detailWidths.length]}`} />
                                    <Bar className="h-3 w-4/5" />
                                </div>
                            </td>

                            {/* Status Pill */}
                            <td className="px-5 py-4 text-center">
                                <Bar className="h-6 w-20 rounded-full mx-auto" />
                            </td>

                            {/* Action Button */}
                            <td className="px-5 py-4 text-center">
                                <Bar className="h-7 w-24 rounded-md mx-auto" />
                            </td>
                        </tr>
                    );
                }

                // Default: Inbox Review tab (6 columns)
                return (
                    <tr key={`inbox-row-skeleton-${idx}`} className="align-top" aria-hidden="true">
                        {/* Date */}
                        <td className="px-6 py-5">
                            <Bar className="h-3.5 w-24" />
                        </td>

                        {/* Focal Person */}
                        <td className="px-6 py-5">
                            <div className="space-y-1.5">
                                <Bar className={`h-4 ${nameWidths[idx % nameWidths.length]}`} />
                                <Bar className="h-2.5 w-20" />
                            </div>
                        </td>

                        {/* Request Category */}
                        <td className="px-6 py-5">
                            <Bar className="h-6 w-32 rounded-md" />
                        </td>

                        {/* Details */}
                        <td className="px-6 py-5 whitespace-normal min-w-[250px]">
                            <div className="space-y-2">
                                <Bar className={`h-3.5 max-w-full ${detailWidths[idx % detailWidths.length]}`} />
                                <Bar className="h-3.5 w-3/4" />
                            </div>
                        </td>

                        {/* Status */}
                        <td className="px-6 py-5 text-center">
                            <Bar className="h-6 w-20 rounded-full mx-auto" />
                        </td>

                        {/* Actions */}
                        <td className="px-6 py-5 text-center">
                            <div className="inline-flex justify-center gap-2">
                                <Bar className="w-8 h-8 rounded-lg" />
                                <Bar className="w-8 h-8 rounded-lg" />
                            </div>
                        </td>
                    </tr>
                );
            })}
        </>
    );
}

export default function RequestsSkeleton() {
    return (
        <div className="p-8 bg-gray-50 min-h-screen" aria-busy="true" aria-label="Loading system requests">
            <div className="max-w-7xl mx-auto space-y-6">
                {/* Communication Center Header & Tab Switcher Skeleton */}
                <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center bg-white p-4 rounded-xl shadow-sm border border-gray-200 gap-4">
                    <div className="flex items-center gap-3 w-full sm:w-auto">
                        <Bar className="w-10 h-10 rounded-lg shrink-0" />
                        <div className="space-y-2 flex-1">
                            <Bar className="h-4 w-44" />
                            <Bar className="h-3 w-72 max-w-full" />
                        </div>
                    </div>

                    <div className="bg-gray-100 rounded-lg p-1 flex gap-1 border border-gray-200 w-full sm:w-auto">
                        <Bar className="h-8 w-full sm:w-32 rounded-md" />
                        <Bar className="h-8 w-full sm:w-44 rounded-md" />
                    </div>
                </div>

                {/* Search & Status Filter Toolbar Skeleton */}
                <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center bg-white p-4 rounded-xl shadow-sm border border-gray-200 gap-4">
                    <div className="flex items-center gap-2 w-full sm:w-auto">
                        <Bar className="h-10 w-full sm:w-96 rounded-lg" />
                        <Bar className="h-10 w-10 rounded-lg shrink-0" />
                    </div>
                </div>

                {/* Inbox Approvals Table Card Skeleton */}
                <div className="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
                    <div className="px-6 py-4 border-b border-gray-200 bg-gray-50 flex items-center justify-between">
                        <Bar className="h-5 w-56" />
                        <Bar className="h-6 w-16 rounded-full" />
                    </div>

                    <div className="overflow-x-auto">
                        <table className="min-w-full text-left text-sm whitespace-nowrap">
                            <thead className="bg-[#1E6031]/85">
                                <tr>
                                    <th className="px-6 py-4"><div className="h-3 w-12 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-24 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-28 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-16 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-14 rounded bg-white/30 mx-auto" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-16 rounded bg-white/30 mx-auto" /></th>
                                </tr>
                            </thead>
                            <tbody className="divide-y divide-gray-100 bg-white">
                                <RequestsTableRowsSkeleton tab="inbox" rows={6} />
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