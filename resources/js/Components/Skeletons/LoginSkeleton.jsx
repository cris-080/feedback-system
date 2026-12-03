import React from 'react';
import { Head } from '@inertiajs/react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

const DarkBar = ({ className = '' }) => (
    <div className={`skeleton-shimmer-dark rounded-md ${className}`} />
);

export default function LoginSkeleton() {
    return (
        <div
            className="min-h-screen w-screen flex flex-col lg:flex-row font-sans overflow-x-hidden bg-white"
            aria-busy="true"
            aria-label="Loading login page"
        >
            <Head title="Log In - SieL Feedback" />

            {/* Left Panel Skeleton: Institutional Brand & Showcase */}
            <div className="w-full lg:w-1/2 min-h-[360px] lg:min-h-screen bg-gradient-to-br from-[#1E6031] via-[#1b552c] to-[#0f381c] p-8 sm:p-12 lg:p-16 text-white flex flex-col justify-between relative overflow-hidden">
                {/* Ambient Decorative Accents */}
                <div className="absolute -bottom-24 -right-24 w-96 h-96 rounded-full bg-[#009639]/30 blur-3xl pointer-events-none" />
                <div className="absolute top-1/4 -left-20 w-80 h-80 rounded-full bg-[#FFD700]/15 blur-3xl pointer-events-none" />

                {/* Brand Header Skeleton */}
                <div className="relative z-10 flex items-center space-x-3.5">
                    <DarkBar className="h-14 w-14 rounded-full shrink-0" />
                    <div className="space-y-2 flex-1 max-w-xs">
                        <DarkBar className="h-2.5 w-32" />
                        <DarkBar className="h-4 w-56 max-w-full" />
                        <DarkBar className="h-3 w-44" />
                    </div>
                </div>

                {/* Hero Editorial Copy Skeleton */}
                <div className="relative z-10 my-auto py-10 max-w-xl space-y-5">
                    <DarkBar className="h-7 w-60 rounded-full" />

                    <div className="space-y-3">
                        <DarkBar className="h-12 sm:h-14 lg:h-16 w-80 max-w-full" />
                        <DarkBar className="h-5 sm:h-6 w-11/12" />
                        <DarkBar className="h-5 sm:h-6 w-2/3" />
                    </div>

                    <div className="space-y-2 pt-1">
                        <DarkBar className="h-4 w-full" />
                        <DarkBar className="h-4 w-5/6" />
                    </div>
                </div>

                {/* Left Panel Footer Skeleton */}
                <div className="relative z-10 pt-6 border-t border-white/10 flex items-center justify-between gap-4">
                    <DarkBar className="h-3 w-44" />
                    <DarkBar className="h-3 w-28" />
                </div>
            </div>

            {/* Right Panel Skeleton: Clean Login Form */}
            <div className="w-full lg:w-1/2 min-h-[calc(100vh-360px)] lg:min-h-screen flex items-center justify-center p-8 sm:p-12 lg:p-20 bg-gray-50/50">
                <div className="w-full max-w-md space-y-8">
                    {/* Form Header Skeleton */}
                    <div className="space-y-2.5">
                        <Bar className="h-3.5 w-44" />
                        <Bar className="h-8 w-64 max-w-full" />
                        <Bar className="h-4 w-80 max-w-full" />
                    </div>

                    {/* Form Fields Skeleton */}
                    <div className="space-y-5">
                        {/* Email or Username */}
                        <div className="space-y-2">
                            <Bar className="h-3.5 w-32" />
                            <Bar className="h-11 w-full rounded-md" />
                        </div>

                        {/* Password */}
                        <div className="space-y-2">
                            <div className="flex items-center justify-between">
                                <Bar className="h-3 w-20" />
                                <Bar className="h-3 w-28" />
                            </div>
                            <Bar className="h-11 w-full rounded-lg" />
                        </div>

                        {/* Remember Me */}
                        <div className="flex items-center gap-2.5 pt-1">
                            <Bar className="h-4 w-4 rounded shrink-0" />
                            <Bar className="h-3.5 w-52" />
                        </div>

                        {/* Submit Button */}
                        <div className="pt-2">
                            <Bar className="h-12 w-full rounded-lg" />
                        </div>
                    </div>

                    {/* Bottom Divider */}
                    <div className="pt-8 border-t border-gray-200" />
                </div>
            </div>
        </div>
    );
}