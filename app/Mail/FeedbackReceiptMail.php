<?php

namespace App\Mail;

use Illuminate\Bus\Queueable;
use Illuminate\Mail\Mailable;
use Illuminate\Queue\SerializesModels;

class FeedbackReceiptMail extends Mailable
{
    use Queueable, SerializesModels;

    public array $receipt;

    public function __construct(array $receipt)
    {
        $this->receipt = $receipt;
    }

    public function build()
    {
        $department = $this->receipt['department_name'] ?? 'CLSU';

        return $this->subject("Feedback Receipt - {$department} (SieL Feedback)")
                    ->view('emails.feedback_receipt');
    }
}