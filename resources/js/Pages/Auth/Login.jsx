
import { useState, useEffect } from 'react';
import { Head, Link, useForm } from '@inertiajs/react';
import Swal from 'sweetalert2';
import LoginSkeleton from '@/Components/Skeletons/LoginSkeleton';

export default function Login({ status, canResetPassword }) {
    const [showPassword, setShowPassword] = useState(false);
    const [isLoading, setIsLoading] = useState(true);

   const { data, setData, post, processing, errors, reset } = useForm({
        login: '',
        password: '',
        remember: false,
    });

    useEffect(() => {
        if (!isLoading) return;
        const timer = setTimeout(() => setIsLoading(false), 450);
        return () => clearTimeout(timer);
    }, [isLoading]);

    // Clean URL after 1.5s delay so the logout notification triggers first
    useEffect(() => {
        if (window.location.search.includes('logout=')) {
            const timer = setTimeout(() => {
                const url = new URL(window.location.href);
                url.searchParams.delete('logout');
                window.history.replaceState(null, '', url.toString() || window.location.pathname);
            }, 1500);
            return () => clearTimeout(timer);
        }
    }, []);
    
  useEffect(() => {
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('logout') === 'success') {
            // Check the lock to ensure it only fires once per logout
            if (!sessionStorage.getItem('logout_toast_consumed')) {
                const Toast = Swal.mixin({
                    toast: true,
                    position: 'top-end',
                    showConfirmButton: false,
                    timer: 3000,
                    timerProgressBar: true
                });
                Toast.fire({
                    icon: 'success',
                    title: 'Successfully logged out'
                });
                
                sessionStorage.setItem('logout_toast_consumed', 'true');
                sessionStorage.removeItem('login_toast_consumed'); // Reset the opposite lock
            }
            
            // Instantly scrub the query parameter from the address bar
            window.history.replaceState(null, '', window.location.pathname);
        }
    }, []);

   const submit = (e) => {
        e.preventDefault();

        sessionStorage.setItem('show_post_login_skeleton', '1');

        post(route('login'), {
            onFinish: () => reset('password'),
            onError: (err) => {
                sessionStorage.removeItem('show_post_login_skeleton');

                // Instantly catch the error every single time the form fails
                if (err.email && err.email.includes('suspended')) {
                    Swal.fire({
                        title: 'Access Denied',
                        text: err.email,
                        icon: 'error',
                        confirmButtonColor: '#dc2626',
                        confirmButtonText: 'Understood'
                    });
                }
            }
        });
    };

    if (isLoading) {
        return <LoginSkeleton />;
    }

    return (
        <div className="min-h-screen w-screen flex flex-col lg:flex-row font-sans overflow-x-hidden bg-white">
            <Head title="Log In" />

            {/* Left Panel: Full-height Institutional Brand & Showcase */}
            <div className="w-full lg:w-1/2 min-h-[360px] lg:min-h-screen bg-gradient-to-br from-[#1E6031] via-[#1b552c] to-[#0f381c] p-8 sm:p-12 lg:p-16 text-white flex flex-col justify-between relative overflow-hidden">
                {/* Ambient Decorative Accents */}
                <div className="absolute -bottom-24 -right-24 w-96 h-96 rounded-full bg-[#009639]/30 blur-3xl pointer-events-none"></div>
                <div className="absolute top-1/4 -left-20 w-80 h-80 rounded-full bg-[#FFD700]/15 blur-3xl pointer-events-none"></div>

                {/* Brand Header */}
                <div className="relative z-10 flex items-center space-x-3.5">
                    <img 
                        src="/images/clsu-logo-white.png" 
                        alt="CLSU Logo" 
                        className="h-14 w-14 object-contain drop-shadow-md"
                    />
                    <div>
                        <p className="text-[10px] text-white/70 uppercase tracking-widest font-semibold">
                            Republic of the Philippines
                        </p>
                        <p className="text-sm sm:text-base font-bold tracking-wide leading-tight text-white">
                            Central Luzon State University
                        </p>
                        <p className="text-[11px] text-emerald-200/80 font-medium">
                            Science City of Muñoz, Nueva Ecija
                        </p>
                    </div>
                </div>

                {/* Hero Editorial Copy */}
                <div className="relative z-10 my-auto py-10 max-w-xl">
                    <div className="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-white/10 border border-[#FFD700]/30 backdrop-blur-sm mb-5">
                        <i className="fa-solid fa-comments text-[#FFD700] text-xs"></i>
                        <span className="text-[11px] font-bold uppercase tracking-widest text-[#FFD700]">
                            Official Client Satisfaction Portal
                        </span>
                    </div>
                    <h1 className="text-5xl sm:text-6xl lg:text-7xl font-black leading-none tracking-tight text-white drop-shadow-sm">
                        SieL <span className="text-[#FFD700]">Feedback</span>
                    </h1>
                    <h2 className="mt-4 text-base sm:text-lg lg:text-xl font-bold leading-snug text-emerald-100">
                        Central Luzon State University Feedback Management System
                    </h2>
                    <p className="mt-4 text-sm sm:text-base text-emerald-100/75 leading-relaxed font-normal">
                        Centralized platform for real-time service tracking, Citizen's Charter compliance evaluation, and automated feedback intelligence across university units.
                    </p>
                </div>

                {/* Left Panel Footer */}
                <div className="relative z-10 pt-6 border-t border-white/10 text-xs text-white/60 flex items-center justify-between">
                    <span>Central Luzon State University</span>
                    <span className="font-mono text-white/60">SieL Feedback v1.0</span>
                </div>
            </div>

           {/* Right Panel: Full-height Clean Form */}
            <div className="w-full lg:w-1/2 min-h-[calc(100vh-360px)] lg:min-h-screen flex flex-col justify-between p-8 sm:p-12 lg:p-16 bg-gray-50/50">
                <div className="w-full max-w-md mx-auto my-auto py-8 space-y-8">
                    <div>
                        <span className="inline-flex items-center gap-1.5 text-xs font-black tracking-wide text-[#1E6031] uppercase mb-1.5">
                            <i className="fa-solid fa-shield-halved text-[#009639]"></i>
                            SieL Feedback Admin Portal
                        </span>
                        <h3 className="text-2xl sm:text-3xl font-extrabold text-gray-900 tracking-tight">Log in to your account</h3>
                        <p className="text-sm text-gray-500 mt-2">
                            Enter your official credentials to access your SieL Feedback workspace.
                        </p>
                    </div>

                    {status && (
                        <div className="p-3.5 rounded-xl bg-emerald-50 border border-emerald-200 text-sm font-medium text-emerald-800 flex items-center gap-2.5">
                            <i className="fa-solid fa-circle-check text-emerald-600"></i>
                            <span>{status}</span>
                        </div>
                    )}

                    <form onSubmit={submit} className="space-y-5">
                        {/* Email or Username Input */}
                <div>
                    <label htmlFor="login" className="block text-sm font-medium text-gray-700">
                        Email or Username
                    </label>

                    <input
                        id="login"
                        type="text"
                        name="login"
                        value={data.login}
                        placeholder="e.g., juan@clsu.edu.ph or juan123"
                        className="mt-1 block w-full border-gray-300 focus:border-[#009639] focus:ring-[#009639] rounded-md shadow-sm placeholder-gray-400"
                        autoComplete="username"
                        autoFocus
                        required
                        onChange={(e) => setData('login', e.target.value)}
                    />

                    {errors.login && (
                        <p className="text-red-500 text-xs mt-1">{errors.login}</p>
                    )}
                </div>

                        {/* Password Input */}
                        <div>
                            <div className="flex items-center justify-between mb-1.5">
                                <label className="block text-xs font-bold uppercase tracking-wider text-gray-700">
                                    Password <span className="text-red-500">*</span>
                                </label>
                                {canResetPassword && (
                                    <Link
                                        href={route('password.request')}
                                        className="text-xs font-semibold text-[#1E6031] hover:text-[#009639] hover:underline"
                                    >
                                        Forgot password?
                                    </Link>
                                )}
                            </div>
                            <div className="relative rounded-lg shadow-xs">
                                <div className="absolute inset-y-0 left-0 pl-3.5 flex items-center pointer-events-none text-gray-400">
                                    <i className="fa-solid fa-lock text-sm"></i>
                                </div>
                                <input
                                    id="password"
                                    type={showPassword ? 'text' : 'password'}
                                    name="password"
                                    value={data.password}
                                    autoComplete="current-password"
                                    placeholder="Enter your password"
                                    onChange={(e) => setData('password', e.target.value)}
                                    className={`block w-full pl-10 pr-11 py-3 text-sm rounded-lg border bg-white transition ${
                                        errors.password 
                                            ? 'border-red-400 focus:ring-red-200 focus:border-red-500' 
                                            : 'border-gray-300 focus:ring-2 focus:ring-[#009639]/20 focus:border-[#009639]'
                                    }`}
                                    required
                                />
                                <button
                                    type="button"
                                    onClick={() => setShowPassword(!showPassword)}
                                    className="absolute inset-y-0 right-0 pr-3.5 flex items-center text-gray-400 hover:text-gray-600 focus:outline-none"
                                >
                                    <i className={`fa-solid ${showPassword ? 'fa-eye-slash' : 'fa-eye'} text-sm`}></i>
                                </button>
                            </div>
                            {errors.password && (
                                <p className="text-red-600 text-xs mt-1.5 font-semibold flex items-center gap-1">
                                    <i className="fa-solid fa-circle-exclamation"></i>
                                    {errors.password}
                                </p>
                            )}
                        </div>

                        {/* Remember Me */}
                        <div className="flex items-center justify-between pt-1">
                            <label className="flex items-center cursor-pointer select-none">
                                <input
                                    type="checkbox"
                                    name="remember"
                                    checked={data.remember}
                                    onChange={(e) => setData('remember', e.target.checked)}
                                    className="h-4 w-4 rounded border-gray-300 text-[#009639] focus:ring-[#009639] cursor-pointer"
                                />
                                <span className="ml-2.5 text-xs font-medium text-gray-600">Keep me logged in on this browser</span>
                            </label>
                        </div>

                        {/* Submit Button */}
                        <div className="pt-2">
                            <button
                                type="submit"
                                disabled={processing}
                                className="w-full py-3.5 px-4 bg-[#009639] hover:bg-[#1E6031] text-white rounded-lg font-bold text-sm shadow-md hover:shadow-lg transition-all active:scale-[0.99] disabled:opacity-50 flex items-center justify-center gap-2"
                            >
                                {processing ? (
                                    <>
                                        <i className="fa-solid fa-circle-notch fa-spin text-sm"></i>
                                        <span>Authenticating...</span>
                                    </>
                                ) : (
                                    <>
                                        <span>Log In </span>
                                        <i className="fa-solid fa-arrow-right text-xs"></i>
                                    </>
                                )}
                            </button>
                        </div>
                    </form>

                    </div>

                {/* Right Panel Footer */}
                <div className="w-full pt-6 border-t border-gray-200 text-xs text-gray-400 flex items-center justify-center text-center">
                    <span>&copy; {new Date().getFullYear()} SieL Feedback &bull; Central Luzon State University</span>
                </div>
            </div>
        </div>
    );
}