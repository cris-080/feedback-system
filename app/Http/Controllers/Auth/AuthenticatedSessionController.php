<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Http\Requests\Auth\LoginRequest;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;
use Illuminate\Validation\ValidationException;
use Inertia\Inertia;
use Inertia\Response;
use App\Models\Account;
use App\Models\AuditLog;
use Symfony\Component\HttpFoundation\Response as SymfonyResponse;

class AuthenticatedSessionController extends Controller
{
   /**
     * Display the login view.
     */
    public function create(): Response|RedirectResponse
    {
        if (Auth::check()) {
            $role = strtolower(trim(Auth::user()->role ?? ''));

            if ($role === 'superadmin') {
                return redirect()->route('superadmin.dashboard');
            }

            if (in_array($role, ['feedback committee', 'feedbackcommittee'])) {
                return redirect()->route('feedback_committee.dashboard');
            }

            return redirect()->route('focalperson.dashboard');
        }

        return Inertia::render('Auth/Login', [
            'canResetPassword' => Route::has('password.request'),
            'status' => session('status'),
        ]);
    }

    /**
     * Handle an incoming authentication request.
     */
    public function store(LoginRequest $request): SymfonyResponse
    {
        $request->authenticate();

        $user = $request->user();

        // --- ACCOUNT SUSPENSION CHECK ---
        if ($user->status === 'Suspended') {
            $reason = $user->suspension_reason ?? 'Please contact the SuperAdmin.';

            Auth::guard('web')->logout();

            $request->session()->invalidate();
            $request->session()->regenerateToken();

            throw ValidationException::withMessages([
                'email' => "This account has been suspended. Reason: {$reason}",
            ]);
        }

        // --- TWO-FACTOR AUTHENTICATION GATE ---
        if ($user->hasTwoFactorEnabled() || $user->requiresTwoFactor()) {
            $remember = $request->boolean('remember');
            $mode = $user->hasTwoFactorEnabled() ? 'challenge' : 'setup';

            Auth::guard('web')->logout();
            $request->session()->regenerate();

            $request->session()->put('two_factor.login', [
                'id'         => $user->user_id,
                'remember'   => $remember,
                'mode'       => $mode,
                'confirmed'  => false,
                'expires_at' => now()->addMinutes($mode === 'setup' ? 15 : 10)->timestamp,
            ]);

            return redirect()->route($mode === 'challenge' ? 'two-factor.challenge' : 'two-factor.setup');
        }

        return self::finalizeLogin($request, $user, $request->boolean('remember'), false);
    }

    /**
     * Complete login, log audit entry, and perform full reload so Ziggy admin routes load.
     */
    public static function finalizeLogin(Request $request, Account $user, bool $remember = false, bool $authenticate = true): SymfonyResponse
    {
        if ($authenticate) {
            Auth::guard('web')->login($user, $remember);
        }

        $request->session()->regenerate();

        AuditLog::logAction('Logged In', 'Authentication', 'User successfully logged into the system.');

        $role = strtolower(trim($user->role ?? ''));

        $fallbackUrl = match ($role) {
            'superadmin' => route('superadmin.dashboard'),
            'feedback committee', 'feedbackcommittee' => route('feedback_committee.dashboard'),
            default => route('focalperson.dashboard'),
        };

        $intendedUrl = session()->pull('url.intended');
        $allowedPrefix = '/' . explode('/', trim((string) parse_url($fallbackUrl, PHP_URL_PATH), '/'))[0];
        $intendedPath = (string) parse_url((string) $intendedUrl, PHP_URL_PATH);

        $targetUrl = ($intendedUrl && ($intendedPath === $allowedPrefix || str_starts_with($intendedPath, $allowedPrefix . '/')))
            ? $intendedUrl
            : $fallbackUrl;

        $request->session()->flash('login_success', true);

        // Forces full browser reload so Blade switches from @routes('public') to @routes('admin')
        return Inertia::location($targetUrl);
    }

    
    /**
     * Destroy an authenticated session.
     */
   public function destroy(Request $request): SymfonyResponse
    {
        if (Auth::check()) {
            AuditLog::logAction('Logged Out', 'Authentication', 'User securely logged out.');
        }

        Auth::guard('web')->logout();

        $request->session()->invalidate();

        // Send a hidden flash message to trigger the logout popup
        $request->session()->flash('logout_success', true);

        // Inertia::location forces a hard browser reload, wiping the SPA memory cache
        return Inertia::location('/login');
    }
}