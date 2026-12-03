import React from 'react';
import GuestLayout from '@/Layouts/GuestLayout';
import { Head } from '@inertiajs/react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

export default function ConfirmPasswordSkeleton() {
    return (
        <GuestLayout>
            <Head title="Confirm Password" />

            <div aria-busy="true" aria-label="Loading confirm password form">
                {/* Security Notice Text Skeleton */}
                <div className="mb-4 space-y-2">
                    <Bar className="h-3.5 w-full" />
                    <Bar className="h-3.5 w-3/4" />
                </div>

                {/* Password Input Skeleton */}
                <div className="mt-4 space-y-2">
                    <Bar className="h-3.5 w-20" />
                    <Bar className="h-10 w-full rounded-md" />
                </div>

                {/* Confirm Button Skeleton */}
                <div className="mt-4 flex items-center justify-end">
                    <Bar className="h-9 w-24 rounded-md" />
                </div>
            </div>
        </GuestLayout>
    );
}