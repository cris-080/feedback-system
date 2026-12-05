<?php

use App\Models\Feedback;
use Illuminate\Foundation\Inspiring;
use Illuminate\Support\Facades\Artisan;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Schedule;

Artisan::command('inspire', function () {
    $this->comment(Inspiring::quote());
})->purpose('Display an inspiring quote');

Artisan::command('feedback:archive-expired', function () {
    $count = Feedback::archiveExpiredSubmissions(5);

    if ($count > 0) {
        Log::info("Auto-archived {$count} feedback record(s) submitted 5 or more years ago.");
    }

    $this->info("Archived {$count} expired feedback record(s).");
})->purpose('Automatically archive feedback submissions that are 5 or more years old');

Schedule::command('feedback:archive-expired')
    ->dailyAt('00:00')
    ->timezone('Asia/Manila')
    ->withoutOverlapping();