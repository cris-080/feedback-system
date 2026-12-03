import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export function AccountsTableRowsSkeleton({ rows = 6 }) {
    const nameWidths = ['w-32', 'w-28', 'w-36', 'w-24', 'w-32', 'w-28'];
    const usernameWidths = ['w-24', 'w-20', 'w-28', 'w-24', 'w-20', 'w-28'];
    const emailWidths = ['w-36', 'w-32', 'w-40', 'w-28', 'w-36', 'w-32'];
    const deptWidths = ['w-28', 'w-24', 'w-32', 'w-20', 'w-28', 'w-24'];

    return (
        <>
            {Array.from({ length: rows }).map((_, idx) => (
                <tr key={`accounts-row-skeleton-${idx}`} aria-hidden="true">
                    {/* Name */}
                    <td className="px-4 py-4">
                        <Bar className={`h-4 max-w-full ${nameWidths[idx % nameWidths.length]}`} />
                    </td>

                    {/* Username */}
                    <td className="px-4 py-4">
                        <Bar className={`h-4 max-w-full ${usernameWidths[idx % usernameWidths.length]}`} />
                    </td>

                    {/* Email */}
                    <td className="px-4 py-4">
                        <Bar className={`h-4 max-w-full ${emailWidths[idx % emailWidths.length]}`} />
                    </td>

                    {/* Role Pill */}
                    <td className="px-4 py-4">
                        <Bar className="h-6 w-24 max-w-full rounded-full" />
                    </td>

                    {/* Department */}
                    <td className="px-4 py-4">
                        <Bar className={`h-4 max-w-full ${deptWidths[idx % deptWidths.length]}`} />
                    </td>

                    {/* Status Pill */}
                    <td className="px-4 py-4">
                        <Bar className="h-6 w-16 rounded-full" />
                    </td>

                    {/* Actions (4 Buttons) */}
                    <td className="px-4 py-4 whitespace-nowrap">
                        <div className="flex flex-nowrap justify-center items-center gap-1.5">
                            <Bar className="w-8 h-8 rounded shrink-0" />
                            <Bar className="w-8 h-8 rounded shrink-0" />
                            <Bar className="w-8 h-8 rounded shrink-0" />
                            <Bar className="w-8 h-8 rounded shrink-0" />
                        </div>
                    </td>
                </tr>
            ))}
        </>
    );
}

export default function AccountsSkeleton() {
    return (
        <div className="p-8 bg-gray-50 min-h-screen" aria-busy="true" aria-label="Loading system accounts">
            <div className="max-w-7xl mx-auto space-y-6">
                {/* Toolbar Skeleton: Search, Filter, Accounts/Roles Switcher & Add Account CTA */}
                <div className="flex flex-col xl:flex-row justify-between items-start xl:items-center bg-white p-4 rounded-lg shadow-sm border border-gray-200 gap-4">
                    <div className="flex flex-col sm:flex-row items-center gap-3 w-full xl:w-auto flex-wrap md:flex-nowrap">
                        <div className="flex items-center gap-2 w-full sm:w-auto">
                            <Bar className="h-10 w-full sm:w-72 rounded-lg" />
                            <Bar className="h-10 w-10 rounded-lg shrink-0" />
                        </div>

                        {/* Accounts / Roles Tab Switcher */}
                        <div className="bg-gray-100 rounded-lg p-1 flex space-x-1 w-full sm:w-auto border border-gray-200">
                            <Bar className="h-7 w-24 rounded-md" />
                            <Bar className="h-7 w-20 rounded-md" />
                        </div>
                    </div>

                    {/* Add Account Button */}
                    <Bar className="h-9 w-full xl:w-36 rounded-md shrink-0" />
                </div>

                {/* Active Accounts Table Skeleton */}
                <div className="bg-white rounded-lg shadow-sm border border-gray-200 overflow-hidden w-full">
                    <table className="min-w-full text-left text-sm divide-y divide-gray-200 table-fixed">
                        <thead className="bg-[#009639]/85">
                            <tr>
                                <th className="px-6 py-4"><div className="h-3 w-12 rounded bg-white/30" /></th>
                                <th className="px-6 py-4"><div className="h-3 w-20 rounded bg-white/30" /></th>
                                <th className="px-6 py-4"><div className="h-3 w-14 rounded bg-white/30" /></th>
                                <th className="px-6 py-4"><div className="h-3 w-12 rounded bg-white/30" /></th>
                                <th className="px-6 py-4"><div className="h-3 w-24 rounded bg-white/30" /></th>
                                <th className="px-6 py-4"><div className="h-3 w-14 rounded bg-white/30" /></th>
                                <th className="px-6 py-4"><div className="h-3 w-16 rounded bg-white/30 mx-auto" /></th>
                            </tr>
                        </thead>
                        <tbody className="divide-y divide-gray-200 bg-white">
                            <AccountsTableRowsSkeleton rows={7} />
                        </tbody>
                    </table>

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