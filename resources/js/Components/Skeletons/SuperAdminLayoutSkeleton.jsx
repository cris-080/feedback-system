import React from 'react';
import PageSkeleton from './PageSkeleton';

const DarkBar = ({ className = '' }) => (
    <div className={`skeleton-shimmer-dark rounded-md ${className}`} />
);

const NavItemSkeleton = ({ width = 'w-28', active = false }) => (
    <div
        className={`flex items-center px-4 py-2.5 mx-4 rounded-lg ${
            active ? 'bg-white/15' : ''
        }`}
    >
        <DarkBar className="h-4 w-5 mr-3.5 shrink-0" />
        <DarkBar className={`h-3.5 ${width}`} />
    </div>
);

export default function SuperAdminLayoutSkeleton({
    pageKey = 'dashboard',
    isSuperAdmin = false,
    isFeedbackCommittee = false,
    isSuperGroup = true,
}) {
    return (
        <div
            className="min-h-screen bg-gray-50 flex font-sans relative overflow-x-hidden"
            aria-busy="true"
            aria-label="Loading workspace"
        >
            {/* Sidebar Skeleton (Matches Desktop w-72 Sidebar; Hidden on Mobile) */}
            <aside className="hidden md:flex md:w-72 flex-col bg-[#1E6031] shadow-xl select-none shrink-0">
                {/* Brand Header */}
                <div className="h-20 flex items-center justify-between px-6 border-b border-white/10">
                    <div className="flex items-center">
                        <DarkBar className="h-10 w-10 rounded-full mr-3 shrink-0" />
                        <DarkBar className="h-5 w-32" />
                    </div>
                    <DarkBar className="h-9 w-9 rounded-lg shrink-0" />
                </div>

                {/* Navigation Sections */}
                <nav className="flex-1 space-y-4 overflow-hidden py-4">
                    {/* Main Menu */}
                    <div className="space-y-1.5">
                        <div className="px-6 pb-1">
                            <DarkBar className="h-2.5 w-20" />
                        </div>
                        <NavItemSkeleton width="w-24" active={pageKey === 'dashboard'} />
                        <NavItemSkeleton width="w-20" active={pageKey === 'reports'} />
                        <NavItemSkeleton width="w-36" active={pageKey === 'feedbacks'} />
                        {isFeedbackCommittee && (
                            <NavItemSkeleton width="w-24" active={pageKey === 'requests'} />
                        )}
                    </div>

                    {/* System Management */}
                    {isSuperGroup && (
                        <div className="space-y-1.5 pt-3 border-t border-white/5">
                            <div className="px-6 pb-1">
                                <DarkBar className="h-2.5 w-32" />
                            </div>
                            <NavItemSkeleton width="w-40" active={pageKey === 'departments'} />
                            <NavItemSkeleton width="w-16" active={pageKey === 'forms' || pageKey === 'form-builder' || pageKey === 'form-edit'} />
                            <NavItemSkeleton width="w-24" active={pageKey === 'accounts'} />
                        </div>
                    )}

                    {/* Administration */}
                    {isSuperGroup && (
                        <div className="space-y-1.5 pt-3 border-t border-white/5">
                            <div className="px-6 pb-1">
                                <DarkBar className="h-2.5 w-24" />
                            </div>
                            <NavItemSkeleton width="w-20" active={pageKey === 'archives'} />
                            <NavItemSkeleton width="w-24" active={pageKey === 'audit-logs'} />
                        </div>
                    )}
                </nav>

                {/* Sidebar Footer */}
                <div className="p-4 border-t border-white/10 flex justify-center">
                    <DarkBar className="h-3 w-28" />
                </div>
            </aside>

            {/* Main Content Shell Skeleton */}
            <div className="flex-1 flex flex-col h-screen overflow-hidden">
                {/* Top Green Navbar Skeleton */}
                <header className="h-16 bg-[#009639] shadow-md flex justify-between items-center px-4 md:px-8 z-10 shrink-0">
                    <div className="flex items-center gap-3">
                        <DarkBar className="h-9 w-9 rounded-lg md:hidden" />
                        <DarkBar className="h-6 w-48 sm:w-56" />
                    </div>

                    <div className="flex items-center space-x-6">
                        <DarkBar className="h-9 w-9 rounded-full" />
                        <div className="h-8 w-px bg-white/20" />
                        <DarkBar className="h-10 w-10 rounded-full" />
                    </div>
                </header>

                {/* Active Page Skeleton */}
                <main className="flex-1 overflow-y-auto bg-gray-100 p-8">
                    <PageSkeleton
                        pageKey={pageKey}
                        isSuperAdmin={isSuperAdmin}
                        isSuperGroup={isSuperGroup}
                    />
                </main>
            </div>
        </div>
    );
}