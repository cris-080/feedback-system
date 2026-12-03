import React from 'react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

function QuestionCardSkeleton({ withOptions = false }) {
    return (
        <div className="p-5 mb-5 rounded-md border border-gray-200 border-l-4 border-l-gray-300 bg-gray-50">
            {/* Card Header: Drag Handle, Up/Down Arrows & Lock/Remove */}
            <div className="flex items-center justify-between gap-2 pb-3 mb-4 border-b border-gray-200/80">
                <div className="flex items-center gap-2">
                    <Bar className="h-7 w-14 rounded" />
                    <Bar className="h-7 w-14 rounded" />
                </div>
                <Bar className="h-7 w-24 rounded" />
            </div>

            {/* Question Label & Input Type */}
            <div className="grid grid-cols-1 md:grid-cols-12 gap-6">
                <div className="md:col-span-7 space-y-2">
                    <Bar className="h-3.5 w-28" />
                    <Bar className="h-10 w-full rounded-md" />
                </div>
                <div className="md:col-span-5 space-y-2">
                    <Bar className="h-3.5 w-20" />
                    <Bar className="h-10 w-full rounded-md" />
                </div>
            </div>

            {/* Required Checkbox Row */}
            <div className="mt-4 flex items-center gap-2">
                <Bar className="h-4 w-4 rounded" />
                <Bar className="h-3.5 w-44" />
            </div>

            {/* Optional Choices / Options Block */}
            {withOptions && (
                <div className="mt-6 pt-6 border-t border-dashed border-gray-300 space-y-3">
                    <Bar className="h-3.5 w-28 mb-2" />
                    <div className="flex items-center gap-2">
                        <Bar className="h-10 flex-1 rounded-md" />
                        <Bar className="h-10 w-10 rounded-md shrink-0" />
                    </div>
                    <div className="flex items-center gap-2">
                        <Bar className="h-10 flex-1 rounded-md" />
                        <Bar className="h-10 w-10 rounded-md shrink-0" />
                    </div>
                    <Bar className="h-9 w-28 rounded-md mt-2" />
                </div>
            )}
        </div>
    );
}

export default function FormBuilderSkeleton({ isEditing = false }) {
    return (
        <div
            className="max-w-7xl mx-auto space-y-8 pb-24"
            aria-busy="true"
            aria-label={isEditing ? 'Loading edit form builder' : 'Loading form builder'}
        >
            {/* Invisible Versioning Active Banner Skeleton (EditForm Only) */}
            {isEditing && (
                <div className="bg-amber-50/60 border-l-4 border-amber-300 p-4 rounded shadow-sm space-y-2">
                    <Bar className="h-4 w-3/4 max-w-2xl" />
                    <Bar className="h-3.5 w-1/2 max-w-md sm:hidden" />
                </div>
            )}

            <div className="bg-white p-8 rounded-lg shadow-sm border border-gray-200">
                {/* Top 2x2 Form Metadata Fields */}
                <div className="grid grid-cols-1 md:grid-cols-2 gap-6 mb-8">
                    {[0, 1, 2, 3].map((idx) => (
                        <div key={`builder-meta-${idx}`} className="space-y-2">
                            <Bar className="h-4 w-40" />
                            <Bar className="h-10 w-full rounded-md" />
                        </div>
                    ))}
                </div>

                <hr className="my-8 border-gray-200" />

                {/* Canvas Heading & Drag-and-Drop Hint Pill */}
                <div className="flex flex-col items-center text-center mb-8 space-y-3">
                    <Bar className="h-6 w-60" />
                    <Bar className="h-7 w-full max-w-xl rounded-full" />
                </div>

                {/* Step 1 Container Skeleton */}
                <div className="bg-white p-6 rounded-lg border-2 border-gray-200 mb-8 shadow-sm">
                    <div className="border-b border-gray-200 pb-3 mb-6">
                        <Bar className="h-5 w-72 max-w-full" />
                    </div>

                    {/* Step 1 Instruction Box & Built-in Fields Notice */}
                    <div className="mb-6 space-y-3">
                        <div className="bg-gray-50 border border-gray-200 p-4 rounded-md space-y-2.5">
                            <Bar className="h-4 w-36" />
                            <Bar className="h-16 w-full rounded-md" />
                        </div>
                        <Bar className="h-9 w-full rounded-md" />
                    </div>

                    <QuestionCardSkeleton />
                    <QuestionCardSkeleton withOptions />

                    <Bar className="h-10 w-48 rounded-md mt-2" />
                </div>

                {/* Step 2 Container Skeleton */}
                <div className="bg-white p-6 rounded-lg border-2 border-gray-200 mb-8 shadow-sm">
                    <div className="border-b border-gray-200 pb-3 mb-6">
                        <Bar className="h-5 w-80 max-w-full" />
                    </div>

                    <div className="mb-6 bg-gray-50 border border-gray-200 p-4 rounded-md space-y-2.5">
                        <Bar className="h-4 w-36" />
                        <Bar className="h-12 w-full rounded-md" />
                    </div>

                    <QuestionCardSkeleton withOptions />

                    <Bar className="h-10 w-48 rounded-md mt-2" />
                </div>
            </div>

            {/* Floating Action Menu Skeleton */}
            <div className="fixed bottom-8 right-8 z-50 flex items-center space-x-4 bg-white/95 backdrop-blur-md p-4 rounded-2xl shadow-lg border border-gray-200">
                <div className="hidden sm:flex flex-col items-end pr-4 border-r border-gray-200 space-y-1.5">
                    <Bar className="h-3 w-20" />
                    <Bar className="h-4 w-28" />
                </div>
                <Bar className="h-10 w-24 rounded-xl" />
                <Bar className="h-10 w-36 rounded-xl" />
            </div>
        </div>
    );
}