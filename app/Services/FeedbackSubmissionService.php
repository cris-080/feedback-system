<?php

namespace App\Services;

use App\Models\Form;
use App\Models\Department;
use App\Models\Feedback;
use Illuminate\Support\Facades\Mail;
use App\Mail\HarassmentAlertMail;
use App\Mail\FeedbackReceiptMail;
use Illuminate\Support\Facades\Log;
use App\Services\GeminiSentimentService;
use Carbon\Carbon;

class FeedbackSubmissionService
{
    /**
     * Processes the feedback submission, handling payload splitting, 
     * AI sentiment analysis, and harassment alerts.
     */
    public static function process(array $validated)
    {
        // 1. Identify selected services for Payload Splitting
        $servicesAvailed = [];
        $serviceFieldId = null;
        
        $fullForm = Form::getActiveForm($validated['form_id']);
        $formattedSteps = $fullForm ? $fullForm->getFormattedSteps() : [];
        
        if (!empty($formattedSteps)) {
            foreach ($formattedSteps as $step => $fields) {
                foreach ($fields as $field) {
                    $fieldId = is_object($field) ? $field->field_id : $field['field_id'];
                    $fieldLabel = strtolower(is_object($field) ? $field->field_label : $field['field_label']);
                    
                    if (str_contains($fieldLabel, 'service availed')) {
                        $serviceFieldId = $fieldId;
                        break 2;
                    }
                }
            }
        }

        if ($serviceFieldId && isset($validated['answers'][$serviceFieldId])) {
            $rawServices = $validated['answers'][$serviceFieldId];
            if (is_array($rawServices)) {
                $servicesAvailed = $rawServices;
            } elseif (is_string($rawServices)) {
                $decoded = json_decode($rawServices, true);
                if (is_array($decoded)) {
                    $servicesAvailed = $decoded;
                } elseif (str_contains($rawServices, ',')) {
                    $servicesAvailed = array_map('trim', explode(',', $rawServices));
                } else {
                    $servicesAvailed = [$rawServices];
                }
            }
        }

        if (empty($servicesAvailed)) {
            $servicesAvailed = ['General Transaction'];
        }

        // 2. Extract qualitative text & Check for Harassment
        $textAnswers = [];
        $placeholders = ['n/a', 'na', 'none', 'wala', 'no', 'none so far', 'ok', 'okay', 'n / a', 'none po', 'nothing'];
        $qualitativeFieldIds = [];
        
        $hasHarassment = false;
        $harassmentDetails = 'No detailed narrative provided.';
        $serviceProviderName = null;
        $serviceProviderPosition = null;
        $providerPlaceholders = ['i do not know', "i don't know", 'unknown', 'n/a', 'na', 'none', 'wala', 'nothing'];

        if (!empty($formattedSteps)) {
            foreach ($formattedSteps as $step => $fields) {
                foreach ($fields as $field) {
                    $fieldId = is_object($field) ? $field->field_id : $field['field_id'];
                    $inputType = is_object($field) ? $field->input_type : $field['input_type'];
                    $fieldLabel = strtolower(is_object($field) ? $field->field_label : $field['field_label']);
                    
                    $isHarassmentQuestion = str_contains($fieldLabel, 'harassment') && !str_contains($fieldLabel, 'detail');
                    $isHarassmentDetailsField = str_contains($fieldLabel, 'if yes') || str_contains($fieldLabel, 'detail');
                    $isSuggestion = str_contains($fieldLabel, 'suggestion') || str_contains($fieldLabel, 'comment') || str_contains($fieldLabel, 'remark');

                    if ($inputType === 'text' && ($isSuggestion || $isHarassmentDetailsField)) {
                        $qualitativeFieldIds[] = $fieldId;
                    }

                    // TRIGGER: Check if the user selected "Yes" for Harassment
                    if ($isHarassmentQuestion && isset($validated['answers'][$fieldId])) {
                        if (strtolower(trim($validated['answers'][$fieldId])) === 'yes') {
                            $hasHarassment = true;
                        }
                    }

                    // CAPTURE: Extract the harassment explanation for the email body
                    if ($isHarassmentDetailsField && isset($validated['answers'][$fieldId])) {
                        $detailsText = trim($validated['answers'][$fieldId]);
                        if (!empty($detailsText) && !in_array(strtolower($detailsText), $placeholders)) {
                            $harassmentDetails = $detailsText;
                        }
                    }

                    $isPositionField = str_contains($fieldLabel, 'position')
                        && (str_contains($fieldLabel, 'service provider') || str_contains($fieldLabel, 'personnel') || str_contains($fieldLabel, 'staff') || str_contains($fieldLabel, 'employee'));
                    $isProviderNameField = !$isPositionField
                        && (str_contains($fieldLabel, 'service provider') || str_contains($fieldLabel, 'name of personnel') || str_contains($fieldLabel, 'personnel name'));

                    if ($isProviderNameField && isset($validated['answers'][$fieldId]) && is_string($validated['answers'][$fieldId])) {
                        $rawProvider = trim($validated['answers'][$fieldId]);
                        if ($rawProvider !== '' && !in_array(strtolower($rawProvider), $providerPlaceholders, true)) {
                            $serviceProviderName = $rawProvider;
                        }
                    }

                    if ($isPositionField && isset($validated['answers'][$fieldId]) && is_string($validated['answers'][$fieldId])) {
                        $rawPosition = trim($validated['answers'][$fieldId]);
                        if ($rawPosition !== '' && !in_array(strtolower($rawPosition), $providerPlaceholders, true)) {
                            $serviceProviderPosition = $rawPosition;
                        }
                    }
                }
            }
        }

        foreach ($validated['answers'] as $fieldId => $answer) {
            if (in_array($fieldId, $qualitativeFieldIds) && is_string($answer)) {
                $clean = trim(strtolower($answer));
                if (!empty($clean) && !is_numeric($clean) && !in_array($clean, $placeholders) && strlen($clean) > 3) {
                    $textAnswers[] = $answer;
                }
            }
        }

        // 3. Perform AI Analysis
        if (!empty($textAnswers)) {
            $feedbackText = implode(" | ", $textAnswers);
            $aiAnalysis = GeminiSentimentService::analyze($feedbackText);

            $validated['sentiment']       = $aiAnalysis['sentiment_category'] ?? 'Neutral';
            $validated['ai_confidence']   = (int) ($aiAnalysis['confidence_score'] ?? 80);
        } else {
            $validated['sentiment']       = 'Neutral';
            $validated['ai_confidence']   = 100;
        }

        // 4. SPLIT AND SAVE: Loop through each selected service and clone the submission
        $controlNumbers = [];
        foreach ($servicesAvailed as $serviceName) {
            $clonedPayload = $validated;
            if ($serviceFieldId) {
                $clonedPayload['answers'][$serviceFieldId] = $serviceName;
            }
            $controlNumbers[] = Feedback::processSubmission($clonedPayload);
        }

        // 5. RESPONDENT RECEIPT: Send one combined copy of all answered fields
        self::sendFeedbackReceipt($validated, $fullForm, $formattedSteps, $controlNumbers);

        // 6. URGENT ALERT: Send Harassment Email
        if ($hasHarassment) {
            self::sendHarassmentAlert($validated, $harassmentDetails, $serviceProviderName, $serviceProviderPosition);
        }
    }

    /**
     * Handles compiling recipients and dispatching the harassment alert email.
     */
    private static function sendHarassmentAlert(
        array $validated,
        string $harassmentDetails,
        ?string $serviceProviderName = null,
        ?string $serviceProviderPosition = null
    )
    {
        $dept = Department::find($validated['department_id']);
        $deptName = $dept ? $dept->department_name : 'General Office';
        
        // Get all Feedback Committee emails
        $recipients = \App\Models\Account::where('role', 'LIKE', '%Feedback%Committee%')->pluck('email')->toArray();
        
        // Get Focal Person email
        if ($dept && $dept->focal_person_id) {
            $focalPerson = \App\Models\Account::where('user_id', $dept->focal_person_id)->first();
            if ($focalPerson && !empty($focalPerson->email)) {
                $recipients[] = $focalPerson->email;
            }
        }

        $recipients = array_unique(array_filter($recipients));

        if (!empty($recipients)) {
            $emailData = [
                'department_name'           => $deptName,
                'transaction_date'          => $validated['transaction_date'],
                'harassment_details'        => $harassmentDetails,
                'service_provider'          => $serviceProviderName,
                'service_provider_position' => $serviceProviderPosition,
                'respondent_email'          => !empty($validated['email_address']) ? trim((string) $validated['email_address']) : null,
            ];
            
            try {
                Mail::to($recipients)->send(new HarassmentAlertMail($emailData));
            } catch (\Exception $e) {
                // Log error but don't crash the form submission for the user!
                Log::error('Harassment Alert Email Failed: ' . $e->getMessage());
            }
        }
    }

    /**
     * Compiles every answered field in step order and emails a receipt copy to the respondent.
     */
    private static function sendFeedbackReceipt(
        array $validated,
        ?Form $fullForm,
        array $formattedSteps,
        array $controlNumbers
    ): void {
        if (empty($validated['email_address'])) {
            return;
        }

        $dept = Department::find($validated['department_id']);
        $deptName = $dept ? $dept->department_name : 'General Office';
        $isCC = $fullForm ? ($fullForm->form_type !== 'Non-CC') : true;

        $stepTitles = [
            1 => 'Step 1: General Transaction Profile',
            2 => "Step 2: Citizen's Charter (CC) Questions",
            3 => $isCC ? 'Step 3: Service Quality Dimensions (SQD)' : 'Step 2: Service Quality Dimensions (SQD)',
            4 => $isCC ? 'Step 4: Overall Institutional Experience' : 'Step 3: Overall Institutional Experience',
        ];

        $sqdLabels = [
            '1'   => '1 - Strongly Disagree',
            '2'   => '2 - Disagree',
            '3'   => '3 - Neutral',
            '4'   => '4 - Agree',
            '5'   => '5 - Strongly Agree',
            'N/A' => 'N/A - Not Applicable',
        ];

        $starLabels = [
            '1' => '1 / 5 (Poor)',
            '2' => '2 / 5 (Fair)',
            '3' => '3 / 5 (Satisfactory)',
            '4' => '4 / 5 (Very Good)',
            '5' => '5 / 5 (Excellent)',
        ];

        $sections = [];

        foreach ($formattedSteps as $stepNum => $fields) {
            $stepInt = (int) $stepNum;
            if (!$isCC && $stepInt === 2) {
                continue;
            }

            $sectionItems = [];

            foreach ($fields as $field) {
                $fieldId = is_object($field) ? $field->field_id : $field['field_id'];
                $label = trim(is_object($field) ? $field->field_label : $field['field_label']);
                $inputType = is_object($field) ? $field->input_type : $field['input_type'];
                $normalizedLabel = rtrim($label, ':');

                $rawAnswer = $validated['answers'][$fieldId] ?? null;

                // Auto-fill the read-only Office/Department field since the frontend displays it without storing it in answers[]
                if ($normalizedLabel === 'Name of Office/Department' && ($rawAnswer === null || $rawAnswer === '')) {
                    $rawAnswer = $deptName;
                }

                if (is_array($rawAnswer)) {
                    $cleanItems = array_values(array_filter(array_map(fn ($v) => trim((string) $v), $rawAnswer), fn ($v) => $v !== ''));
                    $formattedAnswer = implode(', ', $cleanItems);
                } else {
                    $formattedAnswer = trim((string) ($rawAnswer ?? ''));
                }

                // Skip unanswered optional or hidden conditional fields
                if ($formattedAnswer === '') {
                    continue;
                }

                if (($inputType === 'radio_card' || str_contains(strtoupper($label), 'SQD')) && isset($sqdLabels[$formattedAnswer])) {
                    $formattedAnswer = $sqdLabels[$formattedAnswer];
                } elseif ($inputType === 'star_rating' && isset($starLabels[$formattedAnswer])) {
                    $formattedAnswer = $starLabels[$formattedAnswer];
                }

                $sectionItems[] = [
                    'label'  => $label,
                    'answer' => $formattedAnswer,
                ];
            }

            if (!empty($sectionItems)) {
                $sections[] = [
                    'title' => $stepTitles[$stepInt] ?? "Step {$stepInt}",
                    'items' => $sectionItems,
                ];
            }
        }

        $receiptData = [
            'form_title'       => $fullForm?->title ?? 'Client Satisfaction Measurement Form',
            'department_name'  => $deptName,
            'control_numbers'  => $controlNumbers,
            'transaction_date' => !empty($validated['transaction_date'])
                ? Carbon::parse($validated['transaction_date'])->format('F j, Y')
                : 'N/A',
            'submitted_at'     => now()->format('F j, Y g:i A'),
            'email_address'    => $validated['email_address'],
            'sections'         => $sections,
        ];

        try {
            Mail::to($validated['email_address'])->send(new FeedbackReceiptMail($receiptData));
        } catch (\Exception $e) {
            Log::error('Feedback Receipt Email Failed: ' . $e->getMessage());
        }
    }
}