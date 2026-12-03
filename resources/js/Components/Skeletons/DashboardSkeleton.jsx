import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export default function DashboardSkeleton({ isSuperAdmin = false, isSuperGroup = true }) {
    const kpiCount = isSuperAdmin ? 6 : 2;
    const trendBarHeights = [35, 58, 42, 74, 52, 86, 63, 79, 48, 68, 90, 56];
    const officeWidths = ['88%', '76%', '68%', '60%', '52%', '44%'];
    const sqdWidths = ['94%', '88%', '82%', '90%', '78%', '85%', '91%', '84%'];
    const regionWidths = ['84%', '66%', '52%', '40%', '30%'];
    const rankWidths = ['82%', '74%', '65%', '58%', '49%', '41%'];

    return (
        <div className="max-w-7xl mx-auto space-y-6 pb-10" aria-busy="true" aria-label="Loading dashboard">
            {/* Global Control Panel Skeleton */}
            <div className="bg-white p-4 rounded-lg shadow-sm border border-gray-200 flex flex-col sm:flex-row justify-between items-center gap-4">
                <div className="flex items-center justify-between w-full sm:w-auto sm:space-x-4">
                    <Bar className="h-6 w-44 hidden sm:block" />
                    <Bar className="h-9 w-full sm:w-28 rounded-lg" />
                </div>
                <div className="flex items-center gap-2.5 w-full sm:w-auto">
                    <Bar className="h-9 w-9 rounded-lg shrink-0" />
                    {isSuperAdmin && (
                        <>
                            <Bar className="h-9 flex-1 sm:flex-none sm:w-28 rounded-lg" />
                            <Bar className="h-9 flex-1 sm:flex-none sm:w-28 rounded-lg" />
                        </>
                    )}
                </div>
            </div>

            {/* Primary KPI Metrics Grid Skeleton */}
            <div className={`grid grid-cols-1 md:grid-cols-2 ${isSuperGroup ? 'lg:grid-cols-3 xl:grid-cols-6' : 'lg:grid-cols-2'} gap-4`}>
                {Array.from({ length: kpiCount }).map((_, idx) => (
                    <div
                        key={`kpi-skeleton-${idx}`}
                        className="bg-white p-4 rounded-lg shadow-sm border border-gray-200 flex flex-col justify-between h-[106px]"
                    >
                        <div className="flex justify-between items-start gap-2">
                            <div className="space-y-2 flex-1">
                                <Bar className="h-3 w-24" />
                                <Bar className="h-7 w-16" />
                            </div>
                            <Bar className="h-9 w-9 rounded-lg shrink-0" />
                        </div>
                        <Bar className="h-3 w-28 mt-2" />
                    </div>
                ))}
            </div>

            {/* Row 1: Sentiment Trend + Issues & Alerts */}
            <div className="grid grid-cols-1 lg:grid-cols-3 gap-6 mt-6">
                {/* Departmental Sentiment Trend Skeleton */}
                <div className="bg-white rounded-xl shadow-sm border border-gray-200/80 p-4 sm:p-5 lg:col-span-2">
                    <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-3 mb-4 pb-3 border-b border-gray-100">
                        <div className="space-y-1.5">
                            <Bar className="h-5 w-52" />
                            <Bar className="h-3 w-64" />
                        </div>
                        <div className="flex items-center gap-2">
                            <Bar className="h-8 w-52 rounded-lg" />
                            <Bar className="h-8 w-28 rounded-lg" />
                        </div>
                    </div>

                    <div className="w-full h-60 sm:h-64 flex flex-col justify-between pt-3">
                        <div className="flex-1 flex items-end justify-between gap-2 sm:gap-3 px-2 pb-3 border-b border-gray-100">
                            {trendBarHeights.map((height, idx) => (
                                <div
                                    key={`trend-bar-${idx}`}
                                    className="skeleton-shimmer flex-1 rounded-t-md"
                                    style={{ height: `${height}%` }}
                                />
                            ))}
                        </div>
                        <div className="flex justify-center gap-6 pt-3">
                            <Bar className="h-3 w-16" />
                            <Bar className="h-3 w-16" />
                            <Bar className="h-3 w-16" />
                        </div>
                    </div>
                </div>

                {/* Issues & Alerts Skeleton */}
                <div className="bg-white rounded-xl shadow-sm border border-gray-200/80 p-6 flex flex-col justify-between lg:col-span-1">
                    <div>
                        <div className="flex items-center justify-between mb-4">
                            <Bar className="h-5 w-32" />
                            <Bar className="h-5 w-20 rounded-full" />
                        </div>
                        <Bar className="h-9 w-full rounded-lg mb-4" />
                        <Bar className="h-3 w-5/6 mb-5" />
                        <div className="flex flex-wrap gap-2">
                            <Bar className="h-7 w-24 rounded-lg" />
                            <Bar className="h-7 w-28 rounded-lg" />
                            <Bar className="h-7 w-20 rounded-lg" />
                            <Bar className="h-7 w-32 rounded-lg" />
                            <Bar className="h-7 w-24 rounded-lg" />
                            <Bar className="h-7 w-20 rounded-lg" />
                        </div>
                    </div>
                    <div className="mt-6 pt-3 border-t border-gray-100 flex items-center justify-between">
                        <Bar className="h-3 w-40" />
                        <Bar className="h-4 w-4 rounded-full" />
                    </div>
                </div>

                {/* Office Performance Benchmark Skeleton (SuperAdmin & FC) */}
                {isSuperGroup && (
                    <div className="bg-white rounded-xl shadow-sm border border-gray-200/80 p-6 lg:col-span-3">
                        <div className="flex items-center gap-2 mb-6 pb-4 border-b border-gray-100">
                            <Bar className="h-5 w-5 rounded" />
                            <Bar className="h-5 w-56" />
                        </div>
                        <div className="space-y-4 py-2">
                            {officeWidths.map((width, idx) => (
                                <div key={`office-bar-${idx}`} className="flex items-center gap-4">
                                    <Bar className="h-4 w-32 shrink-0" />
                                    <div className="flex-1 bg-gray-100 rounded-md h-6 overflow-hidden">
                                        <div className="skeleton-shimmer h-full rounded-r-md" style={{ width }} />
                                    </div>
                                </div>
                            ))}
                        </div>
                    </div>
                )}

                {/* Service Quality Dimensions (SQD) Skeleton */}
                <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6 lg:col-span-2 flex flex-col">
                    <Bar className="h-5 w-60 mb-2" />
                    <Bar className="h-3.5 w-80 max-w-full mb-6" />
                    <div className="space-y-3.5 flex-1 min-h-[300px] flex flex-col justify-center">
                        {sqdWidths.map((width, idx) => (
                            <div key={`sqd-row-${idx}`} className="flex items-center gap-4">
                                <Bar className="h-3.5 w-24 shrink-0" />
                                <div className="flex-1 bg-gray-100 rounded-md h-5 overflow-hidden">
                                    <div className="skeleton-shimmer h-full rounded-r-md" style={{ width }} />
                                </div>
                            </div>
                        ))}
                    </div>
                    <div className="flex flex-wrap justify-center gap-4 pt-5">
                        <Bar className="h-3 w-24" />
                        <Bar className="h-3 w-20" />
                        <Bar className="h-3 w-20" />
                        <Bar className="h-3 w-20" />
                        <Bar className="h-3 w-28" />
                    </div>
                </div>

                {/* General Transaction Profile (4 Donut Breakdowns) Skeleton */}
                <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6 flex flex-col justify-between">
                    <div>
                        <Bar className="h-5 w-48 mb-2" />
                        <Bar className="h-3.5 w-44 mb-6" />

                        {[0, 1, 2, 3].map((donutIdx) => (
                            <div key={`donut-skeleton-${donutIdx}`} className={donutIdx < 3 ? 'mb-6' : ''}>
                                <Bar className="h-3 w-36 mb-3" />
                                <div className="flex items-center space-x-4">
                                    <div className="w-20 h-20 rounded-full border-[11px] border-gray-200 skeleton-shimmer bg-transparent shrink-0" />
                                    <div className="flex-1 space-y-2">
                                        <div className="flex justify-between">
                                            <Bar className="h-3 w-20" />
                                            <Bar className="h-3 w-12" />
                                        </div>
                                        <div className="flex justify-between">
                                            <Bar className="h-3 w-16" />
                                            <Bar className="h-3 w-12" />
                                        </div>
                                        <div className="flex justify-between">
                                            <Bar className="h-3 w-24" />
                                            <Bar className="h-3 w-10" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        ))}
                    </div>
                </div>

                {/* Region of Residence Demographics Skeleton */}
                <div className="bg-white rounded-xl shadow-sm border border-gray-200/80 p-6 lg:col-span-3">
                    <div className="flex flex-col sm:flex-row justify-between items-start sm:items-center gap-3 mb-6 pb-4 border-b border-gray-100">
                        <div className="space-y-1.5">
                            <Bar className="h-5 w-56" />
                            <Bar className="h-3 w-72 max-w-full" />
                        </div>
                        <Bar className="h-6 w-28 rounded-full" />
                    </div>
                    <div className="space-y-4">
                        {regionWidths.map((width, idx) => (
                            <div key={`region-bar-${idx}`} className="flex items-center gap-4">
                                <Bar className="h-4 w-28 shrink-0" />
                                <div className="flex-1 bg-gray-100 rounded-md h-5 overflow-hidden">
                                    <div className="skeleton-shimmer h-full rounded-r-md" style={{ width }} />
                                </div>
                            </div>
                        ))}
                    </div>
                </div>
            </div>

            {/* Services & Service Providers Benchmark Skeleton */}
            <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-6">
                {[0, 1].map((cardIdx) => (
                    <div key={`perf-card-${cardIdx}`} className="bg-white rounded-xl shadow-sm border border-gray-200/80 p-6">
                        <div className="mb-6 pb-4 border-b border-gray-100 space-y-1.5">
                            <Bar className="h-5 w-48" />
                            <Bar className="h-3 w-64 max-w-full" />
                        </div>
                        <div className="space-y-3.5">
                            {rankWidths.map((width, idx) => (
                                <div key={`rank-${cardIdx}-${idx}`} className="flex items-center gap-4">
                                    <Bar className="h-3.5 w-28 shrink-0" />
                                    <div className="flex-1 bg-gray-100 rounded-md h-5 overflow-hidden">
                                        <div className="skeleton-shimmer h-full rounded-r-md" style={{ width }} />
                                    </div>
                                </div>
                            ))}
                        </div>
                    </div>
                ))}
            </div>

            {/* Citizen's Charter Compliance Skeleton */}
            <div className="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                <div className="flex justify-between items-center mb-2">
                    <Bar className="h-5 w-72 max-w-full" />
                    <Bar className="h-6 w-24 rounded-full" />
                </div>
                <Bar className="h-3.5 w-60 mb-6" />
                <div className="space-y-5">
                    {['78%', '64%', '85%'].map((width, idx) => (
                        <div key={`cc-bar-${idx}`} className="space-y-2">
                            <div className="flex justify-between">
                                <Bar className="h-3 w-56" />
                                <Bar className="h-3 w-10" />
                            </div>
                            <div className="w-full bg-gray-100 rounded-full h-3 overflow-hidden">
                                <div className="skeleton-shimmer h-full rounded-full" style={{ width }} />
                            </div>
                        </div>
                    ))}
                </div>
            </div>
        </div>
    );
}