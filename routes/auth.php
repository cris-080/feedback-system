<?php

use App\Http\Controllers\Auth\AuthenticatedSessionController;
use App\Http\Controllers\Auth\ConfirmablePasswordController;
use App\Http\Controllers\Auth\EmailVerificationNotificationController;
use App\Http\Controllers\Auth\EmailVerificationPromptController;
use App\Http\Controllers\Auth\NewPasswordController;
use App\Http\Controllers\Auth\PasswordController;
use App\Http\Controllers\Auth\PasswordResetLinkController;
use App\Http\Controllers\Auth\TwoFactorAuthController;
use App\Http\Controllers\Auth\VerifyEmailController;
use Illuminate\Support\Facades\Route;

Route::middleware('guest')->group(function () {
    // Route::get('register', [RegisteredUserController::class, 'create'])
    //     ->name('register');

    // Route::post('register', [RegisteredUserController::class, 'store']);

    Route::get('login', [AuthenticatedSessionController::class, 'create'])
        ->name('login');

    Route::post('login', [AuthenticatedSessionController::class, 'store']);

    Route::get('forgot-password', [PasswordResetLinkController::class, 'create'])
        ->name('password.request');

    Route::post('forgot-password', [PasswordResetLinkController::class, 'store'])
        ->name('password.email');

    Route::get('reset-password/{token}', [NewPasswordController::class, 'create'])
        ->name('password.reset');

    Route::post('reset-password', [NewPasswordController::class, 'store'])
        ->name('password.store');

    Route::get('two-factor-challenge', [TwoFactorAuthController::class, 'showChallenge'])
        ->name('two-factor.challenge');

    Route::post('two-factor-challenge', [TwoFactorAuthController::class, 'verifyChallenge'])
        ->name('two-factor.challenge.verify');

    Route::get('two-factor-setup', [TwoFactorAuthController::class, 'showSetup'])
        ->name('two-factor.setup');

    Route::post('two-factor-setup/confirm', [TwoFactorAuthController::class, 'confirmSetup'])
        ->name('two-factor.setup.confirm');

    Route::post('two-factor-setup/complete', [TwoFactorAuthController::class, 'completeSetup'])
        ->name('two-factor.setup.complete');

    Route::post('two-factor-cancel', [TwoFactorAuthController::class, 'cancelPendingLogin'])
        ->name('two-factor.cancel');
});

Route::middleware('auth')->group(function () {
    Route::get('verify-email', EmailVerificationPromptController::class)
        ->name('verification.notice');

    Route::get('verify-email/{id}/{hash}', VerifyEmailController::class)
        ->middleware(['signed', 'throttle:6,1'])
        ->name('verification.verify');

    Route::post('email/verification-notification', [EmailVerificationNotificationController::class, 'store'])
        ->middleware('throttle:6,1')
        ->name('verification.send');

    Route::get('confirm-password', [ConfirmablePasswordController::class, 'show'])
        ->name('password.confirm');

    Route::post('confirm-password', [ConfirmablePasswordController::class, 'store']);

    Route::put('password', [PasswordController::class, 'update'])->name('password.update');

    Route::post('profile/two-factor/enable', [TwoFactorAuthController::class, 'enableFromProfile'])
        ->name('profile.two-factor.enable');
    Route::post('profile/two-factor/confirm', [TwoFactorAuthController::class, 'confirmFromProfile'])
        ->name('profile.two-factor.confirm');
    Route::post('profile/two-factor/recovery-codes', [TwoFactorAuthController::class, 'regenerateRecoveryCodes'])
        ->name('profile.two-factor.recovery-codes');
    Route::delete('profile/two-factor', [TwoFactorAuthController::class, 'disableFromProfile'])
        ->name('profile.two-factor.disable');

    Route::post('logout', [AuthenticatedSessionController::class, 'destroy'])
        ->name('logout');
});
