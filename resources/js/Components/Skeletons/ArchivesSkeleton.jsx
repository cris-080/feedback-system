import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export function ArchivesTableRowsSkeleton({ tab = 'forms', rows = 6 }) {
    const primaryWidths = ['w-48', 'w-40', 'w-56', 'w-44', 'w-52', 'w-36'];
    const secondaryWidths = ['w-40', 'w-32', 'w-44', 'w-36', 'w-28', 'w-40'];

    return (
        <>
            {Array.from({ length: rows }).map((_, idx) => {
                if (tab === 'departments') {
                    return (
                        <tr key={`archives-dept-skeleton-${idx}`} aria-hidden="true">
                            <td className="px-6 py-4"><Bar className="h-4 w-8" /></td>
                            <td className="px-6 py-4"><Bar className={`h-4 max-w-full ${primaryWidths[idx % primaryWidths.length]}`} /></td>
                            <td className="px-6 py-4"><Bar className="h-4 w-36" /></td>
                            <td className="px-6 py-4 text-center">
                                <div className="inline-flex items-center justify-center gap-2">
                                    <Bar className="w-8 h-8 rounded" />
                                    <Bar className="w-8 h-8 rounded" />
                                </div>
                            </td>
                        </tr>
                    );
                }

                if (tab === 'accounts') {
                    return (
                        <tr key={`archives-acc-skeleton-${idx}`} aria-hidden="true">
                            <td className="px-6 py-4"><Bar className={`h-4 max-w-full ${secondaryWidths[idx % secondaryWidths.length]}`} /></td>
                            <td className="px-6 py-4"><Bar className={`h-4 max-w-full ${primaryWidths[idx % primaryWidths.length]}`} /></td>
                            <td className="px-6 py-4"><Bar className="h-4 w-28" /></td>
                            <td className="px-6 py-4"><Bar className="h-4 w-36" /></td>
                            <td className="px-6 py-4 text-center">
                                <div className="inline-flex items-center justify-center gap-2">
                                    <Bar className="w-8 h-8 rounded" />
                                    <Bar className="w-8 h-8 rounded" />
                                </div>
                            </td>
                        </tr>
                    );
                }

                if (tab === 'feedbacks') {
                    return (
                        <tr key={`archives-fb-skeleton-${idx}`} aria-hidden="true">
                            <td className="px-6 py-4"><Bar className="h-4 w-36" /></td>
                            <td className="px-6 py-4"><Bar className={`h-4 max-w-full ${secondaryWidths[idx % secondaryWidths.length]}`} /></td>
                            <td className="px-6 py-4"><Bar className="h-4 w-36" /></td>
                            <td className="px-6 py-4 text-center">
                                <div className="inline-flex items-center justify-center gap-2">
                                    <Bar className="w-8 h-8 rounded" />
                                    <Bar className="w-8 h-8 rounded" />
                                </div>
                            </td>
                        </tr>
                    );
                }

                if (tab === 'reports') {
                    return (
                        <tr key={`archives-rep-skeleton-${idx}`} aria-hidden="true">
                            <td className="px-6 py-4"><Bar className={`h-4 max-w-full ${primaryWidths[idx % primaryWidths.length]}`} /></td>
                            <td className="px-6 py-4"><Bar className={`h-4 max-w-full ${secondaryWidths[idx % secondaryWidths.length]}`} /></td>
                            <td className="px-6 py-4"><Bar className="h-4 w-16" /></td>
                            <td className="px-6 py-4"><Bar className="h-4 w-36" /></td>
                            <td className="px-6 py-4 text-center">
                                <div className="inline-flex items-center justify-center gap-2">
                                    <Bar className="w-8 h-8 rounded" />
                                    <Bar className="w-8 h-8 rounded" />
                                </div>
                            </td>
                        </tr>
                    );
                }

                // Default: forms tab (5 columns)
                return (
                    <tr key={`archives-form-skeleton-${idx}`} aria-hidden="true">
                        <td className="px-6 py-4"><Bar className="h-4 w-8" /></td>
                        <td className="px-6 py-4"><Bar className={`h-4 max-w-full ${primaryWidths[idx % primaryWidths.length]}`} /></td>
                        <td className="px-6 py-4"><Bar className={`h-4 max-w-full ${secondaryWidths[idx % secondaryWidths.length]}`} /></td>
                        <td className="px-6 py-4"><Bar className="h-4 w-36" /></td>
                        <td className="px-6 py-4 text-center">
                            <div className="inline-flex items-center justify-center gap-2">
                                <Bar className="w-8 h-8 rounded" />
                                <Bar className="w-8 h-8 rounded" />
                            </div>
                        </td>
                    </tr>
                );
            })}
        </>
    );
}

export default function ArchivesSkeleton() {
    return (
        <div className="p-8 bg-gray-50 min-h-screen" aria-busy="true" aria-label="Loading system archives">
            <div className="max-w-7xl mx-auto space-y-6">
                {/* 5-Tab Bar Skeleton */}
                <div className="flex flex-wrap lg:flex-nowrap gap-1 bg-gray-200 p-1 rounded-lg w-full max-w-4xl">
                    {[0, 1, 2, 3, 4].map((tabIdx) => (
                        <div
                            key={`archive-tab-skeleton-${tabIdx}`}
                            className={`flex-1 py-2.5 px-3 rounded-md flex items-center justify-center ${
                                tabIdx === 0 ? 'bg-white shadow-sm' : ''
                            }`}
                        >
                            <Bar className="h-4 w-28" />
                        </div>
                    ))}
                </div>

                {/* Toolbar Skeleton */}
                <div className="flex flex-col xl:flex-row justify-between items-start xl:items-center bg-white p-4 rounded-lg shadow-sm border border-gray-200 gap-4">
                    <div className="flex items-center gap-2 w-full sm:w-auto">
                        <Bar className="h-10 w-full sm:w-80 rounded-lg" />
                        <Bar className="h-10 w-10 rounded-lg shrink-0" />
                    </div>
                </div>

                {/* Archives Table Skeleton */}
                <div className="bg-white rounded-lg shadow-sm border border-gray-200 overflow-hidden">
                    <div className="overflow-x-auto">
                        <table className="min-w-full divide-y divide-gray-200 text-sm">
                            <thead className="bg-[#009639]/85">
                                <tr>
                                    <th className="px-6 py-4"><div className="h-3 w-8 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-24 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-24 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-28 rounded bg-white/30" /></th>
                                    <th className="px-6 py-4"><div className="h-3 w-16 rounded bg-white/30 mx-auto" /></th>
                                </tr>
                            </thead>
                            <tbody className="bg-white divide-y divide-gray-200">
                                <ArchivesTableRowsSkeleton tab="forms" rows={7} />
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