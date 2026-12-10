import React, { useState, useEffect } from 'react';
import { Head, router } from '@inertiajs/react';

export default function LandingPage({ form, departmentName, onStart, qrData }) {
   const [showPrivacyPolicy, setShowPrivacyPolicy] = useState(false);
    const [showEnlargedQr, setShowEnlargedQr] = useState(false);
    const [agreedPrivacy, setAgreedPrivacy] = useState(false);
    const [agreedTerms, setAgreedTerms] = useState(false);

    // Auto-refresh the Kiosk QR Code every 60 seconds
    useEffect(() => {
        if (qrData) {
            const interval = setInterval(() => {
                router.reload({ only: ['qr_data'], preserveState: true, preserveScroll: true });
            }, 60000);
            return () => clearInterval(interval);
        }
    }, [qrData]);

    const isKioskLanding = Boolean(qrData);

    useEffect(() => {
        if (!isKioskLanding) return;

        window.__suppressNetworkStatusModal = true;
        window.dispatchEvent(new CustomEvent('network-modal:visibility', { detail: { suppressed: true } }));

        return () => {
            window.__suppressNetworkStatusModal = false;
            window.dispatchEvent(new CustomEvent('network-modal:visibility', { detail: { suppressed: false } }));
        };
    }, [isKioskLanding]);

    const displayTitle = (() => {
        const baseTitle = (form?.title || 'FEEDBACK FORM').trim();
        const dept = (departmentName || '').trim();

        if (!dept || dept.toLowerCase() === 'general') {
            return baseTitle;
        }

        if (baseTitle.toLowerCase().includes(dept.toLowerCase())) {
            return baseTitle;
        }

        return `${dept.toUpperCase()} ${baseTitle}`;
    })();

    const handleQrError = (e) => {
        if (qrData?.fallback_base64 && e.currentTarget.src !== qrData.fallback_base64) {
            e.currentTarget.src = qrData.fallback_base64;
        }
    };

    return (
        <div className="fixed inset-0 z-50 bg-white md:bg-[#0c2e17] flex flex-col md:flex-row overflow-y-auto md:overflow-hidden select-none">
            <Head title={`SieL Feedback - ${displayTitle}`} />

            {/* Left Institutional Stage */}
            <div className={`w-full ${qrData ? 'md:w-1/2 lg:w-[56%] xl:w-[58%]' : 'md:w-7/12 xl:w-2/3'} p-6 sm:p-8 md:p-10 lg:p-14 xl:p-16 flex flex-col justify-between relative overflow-hidden bg-gradient-to-br from-[#1E6031] via-[#144823] to-[#0a2713] text-white border-b-4 md:border-b-0 md:border-r-4 border-[#FFD700] shrink-0`}>
                <div className="absolute -top-24 -left-24 w-72 h-72 sm:w-96 sm:h-96 rounded-full bg-white/5 blur-3xl pointer-events-none"></div>
                <div className="absolute bottom-0 right-0 w-64 h-64 sm:w-[28rem] sm:h-[28rem] rounded-full bg-[#FFD700]/10 blur-3xl pointer-events-none"></div>

                <div className="flex items-center space-x-3.5 sm:space-x-4 relative z-10">
                    <img src="/images/clsu-logo-white.png" alt="CLSU Seal" className="h-12 w-12 sm:h-14 sm:w-14 lg:h-18 lg:w-18 object-contain drop-shadow-xl shrink-0" onError={(e) => { e.currentTarget.style.display = 'none'; }} />
                    <div>
                        <p className="text-white/80 font-bold tracking-widest uppercase text-[10px] sm:text-xs">{form.header_1 || 'Republic of the Philippines'}</p>
                        <h1 className="text-base sm:text-lg lg:text-2xl xl:text-3xl font-black tracking-wide text-white leading-tight">{form.header_2 || 'CENTRAL LUZON STATE UNIVERSITY'}</h1>
                        <p className="text-white/60 text-[11px] sm:text-xs font-medium mt-0.5">{form.header_3 || 'Science City of Muñoz, Nueva Ecija'}</p>
                    </div>
                </div>

                <div className="my-6 sm:my-8 md:my-auto py-2 space-y-3 sm:space-y-5 relative z-10 max-w-2xl">
                    <div className="flex flex-wrap items-center gap-2">
                        <div className="inline-flex items-center gap-1.5 px-3 py-1 sm:px-3.5 sm:py-1.5 rounded-full bg-white/15 border border-white/25 backdrop-blur-md">
                            <i className="fa-solid fa-comments text-[#FFD700] text-xs"></i>
                            <span className="text-xs sm:text-sm font-black tracking-wide text-white">
                                SieL <span className="text-[#FFD700]">Feedback</span>
                            </span>
                        </div>
                        <div className="inline-flex items-center gap-2 px-3 py-1 sm:px-4 sm:py-1.5 rounded-full bg-[#FFD700]/15 border border-[#FFD700]/30 backdrop-blur-md">
                            <i className="fa-solid fa-building-columns text-[#FFD700] text-xs"></i>
                            <span className="text-xs sm:text-sm font-bold text-[#FFD700] tracking-wide uppercase">Evaluating: {departmentName}</span>
                        </div>
                    </div>
                    <div className="space-y-1.5 sm:space-y-2.5">
                        <h2 className="text-2xl sm:text-3xl lg:text-4xl xl:text-5xl font-black text-white leading-tight tracking-tight">{displayTitle}</h2>
                        <p className="text-xs sm:text-sm lg:text-base text-emerald-200/90 font-bold tracking-wider uppercase">{form.tagline || 'Help Us Serve You Better!'}</p>
                    </div>
                    <p className="text-xs sm:text-sm lg:text-base text-white/75 leading-relaxed font-normal">
                        Your objective feedback drives continuous modernization across university facilities, personnel workflows, and public administrative service delivery.
                    </p>
                </div>

                <div className="relative z-10 pt-4 border-t border-white/10 flex flex-col sm:flex-row items-start sm:items-center justify-between gap-2 text-[11px] sm:text-xs text-white/60">
                    <span className="flex items-center gap-1.5 sm:gap-2"><i className="fa-solid fa-shield-halved text-[#FFD700]"></i> ARTA Standardized Client Satisfaction Measurement (CSM)</span>
                    <span>RA 11032 • Ease of Doing Business</span>
                </div>
            </div>

            {/* Right Action Stage */}
            <div className={`w-full ${qrData ? 'md:w-1/2 lg:w-[44%] xl:w-[42%]' : 'md:w-5/12 xl:w-1/3'} bg-slate-50 md:bg-white p-5 sm:p-6 md:p-8 lg:p-10 flex flex-col justify-between items-center text-center relative z-10 flex-1 md:overflow-y-auto`}>
                <div className="w-full hidden md:flex items-center justify-between shrink-0">
                    <span className="inline-flex items-center gap-1.5 text-[10px] font-bold text-[#1E6031] bg-emerald-50 border border-emerald-200 px-2.5 py-1 rounded-full uppercase tracking-wider">
                        <span className="relative flex h-2 w-2">
                            <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-emerald-400 opacity-75"></span>
                            <span className="relative inline-flex rounded-full h-2 w-2 bg-emerald-600"></span>
                        </span>
                        {qrData ? 'Kiosk Live' : 'Active Session'}
                    </span>
                    
                </div>

                {qrData ? (
                    /* KIOSK LANDSCAPE-OPTIMIZED VIEW: HIGH-VISIBILITY QR HERO + KIOSK CTA */
                    <div className="w-full max-w-md my-auto py-3 sm:py-4 flex flex-col items-center space-y-4">
                        {/* High-Contrast QR Spotlight Card */}
                        <div className="w-full bg-white rounded-3xl border border-emerald-200/90 shadow-lg shadow-emerald-950/5 p-4 sm:p-5 flex flex-col items-center relative">
                            <div className="w-full flex items-center justify-between mb-3">
                                <div className="flex items-center gap-2 text-left">
                                    <div className="w-8 h-8 rounded-xl bg-[#1E6031] text-[#FFD700] flex items-center justify-center text-sm shadow-xs shrink-0">
                                        <i className="fa-solid fa-qrcode"></i>
                                    </div>
                                    <div>
                                        <h3 className="text-sm sm:text-base font-black text-gray-900 leading-tight">Scan with Your Phone</h3>
                                        <p className="text-[11px] text-gray-500 font-medium">Point camera to answer privately</p>
                                    </div>
                                </div>
                                <button
                                    type="button"
                                    onClick={() => setShowEnlargedQr(true)}
                                    className="inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg bg-emerald-50 hover:bg-[#1E6031] text-[#1E6031] hover:text-white border border-emerald-200 text-[11px] font-bold transition cursor-pointer shrink-0"
                                    title="Enlarge QR Code"
                                >
                                    <i className="fa-solid fa-expand text-[10px]"></i>
                                    <span>Enlarge</span>
                                </button>
                            </div>

                            {/* Crisp High-Contrast QR Frame with Viewfinder Corners */}
                            <button
                                type="button"
                                onClick={() => setShowEnlargedQr(true)}
                                className="relative p-3.5 sm:p-4 bg-white rounded-2xl border-2 border-emerald-100 shadow-inner hover:border-[#1E6031] transition group cursor-pointer"
                                title="Tap to enlarge QR code"
                            >
                                {/* Viewfinder Corner Brackets */}
                                <span className="pointer-events-none absolute top-2 left-2 w-4 h-4 border-t-[3px] border-l-[3px] border-[#1E6031] rounded-tl-md"></span>
                                <span className="pointer-events-none absolute top-2 right-2 w-4 h-4 border-t-[3px] border-r-[3px] border-[#1E6031] rounded-tr-md"></span>
                                <span className="pointer-events-none absolute bottom-2 left-2 w-4 h-4 border-b-[3px] border-l-[3px] border-[#1E6031] rounded-bl-md"></span>
                                <span className="pointer-events-none absolute bottom-2 right-2 w-4 h-4 border-b-[3px] border-r-[3px] border-[#1E6031] rounded-br-md"></span>

                                <img
                                    src={qrData.base64}
                                    onError={handleQrError}
                                    alt="Secure Dynamic QR Code"
                                    className="w-52 h-52 sm:w-56 sm:h-56 lg:w-60 lg:h-60 xl:w-64 xl:h-64 max-w-full object-contain rounded-lg transition-transform duration-200 group-hover:scale-[1.02]"
                                />
                            </button>

                            <div className="mt-3 flex items-center justify-center gap-2 text-[11px] text-emerald-800 bg-emerald-50/90 border border-emerald-200/80 px-3 py-1 rounded-full font-semibold">
                                <i className="fa-solid fa-rotate text-[#009639] text-[10px]"></i>
                                <span>Secure code auto-rotates every 15 minutes</span>
                            </div>
                        </div>

                        {/* Visual Divider */}
                        <div className="w-full flex items-center gap-3 px-2">
                            <div className="h-px flex-1 bg-gray-200"></div>
                            <span className="text-[10px] font-bold text-gray-400 uppercase tracking-widest">Or use this screen</span>
                            <div className="h-px flex-1 bg-gray-200"></div>
                        </div>

                        {/* Secondary Direct Kiosk CTA */}
                        <button
                            type="button"
                            onClick={() => setShowPrivacyPolicy(true)}
                            className="w-full py-3.5 px-6 bg-[#1E6031] hover:bg-[#144823] active:scale-[0.98] text-white rounded-2xl font-bold text-sm sm:text-base uppercase tracking-wider shadow-lg shadow-[#1E6031]/20 transition-all flex items-center justify-center gap-2.5 group cursor-pointer"
                        >
                            <i className="fa-solid fa-tablet-screen-button text-[#FFD700]"></i>
                            <span>Answer on This Device</span>
                            <i className="fa-solid fa-arrow-right text-[#FFD700] transition-transform group-hover:translate-x-1"></i>
                        </button>
                    </div>
                ) : (
                    /* STANDARD MOBILE / DIRECT LINK VIEW (NO KIOSK QR) */
                    <div className="w-full max-w-sm my-auto space-y-5 sm:space-y-6 py-4 sm:py-6">
                        <div className="w-14 h-14 sm:w-16 sm:h-16 rounded-2xl bg-[#1E6031]/10 text-[#1E6031] flex items-center justify-center text-2xl sm:text-3xl mx-auto shadow-inner border border-[#1E6031]/20">
                            <i className="fa-solid fa-clipboard-check"></i>
                        </div>
                        <div className="space-y-1.5 sm:space-y-2">
                            <h3 className="text-xl sm:text-2xl font-black text-gray-900 tracking-tight">Ready to Begin?</h3>
                            <p className="text-xs sm:text-sm text-gray-500 leading-relaxed px-2">Tap below to fill out the form on this device.</p>
                        </div>
                        <div className="space-y-3 pt-1">
                            <button type="button" onClick={() => setShowPrivacyPolicy(true)} className="w-full py-3.5 sm:py-4 px-6 bg-[#1E6031] hover:bg-[#144823] active:scale-[0.98] text-white rounded-xl sm:rounded-2xl font-bold text-sm sm:text-base uppercase tracking-wider shadow-lg shadow-[#1E6031]/20 transition-all flex items-center justify-center gap-2.5 group cursor-pointer">
                                <span>Get Started</span>
                                <i className="fa-solid fa-arrow-right text-[#FFD700] transition-transform group-hover:translate-x-1"></i>
                            </button>
                        </div>
                    </div>
                )}

                <div className="text-[10px] sm:text-[11px] text-gray-400 font-medium tracking-wide mt-3 md:mt-2 shrink-0 pb-safe">
                    &copy; {new Date().getFullYear()} SieL Feedback • Central Luzon State University
                </div>
            </div>

            {/* Privacy & Terms Modal */}
            {showPrivacyPolicy && (
                <div className="fixed inset-0 z-[60] flex items-end sm:items-center justify-center p-0 sm:p-4 bg-black/70 backdrop-blur-sm">
                    <div className="bg-white rounded-t-3xl sm:rounded-3xl shadow-2xl max-w-xl w-full max-h-[90vh] flex flex-col overflow-hidden animate-fade-in-up border border-gray-100">
                        <div className="bg-[#1E6031] p-5 sm:p-6 border-b-4 border-[#FFD700] flex items-center justify-between shrink-0">
                            <div className="flex items-center gap-3">
                                <div className="w-10 h-10 rounded-xl bg-white/10 flex items-center justify-center text-[#FFD700] text-lg shrink-0">
                                    <i className="fa-solid fa-shield-halved"></i>
                                </div>
                                <div>
                                    <h3 className="text-base font-bold text-white tracking-wide leading-tight">Terms of Use & Privacy Consent</h3>
                                    <p className="text-[10px] sm:text-[11px] text-white/70 uppercase tracking-widest mt-0.5">SieL Feedback • CLSU Client Satisfaction Measurement</p>
                                </div>
                            </div>
                            <button type="button" onClick={() => setShowPrivacyPolicy(false)} className="text-white/60 hover:text-white p-1 transition">
                                <i className="fa-solid fa-xmark text-lg"></i>
                            </button>
                        </div>

                        <div className="p-5 sm:p-7 text-xs sm:text-sm text-gray-600 leading-relaxed text-left overflow-y-auto flex-1 space-y-6">
                            <div className="space-y-2">
                                <div className="flex items-center gap-2 text-gray-900 font-bold text-sm">
                                    <i className="fa-solid fa-lock text-[#1E6031]"></i>
                                    <h4>Data Privacy Statement (RA 10173)</h4>
                                </div>
                                <p className="text-gray-600 leading-relaxed">
                                    In compliance with the <strong>Data Privacy Act of 2012 (Republic Act No. 10173)</strong>, all personal demographic details, transaction records, and qualitative answers gathered through this platform will remain strictly confidential.
                                </p>
                                <p className="text-gray-600 leading-relaxed">
                                    Your responses are anonymized and aggregated exclusively for university benchmarking, administrative performance improvements, and official ARTA compliance reporting. Personal identifiers will not be disclosed to third parties without prior written consent.
                                </p>
                            </div>
                            <div className="space-y-2 pt-4 border-t border-gray-100">
                                <div className="flex items-center gap-2 text-gray-900 font-bold text-sm">
                                    <i className="fa-solid fa-file-contract text-[#1E6031]"></i>
                                    <h4>ARTA Terms & Evaluation Guidelines (RA 11032)</h4>
                                </div>
                                <p className="text-gray-600 leading-relaxed text-xs">
                                    Pursuant to <strong>Republic Act No. 11032</strong> (Ease of Doing Business Act) and the mandates of the <strong>Anti-Red Tape Authority (ARTA)</strong>, this evaluation establishes institutional transparency.
                                </p>
                                <ul className="list-disc pl-5 space-y-1.5 text-gray-600 marker:text-[#1E6031]">
                                    <li><strong>ARTA CSM Mandate:</strong> Feedback provided serves as official Client Satisfaction Measurement (CSM) data.</li>
                                    <li><strong>Authentic Transactions:</strong> Responses must reflect genuine, concluded interactions with CLSU.</li>
                                    <li><strong>Code of Conduct:</strong> Submissions containing malicious claims or profane language are subject to administrative review.</li>
                                    <li><strong>Session Integrity:</strong> Single-use session tokens and kiosk submissions are logged to preserve scientific validity.</li>
                                </ul>
                            </div>
                            <div className="pt-4 border-t border-gray-200 space-y-3.5 bg-gray-50/80 p-4 rounded-xl border">
                                <label className="flex items-start gap-3.5 py-1 cursor-pointer select-none">
                                    <input type="checkbox" checked={agreedPrivacy} onChange={(e) => setAgreedPrivacy(e.target.checked)} className="mt-0.5 w-6 h-6 sm:w-5 sm:h-5 shrink-0 text-[#1E6031] focus:ring-[#1E6031] rounded-md border-gray-300 cursor-pointer" />
                                    <span className="text-xs sm:text-sm font-semibold text-gray-800 leading-snug">I accept the <span className="text-[#1E6031]">Data Privacy Policy</span>.</span>
                                </label>
                                <label className="flex items-start gap-3.5 py-1 cursor-pointer select-none">
                                    <input type="checkbox" checked={agreedTerms} onChange={(e) => setAgreedTerms(e.target.checked)} className="mt-0.5 w-6 h-6 sm:w-5 sm:h-5 shrink-0 text-[#1E6031] focus:ring-[#1E6031] rounded-md border-gray-300 cursor-pointer" />
                                    <span className="text-xs sm:text-sm font-semibold text-gray-800 leading-snug">I accept the <span className="text-[#1E6031]">Terms and Conditions</span>.</span>
                                </label>
                            </div>
                        </div>

                        <div className="bg-gray-50 px-5 py-3.5 sm:px-6 sm:py-4 border-t border-gray-100 flex items-center justify-between gap-2.5 shrink-0">
                            <button type="button" onClick={() => setShowPrivacyPolicy(false)} className="px-4 py-2 sm:px-5 sm:py-2.5 text-gray-600 font-bold hover:bg-gray-200 rounded-xl transition uppercase text-[11px] sm:text-xs tracking-wider cursor-pointer">
                                Cancel
                            </button>
                            <button type="button" disabled={!agreedPrivacy || !agreedTerms} onClick={() => { setShowPrivacyPolicy(false); onStart(); }} className="px-5 py-2.5 sm:px-6 sm:py-2.5 bg-[#1E6031] disabled:bg-gray-300 disabled:cursor-not-allowed text-white font-bold rounded-xl hover:bg-[#144823] shadow-md transition uppercase text-[11px] sm:text-xs tracking-wider flex items-center gap-1.5 cursor-pointer">
                                <span>Proceed</span>
                                <i className="fa-solid fa-arrow-right text-[#FFD700]"></i>
                            </button>
                        </div>
                    </div>
                </div>
            )}

            {/* Full-Screen Enlarged QR Modal (For Long-Distance Scanning) */}
            {showEnlargedQr && qrData && (
                <div
                    className="fixed inset-0 z-[70] flex items-center justify-center p-4 bg-black/80 backdrop-blur-md"
                    onClick={() => setShowEnlargedQr(false)}
                >
                    <div
                        className="bg-white rounded-3xl shadow-2xl max-w-md w-full p-6 sm:p-8 flex flex-col items-center text-center relative border-4 border-[#1E6031] animate-fade-in-up"
                        onClick={(e) => e.stopPropagation()}
                    >
                        <button
                            type="button"
                            onClick={() => setShowEnlargedQr(false)}
                            className="absolute top-4 right-4 w-9 h-9 rounded-full bg-gray-100 hover:bg-gray-200 text-gray-600 flex items-center justify-center transition cursor-pointer"
                            title="Close"
                        >
                            <i className="fa-solid fa-xmark text-lg"></i>
                        </button>

                        <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-emerald-50 border border-emerald-200 text-[#1E6031] text-xs font-bold uppercase tracking-wider mb-2">
                            <i className="fa-solid fa-building-columns text-[#009639]"></i>
                            {departmentName}
                        </span>
                        <h3 className="text-xl font-black text-gray-900">Scan to Give Feedback</h3>
                        <p className="text-xs text-gray-500 mt-1 mb-5">Open your phone camera and point it at the QR code below.</p>

                        <div className="p-4 bg-white rounded-2xl border-2 border-emerald-200 shadow-inner">
                            <img
                                src={qrData.base64}
                                onError={handleQrError}
                                alt="Enlarged Secure Dynamic QR Code"
                                className="w-72 h-72 sm:w-80 sm:h-80 object-contain rounded-lg"
                            />
                        </div>

                        <p className="text-[11px] text-gray-500 mt-4 flex items-center gap-1.5">
                            <i className="fa-solid fa-shield-halved text-[#009639]"></i>
                            <span>Automatically refreshes every 15 minutes for security.</span>
                        </p>
                    </div>
                </div>
            )}
        </div>
    );
}