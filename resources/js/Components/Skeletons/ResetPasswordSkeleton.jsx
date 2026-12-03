import React from 'react';
import { Head } from '@inertiajs/react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

const DarkBar = ({ className = '' }) => (
    <div className={`skeleton-shimmer-dark rounded-md ${className}`} />
);

export default function ResetPasswordSkeleton() {
    return (
        <div
            className="min-h-screen flex bg-gray-50 font-sans"
            aria-busy="true"
            aria-label="Loading reset password page"
        >
            <Head title="Set New Password - SieL Feedback" />

            {/* Left Decorative Institutional Panel Skeleton */}
            <div className="w-full lg:w-1/2 min-h-[360px] lg:min-h-screen bg-gradient-to-br from-[#1E6031] via-[#1b552c] to-[#0f381c] p-8 sm:p-12 lg:p-16 text-white flex flex-col justify-between relative overflow-hidden">
                <div className="absolute -top-24 -left-24 w-96 h-96 rounded-full bg-white/5 blur-3xl pointer-events-none" />
                <div className="absolute bottom-0 right-0 w-80 h-80 rounded-full bg-[#FFD700]/10 blur-2xl pointer-events-none" />

                {/* Brand Header Skeleton */}
                <div className="relative z-10 flex items-center space-x-3.5">
                    <DarkBar className="h-14 w-14 rounded-full shrink-0" />
                    <div className="space-y-2">
                        <DarkBar className="h-6 w-40" />
                        <DarkBar className="h-3 w-44" />
                    </div>
                </div>

                {/* Center Content Skeleton */}
                <div className="my-auto max-w-md z-10 space-y-6">
                    <DarkBar className="w-16 h-16 rounded-2xl" />

                    <div className="space-y-3">
                        <DarkBar className="h-8 w-80 max-w-full" />
                        <DarkBar className="h-8 w-52 max-w-full" />
                        <div className="space-y-2 pt-1">
                            <DarkBar className="h-3.5 w-full" />
                            <DarkBar className="h-3.5 w-5/6" />
                        </div>
                    </div>

                    {/* Password Requirements Checklist Skeleton */}
                    <div className="space-y-2.5 pt-2">
                        <div className="flex items-center space-x-2">
                            <DarkBar className="h-3.5 w-3.5 rounded-full shrink-0" />
                            <DarkBar className="h-3 w-52" />
                        </div>
                        <div className="flex items-center space-x-2">
                            <DarkBar className="h-3.5 w-3.5 rounded-full shrink-0" />
                            <DarkBar className="h-3 w-64 max-w-full" />
                        </div>
                    </div>
                </div>

                {/* Footer Metadata Skeleton */}
                <div className="z-10">
                    <DarkBar className="h-3 w-64 max-w-full" />
                </div>
            </div>

            {/* Right Interactive Form Card Skeleton */}
            <div className="flex-1 flex items-center justify-center p-6 sm:p-12 lg:p-16">
                <div className="w-full max-w-md bg-white p-8 sm:p-10 rounded-2xl shadow-xl shadow-gray-200/60 border border-gray-100">
                    {/* Form Header Skeleton */}
                    <div className="text-left mb-8 space-y-3">
                        <Bar className="w-12 h-12 rounded-xl mb-4" />
                        <Bar className="h-7 w-56 max-w-full" />
                        <div className="space-y-2 pt-1">
                            <Bar className="h-3.5 w-full" />
                            <Bar className="h-3.5 w-4/5" />
                        </div>
                    </div>

                    {/* 3 Input Fields + Submit Button Skeleton */}
                    <div className="space-y-5">
                        <div className="space-y-2">
                            <Bar className="h-3 w-40" />
                            <Bar className="h-10 w-full rounded-xl" />
                        </div>

                        <div className="space-y-2">
                            <Bar className="h-3 w-28" />
                            <Bar className="h-10 w-full rounded-xl" />
                        </div>

                        <div className="space-y-2">
                            <Bar className="h-3 w-40" />
                            <Bar className="h-10 w-full rounded-xl" />
                        </div>

                        <div className="pt-1">
                            <Bar className="h-11 w-full rounded-xl" />
                        </div>
                    </div>

                    {/* Back to Log In Link Skeleton */}
                    <div className="mt-8 pt-6 border-t border-gray-100 flex justify-center">
                        <Bar className="h-3.5 w-44" />
                    </div>
                </div>
            </div>
        </div>
    );
}