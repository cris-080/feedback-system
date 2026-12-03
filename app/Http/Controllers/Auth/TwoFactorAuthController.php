<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\Account;
use App\Models\AuditLog;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Validation\ValidationException;
use Inertia\Inertia;
use Inertia\Response;
use Symfony\Component\HttpFoundation\Response as SymfonyResponse;

class TwoFactorAuthController extends Controller
{
    /**
     * Resolve the pending pre-login account from session if valid and unexpired.
     */
    private function resolvePendingLogin(Request $request, array $allowedModes): ?array
    {
        $pending = $request->session()->get('two_factor.login');

        if (
            !is_array($pending)
            || empty($pending['id'])
            || empty($pending['expires_at'])
            || now()->timestamp > (int) $pending['expires_at']
            || !in_array($pending['mode'] ?? '', $allowedModes, true)
        ) {
            $request->session()->forget('two_factor.login');
            return null;
        }

        $user = Account::find($pending['id']);
        if (!$user || $user->status === 'Suspended') {
            $request->session()->forget('two_factor.login');
            return null;
        }

        return ['pending' => $pending, 'user' => $user];
    }

    /**
     * Display the 6-digit authenticator / recovery code challenge page.
     */
    public function showChallenge(Request $request): Response|RedirectResponse
    {
        $resolved = $this->resolvePendingLogin($request, ['challenge']);
        if (!$resolved) {
            return redirect()->route('login')->with('status', 'Your verification session expired. Please log in again.');
        }

        $user = $resolved['user'];

        return Inertia::render('Auth/TwoFactorChallenge', [
            'email' => $user->email,
            'remainingRecoveryCodes' => $user->getRemainingRecoveryCodesCount(),
        ]);
    }

    /**
     * Verify a 6-digit Google Authenticator code or one-time recovery code.
     */
    public function verifyChallenge(Request $request): SymfonyResponse
    {
        $resolved = $this->resolvePendingLogin($request, ['challenge']);
        if (!$resolved) {
            return redirect()->route('login')->with('status', 'Your verification session expired. Please log in again.');
        }

        /** @var Account $user */
        $user = $resolved['user'];
        $pending = $resolved['pending'];

        $throttleKey = 'two-factor-challenge|' . $user->user_id . '|' . $request->ip();
        if (RateLimiter::tooManyAttempts($throttleKey, 5)) {
            $seconds = RateLimiter::availableIn($throttleKey);
            throw ValidationException::withMessages([
                'code' => "Too many verification attempts. Please try again in {$seconds} seconds.",
            ]);
        }

        $useRecovery = $request->boolean('use_recovery');

        if ($useRecovery) {
            $request->validate([
                'recovery_code' => ['required', 'string'],
            ]);

            if (!$user->consumeRecoveryCode($request->input('recovery_code'))) {
                RateLimiter::hit($throttleKey, 60);
                throw ValidationException::withMessages([
                    'recovery_code' => 'The provided recovery code is invalid or has already been used.',
                ]);
            }
        } else {
            $request->validate([
                'code' => ['required', 'string'],
            ]);

            if (!$user->verifyTwoFactorCode($request->input('code'))) {
                RateLimiter::hit($throttleKey, 60);
                throw ValidationException::withMessages([
                    'code' => 'The provided 6-digit authentication code is invalid or expired.',
                ]);
            }
        }

        RateLimiter::clear($throttleKey);
        $request->session()->forget('two_factor.login');

        return AuthenticatedSessionController::finalizeLogin(
            $request,
            $user,
            (bool) ($pending['remember'] ?? false),
            true
        );
    }

    /**
     * Display the mandatory first-login 2FA setup page (SuperAdmin / Feedback Committee).
     */
    public function showSetup(Request $request): Response|RedirectResponse
    {
        $resolved = $this->resolvePendingLogin($request, ['setup']);
        if (!$resolved) {
            return redirect()->route('login')->with('status', 'Your setup session expired. Please log in again.');
        }

        /** @var Account $user */
        $user = $resolved['user'];
        $pending = $resolved['pending'];

        if (!empty($pending['confirmed']) && !empty($pending['recovery_codes'])) {
            return Inertia::render('Auth/TwoFactorSetup', [
                'email' => $user->email,
                'role' => $user->role,
                'qrCodeSvg' => null,
                'secretKey' => null,
                'recoveryCodes' => $pending['recovery_codes'],
            ]);
        }

        $secret = $user->getDecryptedTwoFactorSecret();
        if (empty($secret)) {
            $secret = $user->generateTwoFactorSecret();
        }

        return Inertia::render('Auth/TwoFactorSetup', [
            'email' => $user->email,
            'role' => $user->role,
            'qrCodeSvg' => $user->getTwoFactorQrCodeSvg($secret),
            'secretKey' => $secret,
            'recoveryCodes' => null,
        ]);
    }

    /**
     * Confirm mandatory first-login 2FA enrollment and reveal one-time recovery codes.
     */
    public function confirmSetup(Request $request): RedirectResponse
    {
        $resolved = $this->resolvePendingLogin($request, ['setup']);
        if (!$resolved) {
            return redirect()->route('login')->with('status', 'Your setup session expired. Please log in again.');
        }

        /** @var Account $user */
        $user = $resolved['user'];
        $pending = $resolved['pending'];

        $request->validate([
            'code' => ['required', 'string'],
        ]);

        $recoveryCodes = $user->confirmTwoFactor($request->input('code'));
        if ($recoveryCodes === null) {
            throw ValidationException::withMessages([
                'code' => 'Invalid 6-digit code. Make sure your phone clock is set automatically and try again.',
            ]);
        }

        $pending['confirmed'] = true;
        $pending['recovery_codes'] = $recoveryCodes;
        $pending['expires_at'] = now()->addMinutes(15)->timestamp;
        $request->session()->put('two_factor.login', $pending);

        return redirect()->route('two-factor.setup');
    }

    /**
     * Finalize login after the user acknowledges saving their recovery codes.
     */
    public function completeSetup(Request $request): SymfonyResponse
    {
        $resolved = $this->resolvePendingLogin($request, ['setup']);
        if (!$resolved) {
            return redirect()->route('login')->with('status', 'Your setup session expired. Please log in again.');
        }

        /** @var Account $user */
        $user = $resolved['user'];
        $pending = $resolved['pending'];

        if (empty($pending['confirmed']) || !$user->hasTwoFactorEnabled()) {
            return redirect()->route('two-factor.setup');
        }

        $remember = (bool) ($pending['remember'] ?? false);
        $request->session()->forget('two_factor.login');

        return AuthenticatedSessionController::finalizeLogin($request, $user, $remember, true);
    }

    /**
     * Cancel pending 2FA session and return to the Login screen.
     */
    public function cancelPendingLogin(Request $request): RedirectResponse
    {
        $request->session()->forget('two_factor.login');
        return redirect()->route('login');
    }

    // --- AUTHENTICATED PROFILE 2FA MANAGEMENT ---

    public function enableFromProfile(Request $request): RedirectResponse
    {
        /** @var Account $user */
        $user = $request->user();

        if ($user->hasTwoFactorEnabled()) {
            return back()->with('status', 'Two-factor authentication is already enabled.');
        }

        $user->generateTwoFactorSecret();

        return back();
    }

    public function confirmFromProfile(Request $request): RedirectResponse
    {
        /** @var Account $user */
        $user = $request->user();

        $request->validate([
            'code' => ['required', 'string'],
        ]);

        $recoveryCodes = $user->confirmTwoFactor($request->input('code'));
        if ($recoveryCodes === null) {
            throw ValidationException::withMessages([
                'code' => 'Invalid 6-digit authentication code. Please try again.',
            ]);
        }

        AuditLog::logAction('Updated', 'Profile Security', 'Enabled Google Authenticator (2FA) on own account.');

        return back()
            ->with('two_factor_recovery_codes', $recoveryCodes)
            ->with('success', 'Google Authenticator has been enabled. Save your recovery codes now.');
    }

    public function regenerateRecoveryCodes(Request $request): RedirectResponse
    {
        /** @var Account $user */
        $user = $request->user();

        if (!$user->hasTwoFactorEnabled()) {
            return back()->with('error', 'Enable Two-Factor Authentication first.');
        }

        $request->validate([
            'password' => ['required', 'current_password'],
        ]);

        $recoveryCodes = $user->generateRecoveryCodes(8);

        AuditLog::logAction('Updated', 'Profile Security', 'Regenerated 2FA recovery codes.');

        return back()
            ->with('two_factor_recovery_codes', $recoveryCodes)
            ->with('success', 'New recovery codes generated. Previous codes are now invalid.');
    }

    public function disableFromProfile(Request $request): RedirectResponse
    {
        /** @var Account $user */
        $user = $request->user();

        // Allow canceling an unconfirmed setup without password
        if (!$user->hasTwoFactorEnabled()) {
            $user->resetTwoFactor();
            return back();
        }

        if ($user->requiresTwoFactor()) {
            return back()->with('error', 'Two-Factor Authentication is mandatory for SuperAdmin and Feedback Committee accounts and cannot be disabled.');
        }

        $request->validate([
            'password' => ['required', 'current_password'],
        ]);

        $user->resetTwoFactor();

        AuditLog::logAction('Updated', 'Profile Security', 'Disabled Google Authenticator (2FA) on own account.');

        return back()->with('success', 'Two-Factor Authentication has been disabled.');
    }
}