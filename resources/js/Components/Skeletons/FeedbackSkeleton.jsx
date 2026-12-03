import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export function FeedbackTableRowsSkeleton({ rows = 6, showArchiveAction = true }) {
    const officeWidths = ['w-48', 'w-40', 'w-52', 'w-36', 'w-44', 'w-56'];

    return (
        <>
            {Array.from({ length: rows }).map((_, idx) => (
                <tr key={`feedback-row-skeleton-${idx}`} aria-hidden="true">
                    {/* Control Number */}
                    <td className="px-6 py-4 whitespace-nowrap">
                        <Bar className="h-4 w-36" />
                    </td>

                    {/* Department / Office Pill */}
                    <td className="px-6 py-4">
                        <Bar className={`h-6 max-w-full rounded-md ${officeWidths[idx % officeWidths.length]}`} />
                    </td>

                    {/* Date & Time Submitted */}
                    <td className="px-6 py-4 whitespace-nowrap">
                        <Bar className="h-4 w-36" />
                    </td>

                    {/* Harassment Status */}
                    <td className="px-6 py-4 whitespace-nowrap text-center">
                        <Bar className="h-6 w-16 rounded-md mx-auto" />
                    </td>

                    {/* Sentiment Analysis Badge + Confidence */}
                    <td className="px-6 py-4 whitespace-nowrap text-center">
                        <div className="flex flex-col items-center justify-center space-y-1.5">
                            <Bar className="h-6 w-20 rounded-md" />
                            <Bar className="h-2.5 w-24" />
                        </div>
                    </td>

                    {/* Actions */}
                    <td className="px-6 py-4 text-center whitespace-nowrap">
                        <div className="inline-flex items-center justify-center gap-1.5">
                            <Bar className="w-8 h-8 rounded-lg" />
                            {showArchiveAction && <Bar className="w-8 h-8 rounded-lg" />}
                        </div>
                    </td>
                </tr>
            ))}
        </>
    );
}

export default function FeedbackSkeleton({ isSuperGroup = true }) {
    const pillWidths = ['w-24', 'w-36', 'w-32', 'w-32', 'w-28', 'w-32'];

    return (
        <div className="p-8 bg-gray-50 min-h-screen" aria-busy="true" aria-label="Loading feedback datastore">
            <div className="max-w-7xl mx-auto space-y-6 pb-10">
                {/* Toolbar Skeleton: Search, Filter, Print & Quick View Pills */}
                <div className="bg-white p-4 rounded-xl shadow-sm border border-gray-200 space-y-4">
                    <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-4">
                        <div className="flex items-center gap-2 w-full sm:w-auto">
                            <Bar className="h-10 w-full sm:w-80 rounded-lg" />
                            <Bar className="h-10 w-10 rounded-lg shrink-0" />
                        </div>
                        <div className="flex items-center gap-2 shrink-0">
                            <Bar className="h-9 w-24 rounded-lg" />
                        </div>
                    </div>

                    {/* Quick View Preset Pills */}
                    <div className="flex items-center gap-2 overflow-hidden pt-3 border-t border-gray-100 pb-1">
                        <Bar className="h-3 w-16 shrink-0 mr-1" />
                        {pillWidths.map((width, idx) => (
                            <Bar key={`feedback-pill-skeleton-${idx}`} className={`h-7 ${width} rounded-full shrink-0`} />
                        ))}
                    </div>
                </div>

                {/* Data Table Skeleton */}
                <div className="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
                    <div className="overflow-x-auto">
                        <table className="w-full text-left text-sm">
                            <thead className="bg-[#009639]/85 border-b border-gray-200">
                                <tr>
                                    <th className="px-6 py-4"><div className="h-3 w-28 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-36 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-36 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-20 rounded bg-white/30 mx-auto" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-32 rounded bg-white/30 mx-auto" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-14 rounded bg-white/30 mx-auto" /></th>
                                </tr>
                            </thead>
                            <tbody className="divide-y divide-gray-100 bg-white">
                                <FeedbackTableRowsSkeleton rows={7} showArchiveAction={isSuperGroup} />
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