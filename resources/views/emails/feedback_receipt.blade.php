<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CLSU Feedback Receipt</title>
</head>
<body style="margin: 0; padding: 0; background-color: #f3f4f6; font-family: Arial, Helvetica, sans-serif; color: #1f2937;">
    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background-color: #f3f4f6; padding: 24px 12px;">
        <tr>
            <td align="center">
                <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="max-width: 640px; background-color: #ffffff; border-radius: 12px; overflow: hidden; border: 1px solid #e5e7eb;">
                    <!-- Header -->
                    <tr>
                        <td style="background-color: #1E6031; padding: 24px 28px; border-bottom: 4px solid #FFD700;">
                            <p style="margin: 0; font-size: 11px; font-weight: bold; letter-spacing: 1.5px; text-transform: uppercase; color: #d1fae5;">
                                Central Luzon State University • Feedback Management System
                            </p>
                            <h1 style="margin: 6px 0 0 0; font-size: 20px; font-weight: 800; color: #ffffff;">
                                Feedback Submission Receipt
                            </h1>
                            <p style="margin: 6px 0 0 0; font-size: 13px; color: #fde68a; font-weight: bold;">
                                {{ $receipt['form_title'] ?? 'Client Satisfaction Measurement Form' }}
                            </p>
                        </td>
                    </tr>

                    <!-- Intro & Submission Metadata -->
                    <tr>
                        <td style="padding: 24px 28px 12px 28px;">
                            <p style="margin: 0 0 16px 0; font-size: 14px; line-height: 1.6; color: #374151;">
                                Thank you for submitting your feedback. Below is a complete copy of the responses you submitted for your records.
                            </p>

                            <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background-color: #f0fdf4; border: 1px solid #bbf7d0; border-radius: 8px; padding: 14px 16px;">
                                <tr>
                                    <td style="padding: 4px 0; font-size: 12px; font-weight: bold; color: #166534; width: 40%;">Control Number(s):</td>
                                    <td style="padding: 4px 0; font-size: 13px; font-weight: bold; color: #111827;">
                                        {{ implode(', ', $receipt['control_numbers'] ?? []) }}
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding: 4px 0; font-size: 12px; font-weight: bold; color: #166534;">Office / Department:</td>
                                    <td style="padding: 4px 0; font-size: 13px; color: #111827;">{{ $receipt['department_name'] ?? 'General Office' }}</td>
                                </tr>
                                <tr>
                                    <td style="padding: 4px 0; font-size: 12px; font-weight: bold; color: #166534;">Date of Transaction:</td>
                                    <td style="padding: 4px 0; font-size: 13px; color: #111827;">{{ $receipt['transaction_date'] ?? 'N/A' }}</td>
                                </tr>
                                <tr>
                                    <td style="padding: 4px 0; font-size: 12px; font-weight: bold; color: #166534;">Date Submitted:</td>
                                    <td style="padding: 4px 0; font-size: 13px; color: #111827;">{{ $receipt['submitted_at'] ?? 'N/A' }}</td>
                                </tr>
                                <tr>
                                    <td style="padding: 4px 0; font-size: 12px; font-weight: bold; color: #166534;">Respondent Email:</td>
                                    <td style="padding: 4px 0; font-size: 13px; color: #111827;">{{ $receipt['email_address'] ?? 'N/A' }}</td>
                                </tr>
                            </table>
                        </td>
                    </tr>

                    <!-- Answered Questions by Section -->
                    <tr>
                        <td style="padding: 12px 28px 24px 28px;">
                            @foreach (($receipt['sections'] ?? []) as $section)
                                <h2 style="margin: 20px 0 10px 0; padding-bottom: 6px; font-size: 13px; font-weight: bold; text-transform: uppercase; letter-spacing: 0.8px; color: #1E6031; border-bottom: 2px solid #e5e7eb;">
                                    {{ $section['title'] }}
                                </h2>

                                <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="border-collapse: collapse; border: 1px solid #e5e7eb; border-radius: 6px; overflow: hidden;">
                                    @foreach ($section['items'] as $item)
                                        <tr style="background-color: {{ $loop->even ? '#f9fafb' : '#ffffff' }};">
                                            <td style="padding: 10px 14px; border-bottom: 1px solid #e5e7eb; vertical-align: top;">
                                                <div style="font-size: 12px; font-weight: bold; color: #4b5563; margin-bottom: 4px;">
                                                    {{ $item['label'] }}
                                                </div>
                                                <div style="font-size: 13px; color: #111827; font-weight: 600; white-space: pre-line; line-height: 1.5;">{{ $item['answer'] }}</div>
                                            </td>
                                        </tr>
                                    @endforeach
                                </table>
                            @endforeach
                        </td>
                    </tr>

                    <!-- Footer -->
                    <tr>
                        <td style="background-color: #f9fafb; padding: 16px 28px; border-top: 1px solid #e5e7eb; text-align: center;">
                            <p style="margin: 0; font-size: 11px; color: #6b7280; line-height: 1.5;">
                                In compliance with RA 10173 (Data Privacy Act of 2012) and RA 11032 (ARTA), your feedback is kept confidential and used strictly for service quality improvement.
                            </p>
                            <p style="margin: 8px 0 0 0; font-size: 11px; color: #9ca3af;">
                                This is an automated receipt from CLSU Feedback Management System. Please do not reply to this email.
                            </p>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</body>
</html>