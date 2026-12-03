import { useState } from 'react';
import { Head, router, useForm } from '@inertiajs/react';

export default function TwoFactorChallenge({ email, remainingRecoveryCodes }) {
    const [useRecovery, setUseRecovery] = useState(false);

    const { data, setData, post, processing, errors, clearErrors } = useForm({
        use_recovery: false,
        code: '',
        recovery_code: '',
    });

    const toggleMode = () => {
        const nextMode = !useRecovery;
        setUseRecovery(nextMode);
        clearErrors();
        setData({
            use_recovery: nextMode,
            code: '',
            recovery_code: '',
        });
    };

    const submit = (e) => {
        e.preventDefault();
        sessionStorage.setItem('show_post_login_skeleton', '1');
        post(route('two-factor.challenge.verify'), {
            onError: () => {
                sessionStorage.removeItem('show_post_login_skeleton');
            },
        });
    };

    const handleCancel = () => {
        router.post(route('two-factor.cancel'));
    };

    return (
        <div className="min-h-screen w-screen flex flex-col lg:flex-row font-sans overflow-x-hidden bg-gray-50">
            <Head title="Two-Factor Verification - SieL Feedback" />

            {/* Left Branding Panel */}
            <div className="w-full lg:w-1/2 min-h-[320px] lg:min-h-screen bg-gradient-to-br from-[#1E6031] via-[#1b552c] to-[#0f381c] p-8 sm:p-12 lg:p-16 text-white flex flex-col justify-between relative overflow-hidden">
                <div className="absolute -bottom-24 -right-24 w-96 h-96 rounded-full bg-[#009639]/30 blur-3xl pointer-events-none"></div>
                <div className="absolute top-1/4 -left-20 w-80 h-80 rounded-full bg-[#FFD700]/15 blur-3xl pointer-events-none"></div>

                <div className="relative z-10 flex items-center space-x-3.5">
                    <img
                        src="/images/clsu-logo-white.png"
                        alt="CLSU Logo"
                        className="h-14 w-14 object-contain drop-shadow-md"
                    />
                    <div>
                        <h1 className="text-2xl font-black tracking-tight leading-none text-white">
                            SieL <span className="text-[#FFD700]">Feedback</span>
                        </h1>
                        <p className="text-[11px] text-white/70 uppercase tracking-widest font-medium">
                            Feedback Management System
                        </p>
                    </div>
                </div>

                <div className="relative z-10 my-auto max-w-md space-y-5 py-8">
                    <div className="w-16 h-16 rounded-2xl bg-white/10 border border-white/20 flex items-center justify-center text-[#FFD700] text-2xl shadow-inner">
                        <i className="fa-solid fa-shield-halved"></i>
                    </div>
                    <h2 className="text-3xl font-extrabold tracking-tight text-white leading-tight">
                        Two-Factor Authentication
                    </h2>
                    <p className="text-sm text-white/80 leading-relaxed">
                        Open your Google Authenticator app and enter the 6-digit verification code linked to <span className="font-semibold text-[#FFD700]">{email}</span>.
                    </p>
                </div>

                <div className="relative z-10 pt-6 border-t border-white/10 text-xs text-white/60 flex items-center justify-between">
                    <span>Central Luzon State University</span>
                    <span className="font-mono text-white/60">SieL Feedback v1.0</span>
                </div>
            </div>

            {/* Right Verification Panel */}
            <div className="w-full lg:w-1/2 min-h-[calc(100vh-320px)] lg:min-h-screen flex flex-col justify-between p-8 sm:p-12 lg:p-16">
                <div className="w-full max-w-md mx-auto my-auto py-6">
                    <div className="bg-white p-8 sm:p-10 rounded-2xl shadow-xl shadow-gray-200/60 border border-gray-100">
                        <div className="mb-6">
                            <div className="w-12 h-12 rounded-xl bg-[#1E6031]/10 text-[#1E6031] flex items-center justify-center text-xl mb-4">
                                <i className={`fa-solid ${useRecovery ? 'fa-key' : 'fa-mobile-screen-button'}`}></i>
                            </div>
                            <h3 className="text-2xl font-bold text-gray-900">
                                {useRecovery ? 'Use a Recovery Code' : 'Enter Authenticator Code'}
                            </h3>
                            <p className="text-sm text-gray-500 mt-1.5 leading-relaxed">
                                {useRecovery
                                    ? `Enter one of your unused recovery codes (${remainingRecoveryCodes} remaining). Each code can only be used once.`
                                    : 'Enter the 6-digit code displayed in your Google Authenticator app.'}
                            </p>
                        </div>

                        <form onSubmit={submit} className="space-y-5">
                            {!useRecovery ? (
                                <div>
                                    <label htmlFor="code" className="block text-xs font-bold uppercase tracking-wider text-gray-700 mb-2">
                                        6-Digit Code
                                    </label>
                                    <input
                                        id="code"
                                        type="text"
                                        inputMode="numeric"
                                        autoComplete="one-time-code"
                                        maxLength={6}
                                        autoFocus
                                        placeholder="000000"
                                        value={data.code}
                                        onChange={(e) => setData('code', e.target.value.replace(/\D/g, '').slice(0, 6))}
                                        className="block w-full text-center tracking-[0.5em] text-2xl font-mono font-bold py-3 px-4 rounded-xl border-gray-300 focus:border-[#009639] focus:ring-[#009639]"
                                        required
                                    />
                                    {errors.code && (
                                        <p className="text-red-600 text-xs mt-2 font-semibold">{errors.code}</p>
                                    )}
                                </div>
                            ) : (
                                <div>
                                    <label htmlFor="recovery_code" className="block text-xs font-bold uppercase tracking-wider text-gray-700 mb-2">
                                        Recovery Code
                                    </label>
                                    <input
                                        id="recovery_code"
                                        type="text"
                                        autoFocus
                                        placeholder="XXXX-XXXX"
                                        value={data.recovery_code}
                                        onChange={(e) => setData('recovery_code', e.target.value.toUpperCase())}
                                        className="block w-full text-center tracking-widest text-lg font-mono font-bold py-3 px-4 rounded-xl border-gray-300 focus:border-[#009639] focus:ring-[#009639]"
                                        required
                                    />
                                    {errors.recovery_code && (
                                        <p className="text-red-600 text-xs mt-2 font-semibold">{errors.recovery_code}</p>
                                    )}
                                </div>
                            )}

                            <button
                                type="submit"
                                disabled={processing}
                                className="w-full py-3.5 px-4 bg-[#009639] hover:bg-[#1E6031] text-white rounded-xl font-bold text-sm shadow-md transition disabled:opacity-50 flex items-center justify-center gap-2"
                            >
                                {processing ? (
                                    <>
                                        <i className="fa-solid fa-circle-notch fa-spin"></i>
                                        <span>Verifying...</span>
                                    </>
                                ) : (
                                    <>
                                        <span>Verify & Log In</span>
                                        <i className="fa-solid fa-arrow-right text-xs"></i>
                                    </>
                                )}
                            </button>
                        </form>

                        <div className="mt-6 pt-5 border-t border-gray-100 flex flex-col gap-3 text-center">
                            <button
                                type="button"
                                onClick={toggleMode}
                                className="text-xs font-bold text-[#1E6031] hover:text-[#009639] hover:underline"
                            >
                                {useRecovery
                                    ? 'Use Google Authenticator 6-digit code instead'
                                    : 'Lost your phone? Use a recovery code'}
                            </button>

                            <button
                                type="button"
                                onClick={handleCancel}
                                className="text-xs font-semibold text-gray-500 hover:text-gray-700"
                            >
                                <i className="fa-solid fa-arrow-left mr-1.5"></i>
                                Back to Log In
                            </button>
                        </div>
                    </div>
                </div>

                <div className="w-full pt-6 border-t border-gray-200 text-xs text-gray-400 flex items-center justify-center text-center">
                    <span>&copy; {new Date().getFullYear()} SieL Feedback &bull; Central Luzon State University</span>
                </div>
            </div>
        </div>
    );
}