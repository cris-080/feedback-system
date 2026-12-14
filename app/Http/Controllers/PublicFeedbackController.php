<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Crypt;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Cache;
use Illuminate\Contracts\Encryption\DecryptException;
use App\Models\Form;
use App\Models\Department;
use Illuminate\Support\Facades\Mail;
use App\Mail\HarassmentAlertMail;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\Str;
use App\Models\QrCode;
use Illuminate\Support\Facades\Log;
use App\Models\Feedback;
use App\Services\FeedbackSubmissionService;
use Inertia\Inertia;;

class PublicFeedbackController extends Controller
{
   public function show(Request $request)
    {
        $isKiosk = $request->boolean('kiosk');
        $qrId = null;
        $formId = null;
        $hasAlreadySubmitted = false;

        // 1. Kiosk Tablet Mode (Requires encrypted Form ID token + kiosk=true)
        if ($isKiosk) {
            if (!$request->has('token')) {
                abort(403, 'Access Denied: Missing kiosk token.');
            }

            try {
                $decrypted = Crypt::decryptString($request->token);
                if (is_numeric($decrypted)) {
                    $formId = (int) $decrypted;
                }
            } catch (DecryptException $e) {
                abort(403, 'Access Denied: Invalid kiosk token.');
            }

            if (!$formId) {
                abort(403, 'Access Denied: Invalid kiosk form reference.');
            }
        } elseif ($request->has('token')) {
            // 2. Mobile QR Scan Redemption -> Validate once, store session grant, and strip ?token= from URL
            $token = (string) $request->query('token');
            $qrCode = QrCode::where('qr_token', $token)->where('is_active', 1)->first();

            if (!$qrCode) {
                abort(404, 'Access Denied: This QR link is invalid or has been deactivated.');
            }

            if ($qrCode->expires_at && now()->greaterThan($qrCode->expires_at)) {
                abort(403, 'This QR code has expired. Please scan the latest QR code on the kiosk screen.');
            }

            $activeForm = Form::where('department_id', $qrCode->department_id)
                ->where('status', 'Active')
                ->first();

            if (!$activeForm) {
                abort(404, 'There is no active feedback form for this department at the moment.');
            }

            $request->session()->put('csm_active_grant', [
                'form_id'    => (int) $activeForm->form_id,
                'qr_id'      => $qrCode->qr_id,
                'expires_at' => now()->addMinutes(60)->timestamp,
            ]);
            $request->session()->forget('csm_last_completed');
            \Illuminate\Support\Facades\Cookie::queue('csm_session_' . $activeForm->form_id, 'valid', 60);

            return redirect()->route('feedback.show');
        } else {
            // 3. Clean /feedback URL -> Require an active single-submission session grant (or recent completion)
            $grant = $request->session()->get('csm_active_grant');
            $completed = $request->session()->get('csm_last_completed');

            if (is_array($grant) && now()->timestamp <= ($grant['expires_at'] ?? 0)) {
                $formId = (int) $grant['form_id'];
                $qrId = $grant['qr_id'] ?? null;
                $hasAlreadySubmitted = false;
            } elseif (is_array($completed) && now()->timestamp <= ($completed['expires_at'] ?? 0)) {
                $formId = (int) $completed['form_id'];
                $qrId = $completed['qr_id'] ?? null;
                $hasAlreadySubmitted = true;
            } else {
                abort(403, 'Access Denied: Please scan the official QR code to open the feedback form.');
            }
        }

        $fullForm = Form::getActiveForm($formId);

        if (!$fullForm) {
            abort(404, 'No active feedback form is currently available for this link.');
        }

        $phRegions = [
            ['name' => 'BARMM', 'regionName' => 'Bangsamoro Autonomous Region in Muslim Mindanao'],
            ['name' => 'CAR', 'regionName' => 'Cordillera Administrative Region'],
            ['name' => 'NCR', 'regionName' => 'National Capital Region'],
            ['name' => 'NIR', 'regionName' => 'Negros Island Region'],
            ['name' => 'Region I', 'regionName' => 'Ilocos Region'],
            ['name' => 'Region II', 'regionName' => 'Cagayan Valley'],
            ['name' => 'Region III', 'regionName' => 'Central Luzon'],
            ['name' => 'Region IV-A', 'regionName' => 'CALABARZON'],
            ['name' => 'Region IV-B', 'regionName' => 'MIMAROPA Region'],
            ['name' => 'Region IX', 'regionName' => 'Zamboanga Peninsula'],
            ['name' => 'Region V', 'regionName' => 'Bicol Region'],
            ['name' => 'Region VI', 'regionName' => 'Western Visayas'],
            ['name' => 'Region VII', 'regionName' => 'Central Visayas'],
            ['name' => 'Region VIII', 'regionName' => 'Eastern Visayas'],
            ['name' => 'Region X', 'regionName' => 'Northern Mindanao'],
            ['name' => 'Region XI', 'regionName' => 'Davao Region'],
            ['name' => 'Region XII', 'regionName' => 'SOCCSKSARGEN'],
            ['name' => 'Region XIII', 'regionName' => 'Caraga'],
        ];

        $department = Department::with('service_providers')
            ->where('department_id', $fullForm->department_id)
            ->first();

        // 4. Kiosk Auto-Rotation Logic (2-minute dynamic token window; kiosk reloads every 60s)
        $qrImageUrl = null;
        $qrFallbackUrl = null;

        if ($isKiosk && $department) {
            $activeQrCode = QrCode::where('department_id', $fullForm->department_id)
                ->where('is_active', 1)
                ->first();

            if (!$activeQrCode) {
                $activeQrCode = new QrCode();
                $activeQrCode->department_id = $fullForm->department_id;
                $activeQrCode->label = Str::limit($department->department_name . ' Kiosk QR', 255, '');
                $activeQrCode->qr_token = Str::random(40);
                $activeQrCode->is_active = 1;
                $activeQrCode->expires_at = now()->addMinutes(2);
                $activeQrCode->save();
            } elseif (is_null($activeQrCode->expires_at) || now()->greaterThan($activeQrCode->expires_at)) {
                $activeQrCode->qr_token = Str::random(40);
                $activeQrCode->expires_at = now()->addMinutes(2);
                $activeQrCode->save();
            }

            $scanUrl = url('/feedback?token=' . $activeQrCode->qr_token);
            $qrImageUrl = 'https://quickchart.io/qr?text=' . urlencode($scanUrl) . '&size=400&margin=2';
            $qrFallbackUrl = Form::generateLocalQrDataUri($scanUrl, 400);
        }

        return Inertia::render('Feedback/Index', [
            'already_submitted' => $hasAlreadySubmitted,
            'form'             => $fullForm,
            'departmentName'   => $department ? $department->department_name : 'General',
            'serviceProviders' => $department ? $department->service_providers : [],
            'isCC'             => $fullForm->form_type !== 'Non-CC',
            'steps'            => $fullForm->getFormattedSteps(),
            'qr_id'            => $qrId,
            'ph_regions'       => $phRegions,
            'qr_data'          => $isKiosk && $qrImageUrl ? [
                'base64'          => $qrImageUrl,
                'fallback_base64' => $qrFallbackUrl,
            ] : null
        ]);
    }

 /**
     * Handles the feedback submission with Multi-Select Payload Splitting and Email Alerts.
     */
   public function store(Request $request)
    {
        // 1. Validate Request (PIN removed)
        $validated = $request->validate([
            'form_id'          => 'required|integer|exists:forms,form_id',
            'department_id'    => 'required|integer|exists:department,department_id',
            'email_address'    => 'required|email:rfc,dns|max:255',
            'transaction_date' => 'required|date|before_or_equal:today',
            'answers'          => 'required|array',
            'is_kiosk'         => 'required|boolean',
        ]);

        // --- SPAM PREVENTION 2: Single-Submission Server Session Grant Check ---
        $activeGrant = $request->session()->get('csm_active_grant');
        if (!$validated['is_kiosk']) {
            $hasValidGrant = is_array($activeGrant)
                && (int) ($activeGrant['form_id'] ?? 0) === (int) $validated['form_id']
                && now()->timestamp <= ($activeGrant['expires_at'] ?? 0);

            if (!$hasValidGrant) {
                return back()->withErrors(['spam' => 'Your secure QR session has already been used or expired. Please scan the QR code again to submit new feedback.']);
            }
        }
        
        // 2. Delegate all complex processing (Payload Splitting, AI Sentiment, Emails) to the Service
        FeedbackSubmissionService::process($validated);

        // 3. Immediately consume the session grant so copied URLs or refreshes cannot resubmit
        if (!$validated['is_kiosk']) {
            $request->session()->forget('csm_active_grant');
            $request->session()->put('csm_last_completed', [
                'form_id'    => (int) $validated['form_id'],
                'qr_id'      => $activeGrant['qr_id'] ?? $request->input('qr_id'),
                'expires_at' => now()->addMinutes(15)->timestamp,
            ]);
            \Illuminate\Support\Facades\Cookie::queue(\Illuminate\Support\Facades\Cookie::forget('csm_session_' . $validated['form_id']));
            \Illuminate\Support\Facades\Cookie::queue('csm_completed_' . $validated['form_id'], 'true', 10);
        }

        // 4. Return HTTP Response
        return back()->with('success', 'Your feedback has been successfully submitted!');
    }
}