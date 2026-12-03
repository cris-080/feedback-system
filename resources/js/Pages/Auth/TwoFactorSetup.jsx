import { useState } from 'react';
import { Head, router, useForm } from '@inertiajs/react';

export default function TwoFactorSetup({ email, role, qrCodeSvg, secretKey, recoveryCodes }) {
    const [copiedCodes, setCopiedCodes] = useState(false);
    const [copiedKey, setCopiedKey] = useState(false);
    const [completing, setCompleting] = useState(false);

    const { data, setData, post, processing, errors } = useForm({
        code: '',
    });

    const submitConfirm = (e) => {
        e.preventDefault();
        post(route('two-factor.setup.confirm'));
    };

    const handleCopySecret = () => {
        if (!secretKey) return;
        navigator.clipboard.writeText(secretKey);
        setCopiedKey(true);
        setTimeout(() => setCopiedKey(false), 2000);
    };

    const handleCopyCodes = () => {
        if (!recoveryCodes) return;
        navigator.clipboard.writeText(recoveryCodes.join('\n'));
        setCopiedCodes(true);
        setTimeout(() => setCopiedCodes(false), 2500);
    };

    const handleDownloadCodes = () => {
        if (!recoveryCodes) return;
        const content = [
            'SieL Feedback (CLSU) - Two-Factor Recovery Codes',
            `Account: ${email}`,
            `Generated: ${new Date().toLocaleString()}`,
            '',
            'Keep these codes in a safe place. Each code can only be used once:',
            ...recoveryCodes,
        ].join('\n');

        const blob = new Blob([content], { type: 'text/plain;charset=utf-8' });
        const url = URL.createObjectURL(blob);
        const a = document.createElement('a');
        a.href = url;
        a.download = 'siel-feedback-2fa-recovery-codes.txt';
        a.click();
        URL.revokeObjectURL(url);
    };

    const handleContinueToDashboard = () => {
        setCompleting(true);
        sessionStorage.setItem('show_post_login_skeleton', '1');
        router.post(route('two-factor.setup.complete'), {}, {
            onError: () => {
                setCompleting(false);
                sessionStorage.removeItem('show_post_login_skeleton');
            },
        });
    };

    const handleCancel = () => {
        router.post(route('two-factor.cancel'));
    };

    return (
        <div className="min-h-screen w-screen flex flex-col lg:flex-row font-sans overflow-x-hidden bg-gray-50">
            <Head title="Setup Google Authenticator - SieL Feedback" />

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
                    <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-white/10 border border-[#FFD700]/30 text-[11px] font-bold uppercase tracking-widest text-[#FFD700]">
                        <i className="fa-solid fa-lock"></i>
                        Required for {role}
                    </div>
                    <h2 className="text-3xl font-extrabold tracking-tight text-white leading-tight">
                        Protect Your Administrative Account
                    </h2>
                    <p className="text-sm text-white/80 leading-relaxed">
                        Google Authenticator is required for {role} accounts to protect institutional analytics and confidential feedback records.
                    </p>
                </div>

                <div className="relative z-10 pt-6 border-t border-white/10 text-xs text-white/60 flex items-center justify-between">
                    <span>Central Luzon State University</span>
                    <span className="font-mono text-white/60">SieL Feedback v1.0</span>
                </div>
            </div>

            {/* Right Setup Panel */}
            <div className="w-full lg:w-1/2 min-h-[calc(100vh-320px)] lg:min-h-screen flex flex-col justify-between p-8 sm:p-12 lg:p-16">
                <div className="w-full max-w-md mx-auto my-auto py-4">
                    <div className="bg-white p-7 sm:p-9 rounded-2xl shadow-xl shadow-gray-200/60 border border-gray-100">
                        {!recoveryCodes ? (
                            <>
                                <div className="mb-5">
                                    <h3 className="text-xl font-bold text-gray-900">
                                        Link Google Authenticator
                                    </h3>
                                    <p className="text-xs text-gray-500 mt-1 leading-relaxed">
                                        1. Open Google Authenticator on your phone and scan this QR code (or enter the setup key manually). 2. Enter the 6-digit code below to activate.
                                    </p>
                                </div>

                                <div className="flex flex-col items-center bg-gray-50 border border-gray-200 rounded-xl p-4 mb-5">
                                    {qrCodeSvg && (
                                        <div
                                            className="bg-white p-2 rounded-lg shadow-xs"
                                            dangerouslySetInnerHTML={{ __html: qrCodeSvg }}
                                        />
                                    )}
                                    {secretKey && (
                                        <div className="mt-3 w-full text-center">
                                            <p className="text-[10px] uppercase tracking-wider font-bold text-gray-500 mb-1">
                                                Manual Setup Key
                                            </p>
                                            <div className="flex items-center justify-center gap-2">
                                                <code className="px-2.5 py-1 bg-white border border-gray-200 rounded text-xs font-mono font-bold text-gray-800 select-all">
                                                    {secretKey}
                                                </code>
                                                <button
                                                    type="button"
                                                    onClick={handleCopySecret}
                                                    className="px-2 py-1 text-xs font-semibold text-[#1E6031] hover:bg-emerald-50 rounded"
                                                >
                                                    {copiedKey ? 'Copied!' : 'Copy'}
                                                </button>
                                            </div>
                                        </div>
                                    )}
                                </div>

                                <form onSubmit={submitConfirm} className="space-y-4">
                                    <div>
                                        <label htmlFor="code" className="block text-xs font-bold uppercase tracking-wider text-gray-700 mb-1.5">
                                            Confirm 6-Digit Code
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
                                            className="block w-full text-center tracking-[0.5em] text-2xl font-mono font-bold py-2.5 px-4 rounded-xl border-gray-300 focus:border-[#009639] focus:ring-[#009639]"
                                            required
                                        />
                                        {errors.code && (
                                            <p className="text-red-600 text-xs mt-1.5 font-semibold">{errors.code}</p>
                                        )}
                                    </div>

                                    <button
                                        type="submit"
                                        disabled={processing}
                                        className="w-full py-3 px-4 bg-[#009639] hover:bg-[#1E6031] text-white rounded-xl font-bold text-sm shadow-md transition disabled:opacity-50"
                                    >
                                        {processing ? 'Activating...' : 'Confirm & Activate 2FA'}
                                    </button>
                                </form>

                                <div className="mt-5 pt-4 border-t border-gray-100 text-center">
                                    <button
                                        type="button"
                                        onClick={handleCancel}
                                        className="text-xs font-semibold text-gray-500 hover:text-gray-700"
                                    >
                                        <i className="fa-solid fa-arrow-left mr-1.5"></i>
                                        Cancel and Return to Log In
                                    </button>
                                </div>
                            </>
                        ) : (
                            <>
                                <div className="mb-4">
                                    <div className="w-11 h-11 rounded-xl bg-emerald-100 text-emerald-700 flex items-center justify-center text-lg mb-3">
                                        <i className="fa-solid fa-circle-check"></i>
                                    </div>
                                    <h3 className="text-xl font-bold text-gray-900">
                                        Save Your One-Time Recovery Codes
                                    </h3>
                                    <p className="text-xs text-gray-600 mt-1 leading-relaxed">
                                        Store these 8 single-use codes safely. If you ever lose your phone, you can use one to sign in. <strong>They will not be shown again.</strong>
                                    </p>
                                </div>

                                <div className="grid grid-cols-2 gap-2 bg-gray-50 border border-gray-200 rounded-xl p-4 font-mono text-sm font-bold text-gray-800 text-center mb-4">
                                    {recoveryCodes.map((code) => (
                                        <div key={code} className="bg-white py-1.5 px-2 rounded border border-gray-200 select-all">
                                            {code}
                                        </div>
                                    ))}
                                </div>

                                <div className="flex gap-2 mb-5">
                                    <button
                                        type="button"
                                        onClick={handleCopyCodes}
                                        className="flex-1 py-2 px-3 border border-gray-300 rounded-lg text-xs font-bold text-gray-700 hover:bg-gray-50"
                                    >
                                        <i className="fa-regular fa-copy mr-1.5"></i>
                                        {copiedCodes ? 'Copied!' : 'Copy Codes'}
                                    </button>
                                    <button
                                        type="button"
                                        onClick={handleDownloadCodes}
                                        className="flex-1 py-2 px-3 border border-gray-300 rounded-lg text-xs font-bold text-gray-700 hover:bg-gray-50"
                                    >
                                        <i className="fa-solid fa-download mr-1.5"></i>
                                        Download .txt
                                    </button>
                                </div>

                                <button
                                    type="button"
                                    onClick={handleContinueToDashboard}
                                    disabled={completing}
                                    className="w-full py-3.5 px-4 bg-[#009639] hover:bg-[#1E6031] text-white rounded-xl font-bold text-sm shadow-md transition disabled:opacity-50"
                                >
                                    {completing ? 'Opening Dashboard...' : 'I Saved My Codes — Continue to Dashboard'}
                                </button>
                            </>
                        )}
                    </div>
                </div>

                <div className="w-full pt-6 border-t border-gray-200 text-xs text-gray-400 flex items-center justify-center text-center">
                    <span>&copy; {new Date().getFullYear()} SieL Feedback &bull; Central Luzon State University</span>
                </div>
            </div>
        </div>
    );
}