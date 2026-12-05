import React, { useEffect, useRef, useState } from 'react';
import { router } from '@inertiajs/react';
import Swal from 'sweetalert2';

const SLOW_REQUEST_THRESHOLD_MS = 6000;

export default function NetworkStatusModal() {
    const [status, setStatus] = useState(() =>
        typeof navigator !== 'undefined' && navigator.onLine === false ? 'offline' : 'online'
    );
    const [dismissedSlow, setDismissedSlow] = useState(false);
    const [isRetrying, setIsRetrying] = useState(false);
    const [isSuppressed, setIsSuppressed] = useState(() =>
        typeof window !== 'undefined' && Boolean(window.__suppressNetworkStatusModal)
    );

    const statusRef = useRef(status);
    const isSuppressedRef = useRef(isSuppressed);
    const slowTimerRef = useRef(null);
    const activeRequestsRef = useRef(0);

    useEffect(() => {
        statusRef.current = status;
    }, [status]);

    useEffect(() => {
        isSuppressedRef.current = isSuppressed;
    }, [isSuppressed]);

    useEffect(() => {
        const handleVisibilityToggle = (event) => {
            const suppressed = Boolean(event.detail?.suppressed);
            setIsSuppressed(suppressed);

            if (!suppressed && navigator.onLine !== false && statusRef.current === 'slow') {
                setStatus('online');
                setDismissedSlow(false);
            }
        };

        setIsSuppressed(Boolean(window.__suppressNetworkStatusModal));
        window.addEventListener('network-modal:visibility', handleVisibilityToggle);

        return () => {
            window.removeEventListener('network-modal:visibility', handleVisibilityToggle);
        };
    }, []);

    const showRestoredToast = () => {
        if (isSuppressedRef.current || Swal.isVisible()) return;
        Swal.fire({
            toast: true,
            position: 'top-end',
            icon: 'success',
            title: 'Internet connection restored',
            showConfirmButton: false,
            timer: 3000,
            timerProgressBar: true,
        });
    };

    const clearSlowTimer = () => {
        if (slowTimerRef.current) {
            clearTimeout(slowTimerRef.current);
            slowTimerRef.current = null;
        }
    };

    useEffect(() => {
        const handleOffline = () => {
            clearSlowTimer();
            setDismissedSlow(false);
            setStatus('offline');
        };

        const handleOnline = () => {
            const wasOffline = statusRef.current === 'offline';
            clearSlowTimer();
            setDismissedSlow(false);
            setStatus('online');
            if (wasOffline) {
                showRestoredToast();
            }
        };

        const evaluateNetworkInformation = () => {
            if (navigator.onLine === false) {
                handleOffline();
                return;
            }
            const conn = navigator.connection || navigator.mozConnection || navigator.webkitConnection;
            const effectiveType = conn?.effectiveType;
            if (effectiveType === 'slow-2g' || effectiveType === '2g') {
                if (statusRef.current !== 'offline') {
                    setStatus('slow');
                }
            } else if (statusRef.current === 'slow' && activeRequestsRef.current === 0) {
                setStatus('online');
                setDismissedSlow(false);
            }
        };

        window.addEventListener('offline', handleOffline);
        window.addEventListener('online', handleOnline);

        const conn = navigator.connection || navigator.mozConnection || navigator.webkitConnection;
        if (conn?.addEventListener) {
            conn.addEventListener('change', evaluateNetworkInformation);
        }
        evaluateNetworkInformation();

        // Track Inertia requests for slow responses & network drop failures
        const removeStartListener = router.on('start', (event) => {
            const visit = event.detail?.visit;
            const onlyProps = Array.isArray(visit?.only) ? visit.only : [];
            const isBackgroundQrRefresh = onlyProps.length === 1 && onlyProps[0] === 'qr_data';

            if (isBackgroundQrRefresh) return;

            activeRequestsRef.current += 1;
            clearSlowTimer();

            slowTimerRef.current = setTimeout(() => {
                if (navigator.onLine === false) {
                    setStatus('offline');
                } else if (statusRef.current !== 'offline') {
                    setDismissedSlow(false);
                    setStatus('slow');
                }
            }, SLOW_REQUEST_THRESHOLD_MS);
        });

        const removeFinishListener = router.on('finish', () => {
            activeRequestsRef.current = Math.max(0, activeRequestsRef.current - 1);
            if (activeRequestsRef.current === 0) {
                clearSlowTimer();
                if (navigator.onLine !== false && statusRef.current === 'slow') {
                    const effectiveType = conn?.effectiveType;
                    if (effectiveType !== 'slow-2g' && effectiveType !== '2g') {
                        setStatus('online');
                        setDismissedSlow(false);
                    }
                }
            }
        });

        const removeExceptionListener = router.on('exception', () => {
            clearSlowTimer();
            if (navigator.onLine === false) {
                setStatus('offline');
            } else if (statusRef.current !== 'offline') {
                setDismissedSlow(false);
                setStatus('slow');
            }
        });

        return () => {
            clearSlowTimer();
            window.removeEventListener('offline', handleOffline);
            window.removeEventListener('online', handleOnline);
            if (conn?.removeEventListener) {
                conn.removeEventListener('change', evaluateNetworkInformation);
            }
            removeStartListener();
            removeFinishListener();
            removeExceptionListener();
        };
    }, []);

    const handleRetryCheck = async () => {
        setIsRetrying(true);
        try {
            if (navigator.onLine === false) {
                setStatus('offline');
                return;
            }
            const controller = new AbortController();
            const timeout = setTimeout(() => controller.abort(), 5000);
            await fetch(`${window.location.origin}/favicon.ico?ping=${Date.now()}`, {
                method: 'HEAD',
                cache: 'no-store',
                signal: controller.signal,
            });
            clearTimeout(timeout);

            const wasOffline = statusRef.current === 'offline';
            setDismissedSlow(false);
            setStatus('online');
            if (wasOffline) {
                showRestoredToast();
            }
        } catch {
            setStatus(navigator.onLine === false ? 'offline' : 'slow');
        } finally {
            setIsRetrying(false);
        }
    };

    if (isSuppressed || status === 'online' || (status === 'slow' && dismissedSlow)) {
        return null;
    }

    const isOffline = status === 'offline';

    return (
        <div
            className="fixed inset-0 z-[120] flex items-center justify-center p-4 bg-black/60 backdrop-blur-xs animate-fade-in-up"
            role="alertdialog"
            aria-modal="true"
            aria-labelledby="network-alert-title"
        >
            <div className="bg-white rounded-2xl shadow-2xl border border-gray-200 max-w-md w-full overflow-hidden">
                {/* Top Status Banner */}
                <div
                    className={`px-6 py-4 border-b-4 border-[#FFD700] flex items-center gap-3.5 text-white ${
                        isOffline ? 'bg-red-700' : 'bg-amber-600'
                    }`}
                >
                    <div className="w-11 h-11 rounded-xl bg-white/15 flex items-center justify-center text-xl shrink-0">
                        <i
                            className={`fa-solid ${
                                isOffline ? 'fa-wifi' : 'fa-gauge-simple-low'
                            } text-[#FFD700]`}
                        ></i>
                    </div>
                    <div>
                        <p className="text-[10px] font-bold uppercase tracking-widest text-white/80">
                            SieL Feedback • Connection Monitor
                        </p>
                        <h3 id="network-alert-title" className="text-base sm:text-lg font-black leading-tight">
                            {isOffline ? 'No Internet Connection' : 'Slow Internet Connection'}
                        </h3>
                    </div>
                </div>

                {/* Body Copy */}
                <div className="p-6 space-y-4 text-sm text-gray-600 leading-relaxed">
                    {isOffline ? (
                        <>
                            <p className="font-medium text-gray-800">
                                Your device appears to be offline. Data cannot be saved or refreshed until your connection returns.
                            </p>
                            <div className="bg-red-50 border border-red-200 rounded-xl p-3.5 text-xs text-red-800 flex items-start gap-2.5">
                                <i className="fa-solid fa-circle-info mt-0.5 text-red-600 shrink-0"></i>
                                <span>
                                    Keep this page open—your entered information is still on screen and this alert will close automatically once you are back online.
                                </span>
                            </div>
                        </>
                    ) : (
                        <>
                            <p className="font-medium text-gray-800">
                                Your network is responding slower than usual. Actions and submissions may take a few extra seconds to complete.
                            </p>
                            <div className="bg-amber-50 border border-amber-200 rounded-xl p-3.5 text-xs text-amber-900 flex items-start gap-2.5">
                                <i className="fa-solid fa-hourglass-half mt-0.5 text-amber-600 shrink-0"></i>
                                <span>
                                    Avoid refreshing or clicking submit multiple times while a request is still processing.
                                </span>
                            </div>
                        </>
                    )}
                </div>

                {/* Footer Actions */}
                <div className="px-6 py-4 bg-gray-50 border-t border-gray-100 flex items-center justify-end gap-2.5">
                    {!isOffline && (
                        <button
                            type="button"
                            onClick={() => setDismissedSlow(true)}
                            className="px-4 py-2.5 rounded-xl text-xs font-bold uppercase tracking-wider text-gray-600 hover:bg-gray-200 transition cursor-pointer"
                        >
                            Continue Anyway
                        </button>
                    )}
                    <button
                        type="button"
                        onClick={handleRetryCheck}
                        disabled={isRetrying}
                        className={`px-5 py-2.5 rounded-xl text-xs font-bold uppercase tracking-wider text-white shadow-sm transition flex items-center gap-2 cursor-pointer disabled:opacity-60 ${
                            isOffline
                                ? 'bg-[#1E6031] hover:bg-[#144823]'
                                : 'bg-amber-600 hover:bg-amber-700'
                        }`}
                    >
                        <i className={`fa-solid ${isRetrying ? 'fa-spinner fa-spin' : 'fa-rotate-right'}`}></i>
                        <span>{isRetrying ? 'Checking...' : 'Retry Connection'}</span>
                    </button>
                </div>
            </div>
        </div>
    );
}