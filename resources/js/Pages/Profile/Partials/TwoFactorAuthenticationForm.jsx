import { useState } from 'react';
import { router, useForm } from '@inertiajs/react';

export default function TwoFactorAuthenticationForm({ twoFactor, className = '' }) {
    const [showRegenerateForm, setShowRegenerateForm] = useState(false);
    const [showDisableForm, setShowDisableForm] = useState(false);
    const [copiedCodes, setCopiedCodes] = useState(false);

    const confirmForm = useForm({ code: '' });
    const passwordForm = useForm({ password: '' });

    const handleEnable = () => {
        router.post(route('profile.two-factor.enable'), {}, { preserveScroll: true });
    };

    const handleConfirm = (e) => {
        e.preventDefault();
        confirmForm.post(route('profile.two-factor.confirm'), {
            preserveScroll: true,
            onSuccess: () => confirmForm.reset(),
        });
    };

    const handleCancelPending = () => {
        router.delete(route('profile.two-factor.disable'), { preserveScroll: true });
    };

    const handleRegenerate = (e) => {
        e.preventDefault();
        passwordForm.post(route('profile.two-factor.recovery-codes'), {
            preserveScroll: true,
            onSuccess: () => {
                passwordForm.reset();
                setShowRegenerateForm(false);
            },
        });
    };

    const handleDisable = (e) => {
        e.preventDefault();
        passwordForm.delete(route('profile.two-factor.disable'), {
            preserveScroll: true,
            onSuccess: () => {
                passwordForm.reset();
                setShowDisableForm(false);
            },
        });
    };

    const handleCopyCodes = () => {
        if (!twoFactor?.recoveryCodes) return;
        navigator.clipboard.writeText(twoFactor.recoveryCodes.join('\n'));
        setCopiedCodes(true);
        setTimeout(() => setCopiedCodes(false), 2500);
    };

    return (
        <section className={className}>
            <header>
                <div className="flex items-center gap-2.5">
                    <h2 className="text-lg font-medium text-gray-900">
                        Two-Factor Authentication (Google Authenticator)
                    </h2>
                    {twoFactor?.enabled ? (
                        <span className="px-2.5 py-0.5 text-xs font-bold rounded-full bg-emerald-100 text-emerald-800">
                            Enabled
                        </span>
                    ) : (
                        <span className="px-2.5 py-0.5 text-xs font-bold rounded-full bg-gray-100 text-gray-600">
                            Disabled
                        </span>
                    )}
                </div>
                <p className="mt-1 text-sm text-gray-600">
                    Add an extra layer of security to your account using a 6-digit code from Google Authenticator.
                    {twoFactor?.required && ' (Required for your administrative role.)'}
                </p>
            </header>

            {/* Newly Generated Recovery Codes Banner */}
            {twoFactor?.recoveryCodes && (
                <div className="mt-5 p-4 rounded-xl bg-amber-50 border border-amber-200 space-y-3">
                    <p className="text-xs font-bold text-amber-900">
                        Save these one-time recovery codes now — they will not be displayed again:
                    </p>
                    <div className="grid grid-cols-2 sm:grid-cols-4 gap-2 font-mono text-xs font-bold text-gray-800 text-center">
                        {twoFactor.recoveryCodes.map((code) => (
                            <div key={code} className="bg-white py-1.5 px-2 rounded border border-amber-200 select-all">
                                {code}
                            </div>
                        ))}
                    </div>
                    <button
                        type="button"
                        onClick={handleCopyCodes}
                        className="px-3 py-1.5 bg-white border border-amber-300 rounded-md text-xs font-bold text-amber-900 hover:bg-amber-100"
                    >
                        {copiedCodes ? 'Copied!' : 'Copy All Codes'}
                    </button>
                </div>
            )}

            {/* State 1: Not Enabled & Not Pending */}
            {!twoFactor?.enabled && !twoFactor?.pending && (
                <div className="mt-5">
                    <button
                        type="button"
                        onClick={handleEnable}
                        className="px-4 py-2 bg-[#009639] hover:bg-[#1E6031] text-white text-xs font-bold uppercase tracking-wider rounded-md shadow-xs transition"
                    >
                        Enable Google Authenticator
                    </button>
                </div>
            )}

            {/* State 2: Pending QR Confirmation */}
            {twoFactor?.pending && (
                <div className="mt-5 p-5 bg-gray-50 border border-gray-200 rounded-xl space-y-4 max-w-md">
                    <p className="text-xs text-gray-700 font-medium">
                        Scan this QR code with Google Authenticator and enter the 6-digit code below to finish setup:
                    </p>
                    {twoFactor.qrCodeSvg && (
                        <div
                            className="inline-block bg-white p-2 rounded-lg border border-gray-200"
                            dangerouslySetInnerHTML={{ __html: twoFactor.qrCodeSvg }}
                        />
                    )}
                    {twoFactor.secretKey && (
                        <p className="text-xs text-gray-600">
                            Manual key: <code className="font-mono font-bold text-gray-900 select-all">{twoFactor.secretKey}</code>
                        </p>
                    )}

                    <form onSubmit={handleConfirm} className="flex flex-col sm:flex-row gap-2">
                        <input
                            type="text"
                            inputMode="numeric"
                            maxLength={6}
                            placeholder="6-digit code"
                            value={confirmForm.data.code}
                            onChange={(e) => confirmForm.setData('code', e.target.value.replace(/\D/g, '').slice(0, 6))}
                            className="border-gray-300 rounded-md text-sm font-mono tracking-widest focus:border-[#009639] focus:ring-[#009639]"
                            required
                        />
                        <button
                            type="submit"
                            disabled={confirmForm.processing}
                            className="px-4 py-2 bg-[#009639] hover:bg-[#1E6031] text-white text-xs font-bold uppercase rounded-md"
                        >
                            Confirm
                        </button>
                        <button
                            type="button"
                            onClick={handleCancelPending}
                            className="px-3 py-2 bg-gray-200 hover:bg-gray-300 text-gray-700 text-xs font-bold uppercase rounded-md"
                        >
                            Cancel
                        </button>
                    </form>
                    {confirmForm.errors.code && (
                        <p className="text-xs text-red-600 font-semibold">{confirmForm.errors.code}</p>
                    )}
                </div>
            )}

            {/* State 3: Enabled */}
            {twoFactor?.enabled && (
                <div className="mt-5 space-y-4">
                    <p className="text-xs text-gray-600">
                        Unused recovery codes remaining: <strong>{twoFactor.remainingRecoveryCodes}</strong>
                    </p>

                    <div className="flex flex-wrap gap-3">
                        <button
                            type="button"
                            onClick={() => {
                                setShowRegenerateForm((prev) => !prev);
                                setShowDisableForm(false);
                                passwordForm.reset();
                                passwordForm.clearErrors();
                            }}
                            className="px-4 py-2 bg-gray-800 hover:bg-gray-900 text-white text-xs font-bold uppercase tracking-wider rounded-md"
                        >
                            Regenerate Recovery Codes
                        </button>

                        {!twoFactor.required && (
                            <button
                                type="button"
                                onClick={() => {
                                    setShowDisableForm((prev) => !prev);
                                    setShowRegenerateForm(false);
                                    passwordForm.reset();
                                    passwordForm.clearErrors();
                                }}
                                className="px-4 py-2 bg-red-600 hover:bg-red-700 text-white text-xs font-bold uppercase tracking-wider rounded-md"
                            >
                                Disable 2FA
                            </button>
                        )}
                    </div>

                    {(showRegenerateForm || showDisableForm) && (
                        <form
                            onSubmit={showRegenerateForm ? handleRegenerate : handleDisable}
                            className="p-4 bg-gray-50 border border-gray-200 rounded-lg max-w-md space-y-3"
                        >
                            <label className="block text-xs font-bold text-gray-700">
                                Confirm your current password to {showRegenerateForm ? 'regenerate recovery codes' : 'disable 2FA'}:
                            </label>
                            <input
                                type="password"
                                value={passwordForm.data.password}
                                onChange={(e) => passwordForm.setData('password', e.target.value)}
                                placeholder="Current password"
                                className="w-full border-gray-300 rounded-md text-sm focus:border-[#009639] focus:ring-[#009639]"
                                required
                            />
                            {passwordForm.errors.password && (
                                <p className="text-xs text-red-600 font-semibold">{passwordForm.errors.password}</p>
                            )}
                            <div className="flex gap-2">
                                <button
                                    type="submit"
                                    disabled={passwordForm.processing}
                                    className={`px-4 py-2 text-xs font-bold text-white rounded-md ${
                                        showDisableForm ? 'bg-red-600 hover:bg-red-700' : 'bg-[#009639] hover:bg-[#1E6031]'
                                    }`}
                                >
                                    {showRegenerateForm ? 'Generate New Codes' : 'Confirm Disable'}
                                </button>
                                <button
                                    type="button"
                                    onClick={() => {
                                        setShowRegenerateForm(false);
                                        setShowDisableForm(false);
                                    }}
                                    className="px-3 py-2 text-xs font-semibold text-gray-600 hover:bg-gray-200 rounded-md"
                                >
                                    Cancel
                                </button>
                            </div>
                        </form>
                    )}
                </div>
            )}
        </section>
    );
}