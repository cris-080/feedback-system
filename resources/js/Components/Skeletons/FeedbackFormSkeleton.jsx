import React from 'react';
import { Head } from '@inertiajs/react';

const Bar = ({ className = '' }) => (
    <div className={`skeleton-shimmer rounded-md ${className}`} />
);

const DarkBar = ({ className = '' }) => (
    <div className={`skeleton-shimmer-dark rounded-md ${className}`} />
);

export function LandingPageSkeleton({ hasQr = false, formTitle = '' }) {
    return (
        <div
            className="fixed inset-0 z-50 bg-white md:bg-[#0c2e17] flex flex-col md:flex-row overflow-y-auto md:overflow-hidden select-none"
            aria-busy="true"
            aria-label="Loading feedback landing page"
        >
            <Head title={formTitle ? `SieL Feedback - ${formTitle}` : 'SieL Feedback'} />

            {/* Left Institutional Stage Skeleton */}
            <div
                className={`w-full ${
                    hasQr ? 'md:w-1/2 lg:w-[56%] xl:w-[58%]' : 'md:w-7/12 xl:w-2/3'
                } p-6 sm:p-8 md:p-10 lg:p-14 xl:p-16 flex flex-col justify-between relative overflow-hidden bg-gradient-to-br from-[#1E6031] via-[#144823] to-[#0a2713] text-white border-b-4 md:border-b-0 md:border-r-4 border-[#FFD700] shrink-0`}
            >
                {/* University Seal & Header */}
                <div className="flex items-center space-x-3.5 sm:space-x-4 relative z-10">
                    <DarkBar className="h-12 w-12 sm:h-14 sm:w-14 lg:h-16 lg:w-16 rounded-full shrink-0" />
                    <div className="space-y-2 flex-1 max-w-md">
                        <DarkBar className="h-3 w-36" />
                        <DarkBar className="h-6 sm:h-7 w-72 max-w-full" />
                        <DarkBar className="h-3 w-48" />
                    </div>
                </div>

                {/* Center Brand Pills, Form Title & Intro Copy */}
                <div className="my-6 sm:my-8 md:my-auto py-2 space-y-4 sm:space-y-5 relative z-10 max-w-2xl">
                    <div className="flex flex-wrap items-center gap-2">
                        <DarkBar className="h-7 w-36 rounded-full" />
                        <DarkBar className="h-7 w-52 rounded-full" />
                    </div>
                    <div className="space-y-2.5">
                        <DarkBar className="h-9 sm:h-11 lg:h-12 w-11/12" />
                        <DarkBar className="h-9 sm:h-11 lg:h-12 w-2/3" />
                        <DarkBar className="h-4 w-56 mt-2" />
                    </div>
                    <div className="space-y-2 pt-1">
                        <DarkBar className="h-3.5 w-full max-w-xl" />
                        <DarkBar className="h-3.5 w-4/5 max-w-lg" />
                    </div>
                </div>

                {/* Bottom ARTA Footer */}
                <div className="relative z-10 pt-4 border-t border-white/10 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-2">
                    <DarkBar className="h-3.5 w-64 max-w-full" />
                    <DarkBar className="h-3.5 w-44" />
                </div>
            </div>

            {/* Right Action Stage Skeleton */}
            <div
                className={`w-full ${
                    hasQr ? 'md:w-1/2 lg:w-[44%] xl:w-[42%]' : 'md:w-5/12 xl:w-1/3'
                } bg-slate-50 md:bg-white p-5 sm:p-6 md:p-8 lg:p-10 flex flex-col justify-between items-center text-center relative z-10 flex-1 md:overflow-y-auto`}
            >
                {/* Top Status Bar */}
                <div className="w-full hidden md:flex items-center justify-between shrink-0">
                    <Bar className="h-6 w-28 rounded-full" />
                    <Bar className="h-4 w-44" />
                </div>

                {hasQr ? (
                    /* Kiosk QR Spotlight Skeleton */
                    <div className="w-full max-w-md my-auto py-3 sm:py-4 flex flex-col items-center space-y-4">
                        <div className="w-full bg-white rounded-3xl border border-gray-200 shadow-sm p-4 sm:p-5 flex flex-col items-center">
                            <div className="w-full flex items-center justify-between mb-4">
                                <div className="flex items-center gap-2.5">
                                    <Bar className="w-8 h-8 rounded-xl shrink-0" />
                                    <div className="space-y-1.5 text-left">
                                        <Bar className="h-4 w-36" />
                                        <Bar className="h-3 w-44" />
                                    </div>
                                </div>
                                <Bar className="h-7 w-18 rounded-lg shrink-0" />
                            </div>

                            <div className="p-4 bg-white rounded-2xl border-2 border-gray-100">
                                <Bar className="w-52 h-52 sm:w-56 sm:h-56 lg:w-60 lg:h-60 rounded-xl" />
                            </div>

                            <Bar className="mt-3.5 h-6 w-56 rounded-full" />
                        </div>

                        <div className="w-full flex items-center gap-3 px-2">
                            <div className="h-px flex-1 bg-gray-200" />
                            <Bar className="h-3 w-28" />
                            <div className="h-px flex-1 bg-gray-200" />
                        </div>

                        <Bar className="w-full h-13 rounded-2xl" />
                    </div>
                ) : (
                    /* Standard Mobile / Direct Link CTA Skeleton */
                    <div className="w-full max-w-sm my-auto space-y-5 sm:space-y-6 py-4 sm:py-6 flex flex-col items-center">
                        <Bar className="w-16 h-16 rounded-2xl" />
                        <div className="space-y-2 w-full flex flex-col items-center">
                            <Bar className="h-7 w-44" />
                            <Bar className="h-4 w-60" />
                        </div>
                        <Bar className="w-full h-13 rounded-2xl" />
                    </div>
                )}

                <Bar className="h-3 w-56 mt-3 md:mt-2 shrink-0" />
            </div>
        </div>
    );
}

export default function FeedbackFormSkeleton({ isCC = true, isQR = false }) {
    return (
        <div
            className="min-h-screen bg-slate-100 flex items-center justify-center p-2 sm:p-4 lg:p-6 font-sans"
            aria-busy="true"
            aria-label="Loading evaluation form"
        >
            <Head title="Client Satisfaction Measurement - CLSU" />

            <div className="w-full max-w-7xl bg-white rounded-2xl shadow-xl border border-gray-200 overflow-hidden flex flex-col lg:h-[94vh]">
                {/* 1. Top Green Header Skeleton */}
                <div className="bg-[#1E6031] text-white px-6 py-4 sm:px-8 border-b-4 border-[#FFD700] flex flex-col sm:flex-row justify-between items-start sm:items-center gap-3 shrink-0">
                    <div className="flex items-center space-x-3">
                        <DarkBar className="h-10 w-10 rounded-full shrink-0" />
                        <div className="flex items-center gap-2.5">
                            <DarkBar className="h-6 w-36" />
                            <DarkBar className="h-5 w-48 hidden sm:block" />
                        </div>
                    </div>
                    <div className="flex items-center gap-3 self-end sm:self-auto">
                        <DarkBar className="h-8 w-44 rounded-full" />
                        {isQR && <DarkBar className="h-8 w-20 rounded-full" />}
                    </div>
                </div>

                {/* 2. Scrollable Form Body Skeleton */}
                <div className="flex-1 overflow-y-auto">
                    <div className="p-4 sm:p-6 lg:p-8 space-y-10 max-w-5xl mx-auto w-full">
                        {/* Step 1: General Transaction Profile */}
                        <div className="space-y-4">
                            <div className="border-b border-gray-200 pb-2.5 space-y-2">
                                <Bar className="h-7 w-64" />
                                <Bar className="h-4 w-80 max-w-full" />
                            </div>

                            <div className="bg-emerald-50/50 border-l-4 border-gray-300 p-3.5 rounded-r-lg hidden sm:block space-y-2">
                                <Bar className="h-3.5 w-full" />
                                <Bar className="h-3.5 w-4/5" />
                            </div>

                            {/* Respondent Demographics Card */}
                            <div className="bg-gray-50/70 rounded-xl p-4 border border-gray-200/80 space-y-4">
                                <Bar className="h-4 w-44" />
                                <div className="space-y-3.5 pt-2 border-t border-gray-200">
                                    {[0, 1, 2, 3].map((idx) => (
                                        <div key={`step1-demo-${idx}`} className="space-y-1.5">
                                            <Bar className="h-3 w-32" />
                                            <Bar className="h-10 w-full rounded-md" />
                                        </div>
                                    ))}
                                </div>
                            </div>

                            {/* Office & Transaction Details Card */}
                            <div className="bg-gray-50/70 rounded-xl p-4 border border-gray-200/80 space-y-4">
                                <Bar className="h-4 w-52" />
                                <div className="space-y-3.5 pt-2 border-t border-gray-200">
                                    {[0, 1, 2].map((idx) => (
                                        <div key={`step1-trans-${idx}`} className="space-y-1.5">
                                            <Bar className="h-3 w-40" />
                                            <Bar className="h-10 w-full rounded-md" />
                                        </div>
                                    ))}
                                </div>
                            </div>
                        </div>

                        {/* Optional Step 2: Citizen's Charter Questions */}
                        {isCC && (
                            <>
                                <hr className="border-gray-200 border-2 rounded" />
                                <div className="space-y-5">
                                    <div className="border-b border-gray-200 pb-2.5 space-y-2">
                                        <Bar className="h-7 w-72 max-w-full" />
                                        <Bar className="h-4 w-80 max-w-full" />
                                    </div>
                                    {[0, 1].map((qIdx) => (
                                        <div key={`step2-cc-${qIdx}`} className="bg-gray-50 p-6 rounded-xl border border-gray-200 space-y-3">
                                            <Bar className="h-5 w-3/4" />
                                            <div className="space-y-2.5 pt-1">
                                                <Bar className="h-4 w-5/6" />
                                                <Bar className="h-4 w-2/3" />
                                                <Bar className="h-4 w-3/4" />
                                            </div>
                                        </div>
                                    ))}
                                </div>
                            </>
                        )}

                        {/* Step 3: Service Quality Dimensions (SQD) */}
                        <hr className="border-gray-200 border-2 rounded" />
                        <div className="space-y-5">
                            <div className="border-b border-gray-200 pb-2.5 space-y-2">
                                <Bar className="h-7 w-72 max-w-full" />
                                <Bar className="h-4 w-80 max-w-full" />
                            </div>
                            {[0, 1, 2].map((sqdIdx) => (
                                <div key={`step3-sqd-${sqdIdx}`} className="bg-gray-50/80 p-5 sm:p-6 rounded-2xl border border-gray-200/90 space-y-4">
                                    <div className="flex items-center justify-between gap-3">
                                        <Bar className="h-4 w-3/4" />
                                        <Bar className="h-4 w-16 hidden sm:block" />
                                    </div>
                                    <div className="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-2 sm:gap-2.5">
                                        {[0, 1, 2, 3, 4, 5].map((cardIdx) => (
                                            <Bar key={`sqd-card-${sqdIdx}-${cardIdx}`} className="h-16 rounded-xl" />
                                        ))}
                                    </div>
                                </div>
                            ))}
                        </div>

                        {/* Step 4: Overall Institutional Experience */}
                        <hr className="border-gray-200 border-2 rounded" />
                        <div className="space-y-5">
                            <div className="border-b border-gray-200 pb-2.5 space-y-2">
                                <Bar className="h-7 w-72 max-w-full" />
                                <Bar className="h-4 w-72 max-w-full" />
                            </div>
                            <div className="bg-gray-50 p-5 rounded-xl border border-gray-200 space-y-3">
                                <Bar className="h-4 w-56" />
                                <Bar className="h-24 w-full rounded-xl" />
                            </div>
                        </div>
                    </div>
                </div>

                {/* 3. Bottom Action Bar Skeleton */}
                <div className="py-5 px-6 sm:px-8 border-t border-gray-200 bg-white flex justify-center sm:justify-end items-center shrink-0">
                    <Bar className="w-full sm:w-48 h-12 rounded-xl" />
                </div>
            </div>
        </div>
    );
}