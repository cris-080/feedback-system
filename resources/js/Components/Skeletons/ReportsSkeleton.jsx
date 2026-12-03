import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export function ReportsTableRowsSkeleton({ rows = 6 }) {
    const titleWidths = ['w-64', 'w-52', 'w-72', 'w-56', 'w-60', 'w-48'];
    const deptWidths = ['w-44', 'w-36', 'w-48', 'w-40', 'w-32', 'w-44'];

    return (
        <>
            {Array.from({ length: rows }).map((_, idx) => (
                <tr key={`reports-row-skeleton-${idx}`} aria-hidden="true">
                    {/* Report Name & Meta */}
                    <td className="px-5 py-4">
                        <div className="space-y-2">
                            <Bar className={`h-4 max-w-full ${titleWidths[idx % titleWidths.length]}`} />
                            <div className="flex items-center gap-2">
                                <Bar className="h-3 w-8" />
                                <Bar className="h-3 w-16" />
                                <Bar className="h-3 w-20" />
                            </div>
                        </div>
                    </td>

                    {/* Department & Period */}
                    <td className="px-5 py-4">
                        <div className="space-y-2">
                            <Bar className={`h-3.5 max-w-full ${deptWidths[idx % deptWidths.length]}`} />
                            <Bar className="h-3 w-36" />
                        </div>
                    </td>

                    {/* Template Badge */}
                    <td className="px-4 py-4 text-center whitespace-nowrap">
                        <Bar className="h-6 w-16 rounded-full mx-auto" />
                    </td>

                    {/* Pipeline Status */}
                    <td className="px-4 py-4 text-center whitespace-nowrap">
                        <Bar className="h-6 w-20 rounded-full mx-auto" />
                    </td>

                    {/* Actions */}
                    <td className="px-5 py-4 text-right whitespace-nowrap">
                        <div className="inline-flex items-center justify-end gap-1.5">
                            <Bar className="w-8 h-8 rounded-lg" />
                            <Bar className="w-8 h-8 rounded-lg" />
                            <Bar className="w-8 h-8 rounded-lg" />
                        </div>
                    </td>
                </tr>
            ))}
        </>
    );
}

export default function ReportsSkeleton() {
    const pillWidths = ['w-28', 'w-32', 'w-32', 'w-24', 'w-24', 'w-20', 'w-24'];

    return (
        <div className="max-w-[1600px] mx-auto space-y-4" aria-busy="true" aria-label="Loading reports">
            {/* Toolbar: Search, Filter, Compile CTA & Quick View Pills */}
            <div className="bg-white rounded-xl shadow-sm border border-gray-200 p-4 space-y-4">
                <div className="flex flex-col xl:flex-row justify-between items-start xl:items-center gap-3">
                    <div className="flex items-center gap-2 w-full xl:w-auto">
                        <Bar className="h-10 w-full sm:w-80 rounded-lg" />
                        <Bar className="h-10 w-10 rounded-lg shrink-0" />
                    </div>
                    <Bar className="h-10 w-full xl:w-48 rounded-lg shrink-0" />
                </div>

                {/* Quick View Preset Pills */}
                <div className="flex items-center gap-2 overflow-hidden pt-3 border-t border-gray-100 pb-1">
                    <Bar className="h-3 w-16 shrink-0 mr-1" />
                    {pillWidths.map((width, idx) => (
                        <Bar key={`report-pill-skeleton-${idx}`} className={`h-7 ${width} rounded-full shrink-0`} />
                    ))}
                </div>
            </div>

            {/* Reports Repository Table */}
            <div className="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
                <div className="overflow-x-auto">
                    <table className="min-w-full text-left text-sm divide-y divide-gray-200">
                        <thead className="bg-[#009639]/85">
                            <tr>
                                <th className="px-5 py-3.5"><div className="h-3 w-24 rounded bg-white/30" /></th>
                                <th className="px-5 py-3.5"><div className="h-3 w-36 rounded bg-white/30" /></th>
                                <th className="px-4 py-3.5"><div className="h-3 w-16 rounded bg-white/30 mx-auto" /></th>
                                <th className="px-4 py-3.5"><div className="h-3 w-14 rounded bg-white/30 mx-auto" /></th>
                                <th className="px-5 py-3.5"><div className="h-3 w-16 rounded bg-white/30 ml-auto" /></th>
                            </tr>
                        </thead>
                        <tbody className="divide-y divide-gray-100 bg-white">
                            <ReportsTableRowsSkeleton rows={7} />
                        </tbody>
                    </table>
                </div>

                {/* Pagination Bar Skeleton */}
                <div className="px-5 py-3.5 border-t border-gray-100 flex flex-col sm:flex-row items-center justify-between gap-3">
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
    );
}