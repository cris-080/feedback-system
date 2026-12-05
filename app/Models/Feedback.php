<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;
use Carbon\Carbon;

class Feedback extends Model
{
    use SoftDeletes;

    protected $table = 'feedback';
    protected $primaryKey = 'response_id';
    public $timestamps = false;

    // GLOBALLY SCOPE FC DASHBOARD TO AUDITED IDs
    public static $auditedIdsOverride = null;

    // Allow mass assignment for transaction_date along with existing fields
    protected $fillable = [
        'form_id',
        'client_type',
        'client_classification',
        'transaction_type',
        'transaction_date',
        'sex',
        'age',
        'deleted_at',
    ];

    public function form()
    {
        return $this->belongsTo(Form::class, 'form_id', 'form_id');
    }

    /**
     * Process and store the submitted feedback, answers, and AI sentiment.
     * Note: This method is now called repeatedly by the controller if multiple services are selected.
     */
    public static function processSubmission(array $validated): string
    {
        $controlNumber = DB::transaction(function () use ($validated) {
            $qrRecord = DB::table('qr_code')
                ->select('qr_id')
                ->where('department_id', $validated['department_id'])
                ->first();
            $qrId = $qrRecord ? $qrRecord->qr_id : 1;

            // Generate a unique control number for EVERY cloned submission
            $controlNumber = 'CTRL-' . date('Ymd') . '-' . strtoupper(substr(uniqid(), -5));

            $responseId = DB::table('feedback')->insertGetId([
                'control_number'   => $controlNumber,
                'email_address'    => $validated['email_address'],
                'transaction_date' => $validated['transaction_date'], 
                'submitted_at'     => now(),
                'qr_id'            => $qrId,
                'form_id'          => $validated['form_id'],
                'status'           => 'Valid',
            ]);

            DB::table('sentiment_analysis')->insert([
                'response_id'      => $responseId,
                'sentiment'        => $validated['sentiment'] ?? 'Uncategorized',
                'confidence_score' => (int) ($validated['ai_confidence'] ?? 0),
                'analyzed_at'      => now(),
            ]);

            $answersToInsert = [];
            foreach ($validated['answers'] as $fieldId => $answerValue) {
                // If it is STILL an array (e.g. a different multi-select question), flatten it to a string.
                if (is_array($answerValue)) {
                    $answerValue = implode(', ', $answerValue);
                }

                if ($answerValue !== null && $answerValue !== '') {
                    $answersToInsert[] = [
                        'response_id' => $responseId,
                        'field_id'    => $fieldId,
                        'answer_text' => $answerValue,
                    ];
                }
            }

            if (!empty($answersToInsert)) {
                DB::table('feedback_answers')->insert($answersToInsert);
            }

            return $controlNumber;
        });

        // REAL-TIME TRIGGER: Instantly update charts and notification bells for relevant roles
        event(new \App\Events\SystemDataUpdated('all', $validated['department_id'] ?? null));

        return $controlNumber;
    }

    public static function getTotalCount()
    {
        return self::count();
    }

    /**
     * Automatically soft-delete (archive) active feedback submitted $years or more ago.
     */
    public static function archiveExpiredSubmissions(int $years = 5): int
    {
        $cutoff = Carbon::now()->subYears($years);
        $archivedAt = Carbon::now();

        $expiredIds = self::whereNotNull('submitted_at')
            ->where('submitted_at', '<=', $cutoff)
            ->pluck('response_id');

        if ($expiredIds->isEmpty()) {
            return 0;
        }

        $archivedCount = $expiredIds->count();

        DB::transaction(function () use ($expiredIds, $archivedAt) {
            foreach ($expiredIds->chunk(500) as $chunk) {
                DB::table('feedback')
                    ->whereIn('response_id', $chunk->all())
                    ->whereNull('deleted_at')
                    ->update([
                        'is_notified_superadmin' => true,
                        'is_notified_committee'  => true,
                        'deleted_at'             => $archivedAt,
                    ]);
            }
        });

        try {
            event(new \App\Events\SystemDataUpdated('all', null));
        } catch (\Throwable $e) {
            // Keep auto-archive succeeding even if broadcast server is offline
        }

        return $archivedCount;
    }

    /*
    |--------------------------------------------------------------------------
    | Dashboard Analytics & Filtering Methods (Fat Model)
    |--------------------------------------------------------------------------
    */

   /**
     * Apply date range filtering to a query builder instance.
     */
    public static function applyDateFilter($query, $column, $range)
    {
        if (self::$auditedIdsOverride !== null) {
            return $query->whereIn('feedback.response_id', self::$auditedIdsOverride);
        }

        $now = Carbon::now();
        switch ($range) {
            case 'today':
                return $query->whereDate($column, $now->toDateString());
            case 'week':
                return $query->whereBetween($column, [$now->startOfWeek()->toDateString(), $now->endOfWeek()->toDateString()]);
            case 'month':
                return $query->whereMonth($column, $now->month)->whereYear($column, $now->year);
            case 'year':
                return $query->whereYear($column, $now->year);
            case 'custom_date':
                if (request('specific_date')) {
                    return $query->whereDate($column, request('specific_date'));
                }
                return $query;
            case 'custom_month':
                if (request('specific_month')) {
                    $date = Carbon::parse(request('specific_month'));
                    return $query->whereMonth($column, $date->month)->whereYear($column, $date->year);
                }
                return $query;
            case 'all':
            default:
                return $query;
        }
    }

    /**
     * Get total filtered feedback count by range and department.
     */
    public static function getFilteredCount($range, $departmentId = 'overall')
    {
        $query = DB::table('feedback')
            ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
            ->whereNull('feedback.deleted_at');

        if ($departmentId !== 'overall') {
            $query->where('forms.department_id', $departmentId);
        }

        self::applyDateFilter($query, 'feedback.submitted_at', $range);
        return $query->count();
    }

    /**
     * Get harassment alert count based on dynamic search, range, and department.
     */
    public static function getHarassmentAlerts($range, $departmentId = 'overall')
    {
        $query = DB::table('feedback_answers')
            ->join('feedback', 'feedback_answers.response_id', '=', 'feedback.response_id')
            ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
            ->join('form_fields', 'feedback_answers.field_id', '=', 'form_fields.field_id')
            ->whereNull('feedback.deleted_at')
            ->where('form_fields.field_label', 'LIKE', '%harassment%')
            ->where('feedback_answers.answer_text', 'Yes');

        if ($departmentId !== 'overall') {
            $query->where('forms.department_id', $departmentId);
        }

        self::applyDateFilter($query, 'feedback.submitted_at', $range);
        return $query->count();
    }

    /**
     * Calculate global sentiment percentage.
     */
    public static function getGlobalSentiment($range)
    {
        $query = DB::table('sentiment_analysis')
            ->join('feedback', 'sentiment_analysis.response_id', '=', 'feedback.response_id')
            ->whereNull('feedback.deleted_at');
        
        self::applyDateFilter($query, 'feedback.submitted_at', $range);

        $total = $query->count();
        if ($total === 0) return '0%';

        $posQuery = clone $query;
        $positive = $posQuery->where('sentiment', 'Positive')->count();

        return round(($positive / $total) * 100) . '%';
    }

    /**
     * Get trend data formatted for Recharts with zero-filled timeline skeletons.
     */
    public static function getTrendData($range, $departmentId)
    {
        $now = Carbon::now();
        $skeleton = [];

        // 1. Build a complete chronological timeline skeleton based on range
        if ($range === 'week') {
            $start = (clone $now)->startOfWeek();
            $end = (clone $now)->endOfWeek();
            while ($start <= $end) {
                $label = $start->format('M d');
                $skeleton[$label] = ['month' => $label, 'Positive' => 0, 'Negative' => 0, 'Neutral' => 0, 'Mixed' => 0];
                $start->addDay();
            }
            $dateFormat = '%b %d';
        } elseif ($range === 'today' || $range === 'custom_date') {
            for ($h = 0; $h < 24; $h++) {
                $time = Carbon::today()->setHour($h)->setMinute(0);
                $label = $time->format('h:00 A');
                $skeleton[$label] = ['month' => $label, 'Positive' => 0, 'Negative' => 0, 'Neutral' => 0, 'Mixed' => 0];
            }
            $dateFormat = '%h:00 %p';
        } elseif ($range === 'year' || $range === 'all') {
            for ($m = 1; $m <= 12; $m++) {
                $monthName = Carbon::create(null, $m, 1)->format('M');
                $skeleton[$monthName] = ['month' => $monthName, 'Positive' => 0, 'Negative' => 0, 'Neutral' => 0, 'Mixed' => 0];
            }
            $dateFormat = '%b';
        } elseif ($range === '90_days') {
            // NEW: Build a 90-day skeleton ending today
            $start = (clone $now)->subDays(89)->startOfDay(); // 89 days ago + today = 90 days
            $end = (clone $now)->endOfDay();
            
            while ($start <= $end) {
                $label = $start->format('M d');
                $skeleton[$label] = ['month' => $label, 'Positive' => 0, 'Negative' => 0, 'Neutral' => 0, 'Mixed' => 0];
                $start->addDay();
            }
            $dateFormat = '%b %d';
        } else {
            // Fallback for custom month or current month
            $targetMonth = ($range === 'custom_month' && request('specific_month')) 
                ? Carbon::parse(request('specific_month')) 
                : $now;
            
            $daysInMonth = $targetMonth->daysInMonth;
            for ($d = 1; $d <= $daysInMonth; $d++) {
                $label = $targetMonth->copy()->day($d)->format('M d');
                $skeleton[$label] = ['month' => $label, 'Positive' => 0, 'Negative' => 0, 'Neutral' => 0, 'Mixed' => 0];
            }
            $dateFormat = '%b %d';
        }

        // 2. Fetch recorded sentiment counts from the database
        $query = DB::table('sentiment_analysis')
            ->join('feedback', 'sentiment_analysis.response_id', '=', 'feedback.response_id')
            ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
            ->whereNull('feedback.deleted_at')
            ->select(
                DB::raw("DATE_FORMAT(feedback.submitted_at, '{$dateFormat}') as time_label"),
                'sentiment_analysis.sentiment',
                DB::raw('COUNT(*) as total')
            );

        if ($departmentId !== 'overall') {
            $query->where('forms.department_id', $departmentId);
        }

       // 3. Apply Date Filtering Logic
        if (self::$auditedIdsOverride !== null) {
            $query->whereIn('feedback.response_id', self::$auditedIdsOverride);
        } elseif ($range === '90_days') {
            // Custom filter override to grab exactly the last 90 days
            $query->where('feedback.submitted_at', '>=', Carbon::now()->subDays(89)->startOfDay());
        } else {
            // Standard filter fallback
            self::applyDateFilter($query, 'feedback.submitted_at', $range);
        }

        $rawTrends = $query->groupBy('time_label', 'sentiment_analysis.sentiment')->get();

        // 4. Populate skeleton with actual database totals
        foreach ($rawTrends as $row) {
            $label = $row->time_label;
            if (isset($skeleton[$label])) {
                $sentiment = $row->sentiment;
                if (isset($skeleton[$label][$sentiment])) {
                    $skeleton[$label][$sentiment] = (int) $row->total;
                }
            }
        }

        return array_values($skeleton);
    }

    /**
     * Get office performance metrics (Best to Worst).
     */
    public static function getDepartmentScores($range)
    {
        $departments = DB::table('department')->get();
        $scores = [];

        foreach ($departments as $dept) {
            $query = DB::table('feedback')
                ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
                ->leftJoin('sentiment_analysis', 'feedback.response_id', '=', 'sentiment_analysis.response_id')
                ->whereNull('feedback.deleted_at')
                ->where('forms.department_id', $dept->department_id);

            self::applyDateFilter($query, 'feedback.submitted_at', $range);

            $total = (clone $query)->count();

            if ($total === 0) {
                $score = 0;
            } else {
                // Calculate percentage of Positive + Neutral (non-negative) ratings
                $positiveCount = (clone $query)->whereIn('sentiment_analysis.sentiment', ['Positive', 'Neutral'])->count();
                $score = round(($positiveCount / $total) * 100);
            }

            $shortName = str_replace(['Department of ', 'Office of ', 'College of '], '', $dept->department_name);

            $scores[] = [
                'department_id' => $dept->department_id,
                'name'          => $shortName,
                'full_name'     => $dept->department_name,
                'score'         => $score,
                'total'         => $total,
            ];
        }

        // Sort from Highest (Best) to Lowest (Worst)
        usort($scores, fn($a, $b) => $b['score'] <=> $a['score']);

        return $scores;
    }

    /**
     * Calculate Trends (Current Period vs Previous Period) filtered by department.
     */
    public static function getTrends($range, $departmentId = 'overall')
    {
        if ($range === 'all') {
            return null; 
        }

        $now = Carbon::now();
        $currStart = clone $now; $currEnd = clone $now;
        $prevStart = clone $now; $prevEnd = clone $now;

        switch ($range) {
            case 'today':
                $currStart->startOfDay(); $currEnd->endOfDay();
                $prevStart->subDay()->startOfDay(); $prevEnd->subDay()->endOfDay();
                break;
            case 'week':
                $currStart->startOfWeek(); $currEnd->endOfWeek();
                $prevStart->subWeek()->startOfWeek(); $prevEnd->subWeek()->endOfWeek();
                break;
            case 'month':
                $currStart->startOfMonth(); $currEnd->endOfMonth();
                $prevStart->subMonth()->startOfMonth(); $prevEnd->subMonth()->endOfMonth();
                break;
            case 'year':
                $currStart->startOfYear(); $currEnd->endOfYear();
                $prevStart->subYear()->startOfYear(); $prevEnd->subYear()->endOfYear();
                break;
            case 'custom_date':
                if (!request('specific_date')) return null;
                $date = Carbon::parse(request('specific_date'));
                $currStart = clone $date->startOfDay(); $currEnd = clone $date->endOfDay();
                $prevStart = clone $date->subDay()->startOfDay(); $prevEnd = clone $date->subDay()->endOfDay();
                break;
            case 'custom_month':
                if (!request('specific_month')) return null;
                $date = Carbon::parse(request('specific_month'));
                $currStart = clone $date->startOfMonth(); $currEnd = clone $date->endOfMonth();
                $prevStart = clone $date->subMonth()->startOfMonth(); $prevEnd = clone $date->subMonth()->endOfMonth();
                break;
        }

        $baseFeedback = DB::table('feedback')
            ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
            ->whereNull('feedback.deleted_at');

        if ($departmentId !== 'overall') {
            $baseFeedback->where('forms.department_id', $departmentId);
        }

        $currFeedback = (clone $baseFeedback)->whereBetween('feedback.submitted_at', [$currStart, $currEnd])->count();
        $prevFeedback = (clone $baseFeedback)->whereBetween('feedback.submitted_at', [$prevStart, $prevEnd])->count();

        $getHarassment = function($start, $end) use ($departmentId) {
            $q = DB::table('feedback_answers')
                ->join('feedback', 'feedback_answers.response_id', '=', 'feedback.response_id')
                ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
                ->join('form_fields', 'feedback_answers.field_id', '=', 'form_fields.field_id')
                ->whereNull('feedback.deleted_at')
                ->where('form_fields.field_label', 'LIKE', '%harassment%')
                ->where('feedback_answers.answer_text', 'Yes')
                ->whereBetween('feedback.submitted_at', [$start, $end]);

            if ($departmentId !== 'overall') {
                $q->where('forms.department_id', $departmentId);
            }

            return $q->count();
        };

        return [
            'feedback'   => $currFeedback - $prevFeedback,
            'harassment' => $getHarassment($currStart, $currEnd) - $getHarassment($prevStart, $prevEnd),
            'forms'      => 0 
        ];
    }

    /**
     * Resilient SQD Likert Scale Data query
     */
    public static function getSqdData($range, $departmentId)
    {
        $query = DB::table('feedback_answers')
            ->join('feedback', 'feedback_answers.response_id', '=', 'feedback.response_id')
            ->join('form_fields', 'feedback_answers.field_id', '=', 'form_fields.field_id')
            ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
            ->whereNull('feedback.deleted_at')
            ->where('form_fields.field_label', 'LIKE', '%SQD%') 
            ->select(
                'form_fields.field_label',
                'feedback_answers.answer_text',
                DB::raw('COUNT(*) as count')
            );

        if ($departmentId !== 'overall') {
            $query->where('forms.department_id', $departmentId);
        }

        self::applyDateFilter($query, 'feedback.submitted_at', $range);

        $results = $query->groupBy('form_fields.field_label', 'feedback_answers.answer_text')->get();

        $sqdNames = [
            'SQD0' => 'Satisfaction', 'SQD1' => 'Time', 'SQD2' => 'Requirements',
            'SQD3' => 'Simplicity',   'SQD4' => 'Information', 'SQD5' => 'Fees',
            'SQD6' => 'Fairness',     'SQD7' => 'Courtesy',    'SQD8' => 'Outcome',
        ];

        $textToScore = [
            'strongly agree' => '5', 'agree' => '4', 'neutral' => '3',
            'disagree' => '2', 'strongly disagree' => '1'
        ];

        $formatted = [];
        foreach ($results as $row) {
            preg_match('/SQD[0-8]/i', $row->field_label, $matches);
            if (empty($matches)) continue;
            
            $sqdKey = strtoupper($matches[0]);
            $rawAnswer = trim($row->answer_text);

            $score = null;
            if (preg_match('/^[1-5]/', $rawAnswer, $scoreMatch)) {
                $score = $scoreMatch[0];
            } elseif (isset($textToScore[strtolower($rawAnswer)])) {
                $score = $textToScore[strtolower($rawAnswer)];
            }

            if (!$score) continue;

            if (!isset($formatted[$sqdKey])) {
                $name = isset($sqdNames[$sqdKey]) ? $sqdKey . ': ' . $sqdNames[$sqdKey] : $sqdKey;
                $formatted[$sqdKey] = ['name' => $name, '5' => 0, '4' => 0, '3' => 0, '2' => 0, '1' => 0];
            }
            
            $formatted[$sqdKey][$score] += (int) $row->count;
        }

        return array_values($formatted);
    }

    /**
     * Resilient Demographics query with strict label and value matching.
     */
    public static function getDemographics($range, $departmentId, $searchKeyword)
    {
        $query = DB::table('feedback_answers')
            ->join('feedback', 'feedback_answers.response_id', '=', 'feedback.response_id')
            ->join('form_fields', 'feedback_answers.field_id', '=', 'form_fields.field_id')
            ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
            ->whereNull('feedback.deleted_at')
            // Using COUNT(DISTINCT) is an extra safety measure to prevent row duplication
            ->select('feedback_answers.answer_text as name', DB::raw('COUNT(DISTINCT feedback.response_id) as value'));

        $keyword = strtolower(trim($searchKeyword));

        if ($keyword === 'transaction' || $keyword === 'transaction type') {
            $query->where('form_fields.field_label', 'Transaction Type')
                  ->whereIn('feedback_answers.answer_text', ['Internal', 'External']);
        } elseif ($keyword === 'sex') {
            $query->where('form_fields.field_label', 'Sex')
                  ->whereIn('feedback_answers.answer_text', ['Male', 'Female']);
        } elseif ($keyword === 'client') {
            // FIX: Restrict strictly to 'Client Classification' to prevent double-counting
            // answers if the form also contains a separate 'Client Type' question.
            $query->where('form_fields.field_label', 'LIKE', '%Client Classification%');
        } elseif ($keyword === 'region') {
            $query->where(function ($q) {
                $q->where('form_fields.field_label', 'like', '%region of residence%')
                  ->orWhere('form_fields.field_label', 'like', '%region%');
            });
        } else {
            $query->where('form_fields.field_label', 'LIKE', '%' . $searchKeyword . '%');
        }

        if ($departmentId !== 'overall') {
            $query->where('forms.department_id', $departmentId);
        }

        self::applyDateFilter($query, 'feedback.submitted_at', $range);

        $results = $query->whereNotNull('feedback_answers.answer_text')
                         ->where('feedback_answers.answer_text', '!=', '')
                         ->groupBy('feedback_answers.answer_text');

        // Apply ranking and limit for open-text demographics like Region
        if ($keyword === 'region') {
            $regionMap = [
                'ncr'                                              => 'NCR - National Capital Region',
                'national capital region'                          => 'NCR - National Capital Region',
                'metro manila'                                     => 'NCR - National Capital Region',
                'car'                                              => 'CAR - Cordillera Administrative Region',
                'cordillera administrative region'                 => 'CAR - Cordillera Administrative Region',
                'region i'                                         => 'Region I - Ilocos Region',
                'region 1'                                         => 'Region I - Ilocos Region',
                'ilocos region'                                    => 'Region I - Ilocos Region',
                'region ii'                                        => 'Region II - Cagayan Valley',
                'region 2'                                         => 'Region II - Cagayan Valley',
                'cagayan valley'                                   => 'Region II - Cagayan Valley',
                'region iii'                                       => 'Region III - Central Luzon',
                'region 3'                                         => 'Region III - Central Luzon',
                'central luzon'                                    => 'Region III - Central Luzon',
                'region iv-a'                                      => 'Region IV-A - CALABARZON',
                'region 4a'                                        => 'Region IV-A - CALABARZON',
                'region 4-a'                                       => 'Region IV-A - CALABARZON',
                'calabarzon'                                       => 'Region IV-A - CALABARZON',
                'region iv-b'                                      => 'Region IV-B - MIMAROPA',
                'region 4b'                                        => 'Region IV-B - MIMAROPA',
                'region 4-b'                                       => 'Region IV-B - MIMAROPA',
                'mimaropa'                                         => 'Region IV-B - MIMAROPA',
                'mimaropa region'                                  => 'Region IV-B - MIMAROPA',
                'region v'                                         => 'Region V - Bicol Region',
                'region 5'                                         => 'Region V - Bicol Region',
                'bicol region'                                     => 'Region V - Bicol Region',
                'region vi'                                        => 'Region VI - Western Visayas',
                'region 6'                                         => 'Region VI - Western Visayas',
                'western visayas'                                  => 'Region VI - Western Visayas',
                'region vii'                                       => 'Region VII - Central Visayas',
                'region 7'                                         => 'Region VII - Central Visayas',
                'central visayas'                                  => 'Region VII - Central Visayas',
                'region viii'                                      => 'Region VIII - Eastern Visayas',
                'region 8'                                         => 'Region VIII - Eastern Visayas',
                'eastern visayas'                                  => 'Region VIII - Eastern Visayas',
                'region ix'                                        => 'Region IX - Zamboanga Peninsula',
                'region 9'                                         => 'Region IX - Zamboanga Peninsula',
                'zamboanga peninsula'                              => 'Region IX - Zamboanga Peninsula',
                'region x'                                         => 'Region X - Northern Mindanao',
                'region 10'                                        => 'Region X - Northern Mindanao',
                'northern mindanao'                                => 'Region X - Northern Mindanao',
                'region xi'                                        => 'Region XI - Davao Region',
                'region 11'                                        => 'Region XI - Davao Region',
                'davao region'                                     => 'Region XI - Davao Region',
                'region xii'                                       => 'Region XII - SOCCSKSARGEN',
                'region 12'                                        => 'Region XII - SOCCSKSARGEN',
                'soccsksargen'                                     => 'Region XII - SOCCSKSARGEN',
                'region xiii'                                      => 'Region XIII - Caraga',
                'region 13'                                        => 'Region XIII - Caraga',
                'caraga'                                           => 'Region XIII - Caraga',
                'barmm'                                            => 'BARMM',
                'bangsamoro autonomous region in muslim mindanao'  => 'BARMM',
                'armm'                                             => 'BARMM',
                'nir'                                              => 'NIR - Negros Island Region',
                'negros island region'                             => 'NIR - Negros Island Region',
            ];

            $merged = [];
            foreach ($results->get() as $item) {
                $rawName = trim((string) $item->name);
                $normalizedKey = strtolower(preg_replace('/\s+/', ' ', $rawName));
                $canonical = $regionMap[$normalizedKey] ?? $rawName;

                if (!isset($merged[$canonical])) {
                    $merged[$canonical] = [
                        'name'  => $canonical,
                        'value' => 0,
                    ];
                }
                $merged[$canonical]['value'] += (int) $item->value;
            }

            return collect(array_values($merged))
                ->sortByDesc('value')
                ->take(8)
                ->values();
        }

        return $results->get()->map(function ($item) {
            return [
                'name'  => trim($item->name),
                'value' => (int) $item->value,
            ];
        });
    }

    /**
     * Get Citizen's Charter (CC) Awareness, Visibility, and Helpfulness rates.
     */
    public static function getCcMetrics($range, $departmentId)
    {
        $query = DB::table('feedback_answers')
            ->join('feedback', 'feedback_answers.response_id', '=', 'feedback.response_id')
            ->join('form_fields', 'feedback_answers.field_id', '=', 'form_fields.field_id')
            ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
            ->whereNull('feedback.deleted_at')
            ->where('form_fields.field_label', 'LIKE', '%CC%')
            ->select('form_fields.field_label', 'feedback_answers.answer_text');

        if ($departmentId !== 'overall') {
            $query->where('forms.department_id', $departmentId);
        }

        self::applyDateFilter($query, 'feedback.submitted_at', $range);
        $rows = $query->get();

        $cc1Total = 0; $cc1Aware = 0;
        $cc2Total = 0; $cc2Visible = 0;
        $cc3Total = 0; $cc3Helpful = 0;

        foreach ($rows as $row) {
            $label = $row->field_label;
            $ans = strtolower(trim($row->answer_text));

            if (stripos($label, 'CC1') !== false) {
                $cc1Total++;
                if (preg_match('/^[1-3]/', $ans) || stripos($ans, 'know') !== false || stripos($ans, 'learned') !== false) {
                    if (stripos($ans, 'do not know') === false) {
                        $cc1Aware++;
                    }
                }
            }

            if (stripos($label, 'CC2') !== false && $ans !== 'n/a' && $ans !== '5. n/a') {
                $cc2Total++;
                if (stripos($ans, 'easy to see') !== false) {
                    $cc2Visible++;
                }
            }

            if (stripos($label, 'CC3') !== false && $ans !== 'n/a' && $ans !== '5. n/a') {
                $cc3Total++;
                if (stripos($ans, 'helped') !== false && stripos($ans, 'did not help') === false) {
                    $cc3Helpful++;
                }
            }
        }

        return [
            'awareness_rate'   => $cc1Total > 0 ? round(($cc1Aware / $cc1Total) * 100) : 0,
            'visibility_rate'  => $cc2Total > 0 ? round(($cc2Visible / $cc2Total) * 100) : 0,
            'helpfulness_rate' => $cc3Total > 0 ? round(($cc3Helpful / $cc3Total) * 100) : 0,
            'total_responses'  => max($cc1Total, $cc2Total, $cc3Total),
        ];
    }

   /**
     * Get top recurring complaint terms strictly from negative/mixed sentiment comments.
     */
    public static function getTopRecurringWords($range, $departmentId)
    {
        $query = DB::table('feedback_answers')
            ->join('feedback', 'feedback_answers.response_id', '=', 'feedback.response_id')
            ->join('form_fields', 'feedback_answers.field_id', '=', 'form_fields.field_id')
            ->join('forms', 'feedback.form_id', '=', 'forms.form_id')
            ->join('sentiment_analysis', 'feedback.response_id', '=', 'sentiment_analysis.response_id')
            ->whereNull('feedback.deleted_at')
            ->whereIn('sentiment_analysis.sentiment', ['Negative', 'Mixed']) // Only analyze Negative or Mixed feedback
            ->where(function ($q) {
                // STRICT INCLUSION: Only look at general remarks/complaints (exclude harassment details)
                $q->where('form_fields.field_label', 'LIKE', '%Suggestions%')
                  ->orWhere('form_fields.field_label', 'LIKE', '%Comments%')
                  ->orWhere('form_fields.field_label', 'LIKE', '%Remarks%');
            })
            ->whereNotNull('feedback_answers.answer_text')
            ->where('feedback_answers.answer_text', '!=', '')
            ->where('feedback_answers.answer_text', 'NOT LIKE', '%N/A%')
            ->where('feedback_answers.answer_text', 'NOT LIKE', '%none%');

        if ($departmentId !== 'overall') {
            $query->where('forms.department_id', $departmentId);
        }

        self::applyDateFilter($query, 'feedback.submitted_at', $range);

        $answers = $query->pluck('feedback_answers.answer_text');

        $stopwords = [
            'ang', 'ng', 'sa', 'mga', 'na', 'at', 'po', 'opo', 'ay', 'ko', 'mo', 'ni', 
            'kami', 'namin', 'sila', 'nila', 'ito', 'iyon', 'yan', 'yon', 'para', 'pero', 
            'the', 'and', 'is', 'in', 'to', 'of', 'for', 'it', 'on', 'with', 'as', 'at', 
            'was', 'by', 'an', 'be', 'this', 'that', 'from', 'n/a', 'none', 'wala', 'hindi',
            'student', 'citizen', 'internal', 'external', 'male', 'female', 'yes', 'no'
        ];

        $wordCounts = [];

        foreach ($answers as $text) {
            if (empty($text) || is_numeric($text)) continue;

            $cleanText = preg_replace('/[^\p{L}\p{N}\s]/u', '', mb_strtolower($text));
            $words = preg_split('/\s+/', $cleanText, -1, PREG_SPLIT_NO_EMPTY);

            foreach ($words as $word) {
                if (mb_strlen($word) < 4 || in_array($word, $stopwords)) continue;
                $wordCounts[$word] = ($wordCounts[$word] ?? 0) + 1;
            }
        }
        $recurringCounts = array_filter($wordCounts, function ($count) {
            return $count >= 2;
        });
        arsort($recurringCounts);

        $result = [];
        foreach (array_slice($recurringCounts, 0, 8, true) as $word => $count) {
            $result[] = ['word' => ucfirst($word), 'count' => $count];
        }

        return $result;
    }

    /**
     * Mass clear all harassment notifications based on the user's role.
     */
   public static function clearAllHarassmentNotifications($role)
    {
        $ids = DB::table('feedback')
            ->join('feedback_answers', 'feedback.response_id', '=', 'feedback_answers.response_id')
            ->join('form_fields', 'feedback_answers.field_id', '=', 'form_fields.field_id')
            ->whereNull('feedback.deleted_at')
            ->where('form_fields.field_label', 'LIKE', '%harassment%')
            ->where('feedback_answers.answer_text', 'Yes')
            ->pluck('feedback.response_id');

        if ($role === 'superadmin') {
            DB::table('feedback')->whereIn('response_id', $ids)->update(['is_notified_superadmin' => true]);
        } else {
            DB::table('feedback')->whereIn('response_id', $ids)->update(['is_notified_committee' => true]);
        }
    }

   /**
     * Build the base Feedback Datastore query with RBAC scoping, search,
     * sentiment, department, and one-click preset filters.
     */
    private static function buildDatastoreQuery($user, array $filters)
    {
        $rawRole = strtolower(trim($user->role ?? ''));
        $isSuperAdmin = $rawRole === 'superadmin';
        $isFeedbackCommittee = $rawRole === 'feedback committee' || $rawRole === 'feedbackcommittee';

        $keyword = $filters['search'] ?? null;
        $sentiment = $filters['sentiment'] ?? null;
        $preset = $filters['preset'] ?? null;
        $department = $filters['department'] ?? null;

        $query = DB::table('feedback')
            ->leftJoin('forms', 'feedback.form_id', '=', 'forms.form_id')
            ->leftJoin('department', 'forms.department_id', '=', 'department.department_id')
            ->leftJoin('sentiment_analysis', 'feedback.response_id', '=', 'sentiment_analysis.response_id')
            ->whereNull('feedback.deleted_at')
            ->select(
                'feedback.*',
                DB::raw('COALESCE(department.department_name, "Unknown/Deleted Office") as department_name'),
                'sentiment_analysis.sentiment',
                'sentiment_analysis.confidence_score as sentiment_score'
            );

        if (!$isSuperAdmin && !$isFeedbackCommittee) {
            $query->where('forms.department_id', $user->department_id);
        } elseif (!empty($department)) {
            $query->where('department.department_name', $department);
        }

        if (!empty($keyword)) {
            $trimmedKeyword = trim($keyword);
            $like = '%' . $trimmedKeyword . '%';
            $kwLower = strtolower($trimmedKeyword);

            $query->where(function ($q) use ($like, $kwLower) {
                $q->where('feedback.control_number', 'LIKE', $like)
                  ->orWhere('feedback.response_id', 'LIKE', $like)
                  ->orWhere('department.department_name', 'LIKE', $like)
                  ->orWhere('feedback.submitted_at', 'LIKE', $like)
                  ->orWhereRaw("DATE_FORMAT(feedback.submitted_at, '%b %e, %Y %h:%i %p') LIKE ?", [$like])
                  ->orWhereRaw("DATE_FORMAT(feedback.submitted_at, '%b %d, %Y') LIKE ?", [$like])
                  ->orWhereRaw("DATE_FORMAT(feedback.submitted_at, '%M %e, %Y') LIKE ?", [$like])
                  ->orWhere('sentiment_analysis.sentiment', 'LIKE', $like)
                  ->orWhere('sentiment_analysis.confidence_score', 'LIKE', $like)
                  ->orWhereExists(function ($sub) use ($like) {
                      $sub->select(DB::raw(1))
                          ->from('feedback_answers')
                          ->whereColumn('feedback_answers.response_id', 'feedback.response_id')
                          ->where('feedback_answers.answer_text', 'LIKE', $like);
                  });

                if (str_contains('pending analysis', $kwLower)) {
                    $q->orWhereNull('sentiment_analysis.sentiment');
                }

                if (str_contains('reported', $kwLower) || str_contains('harassment', $kwLower)) {
                    $q->orWhereExists(function ($sub) {
                        $sub->select(DB::raw(1))
                            ->from('feedback_answers as fa')
                            ->join('form_fields as ff', 'fa.field_id', '=', 'ff.field_id')
                            ->whereColumn('fa.response_id', 'feedback.response_id')
                            ->where('ff.field_label', 'LIKE', '%harassment%')
                            ->where('ff.field_label', 'NOT LIKE', '%detail%')
                            ->where('ff.field_label', 'NOT LIKE', '%if yes%')
                            ->whereRaw("LOWER(TRIM(fa.answer_text)) = 'yes'");
                    });
                }

                if ($kwLower === 'none') {
                    $q->orWhereNotExists(function ($sub) {
                        $sub->select(DB::raw(1))
                            ->from('feedback_answers as fa')
                            ->join('form_fields as ff', 'fa.field_id', '=', 'ff.field_id')
                            ->whereColumn('fa.response_id', 'feedback.response_id')
                            ->where('ff.field_label', 'LIKE', '%harassment%')
                            ->where('ff.field_label', 'NOT LIKE', '%detail%')
                            ->where('ff.field_label', 'NOT LIKE', '%if yes%')
                            ->whereRaw("LOWER(TRIM(fa.answer_text)) = 'yes'");
                    });
                }
            });
        }

        if (!empty($sentiment)) {
            $query->where('sentiment_analysis.sentiment', $sentiment);
        }

        if (!empty($preset)) {
            switch ($preset) {
                case 'harassment':
                    $query->whereExists(function ($sub) {
                        $sub->select(DB::raw(1))
                            ->from('feedback_answers as fa')
                            ->join('form_fields as ff', 'fa.field_id', '=', 'ff.field_id')
                            ->whereColumn('fa.response_id', 'feedback.response_id')
                            ->where('ff.field_label', 'LIKE', '%harassment%')
                            ->where('ff.field_label', 'NOT LIKE', '%detail%')
                            ->where('ff.field_label', 'NOT LIKE', '%if yes%')
                            ->whereRaw("LOWER(TRIM(fa.answer_text)) = 'yes'");
                    });
                    break;

                case 'needs_attention':
                    $query->whereIn('sentiment_analysis.sentiment', ['Negative', 'Mixed']);
                    break;

                case 'with_remarks':
                    $query->whereExists(function ($sub) {
                        $sub->select(DB::raw(1))
                            ->from('feedback_answers as fa')
                            ->join('form_fields as ff', 'fa.field_id', '=', 'ff.field_id')
                            ->whereColumn('fa.response_id', 'feedback.response_id')
                            ->where(function ($q) {
                                $q->where('ff.field_label', 'LIKE', '%Suggestions%')
                                  ->orWhere('ff.field_label', 'LIKE', '%Comments%')
                                  ->orWhere('ff.field_label', 'LIKE', '%Remarks%');
                            })
                            ->whereNotNull('fa.answer_text')
                            ->whereRaw("TRIM(fa.answer_text) != ''")
                            ->whereRaw("LOWER(TRIM(fa.answer_text)) NOT IN ('n/a', 'none', 'wala', 'no', '-')");
                    });
                    break;

                case 'low_sqd':
                    $query->whereExists(function ($sub) {
                        $sub->select(DB::raw(1))
                            ->from('feedback_answers as fa')
                            ->join('form_fields as ff', 'fa.field_id', '=', 'ff.field_id')
                            ->whereColumn('fa.response_id', 'feedback.response_id')
                            ->where('ff.field_label', 'LIKE', '%SQD%')
                            ->where(function ($sq) {
                                $sq->whereIn(DB::raw("LOWER(TRIM(fa.answer_text))"), ['1', '2', 'strongly disagree', 'disagree'])
                                   ->orWhere('fa.answer_text', 'LIKE', '1%')
                                   ->orWhere('fa.answer_text', 'LIKE', '2%');
                            });
                    });
                    break;

                case 'today':
                    $query->whereDate('feedback.submitted_at', Carbon::today()->toDateString());
                    break;
            }
        }

        return $query;
    }

    /**
     * Get paginated feedback datastore with mapped answers.
     */
    public static function getPaginatedDatastore($user, array $filters, $perPage = 10)
    {
        $feedbacks = self::buildDatastoreQuery($user, $filters)
            ->orderBy('feedback.submitted_at', 'desc')
            ->paginate($perPage)
            ->withQueryString();

        $feedbacks->getCollection()->transform(function ($feedback) {
            $answers = DB::table('feedback_answers')
                ->join('form_fields', 'feedback_answers.field_id', '=', 'form_fields.field_id')
                ->where('feedback_answers.response_id', $feedback->response_id)
                ->pluck('feedback_answers.answer_text', 'form_fields.field_label')
                ->toArray();

            $feedback->answers = (object) $answers;
            return $feedback;
        });

        return $feedbacks;
    }

    /**
     * Get ALL matching feedback datastore rows (unpaginated) for printing.
     */
    public static function getDatastoreForPrint($user, array $filters)
    {
        $rows = self::buildDatastoreQuery($user, $filters)
            ->orderBy('feedback.submitted_at', 'desc')
            ->get();

        $responseIds = $rows->pluck('response_id')->all();

        $harassmentIds = !empty($responseIds)
            ? DB::table('feedback_answers as fa')
                ->join('form_fields as ff', 'fa.field_id', '=', 'ff.field_id')
                ->whereIn('fa.response_id', $responseIds)
                ->where('ff.field_label', 'LIKE', '%harassment%')
                ->where('ff.field_label', 'NOT LIKE', '%detail%')
                ->where('ff.field_label', 'NOT LIKE', '%if yes%')
                ->whereRaw("LOWER(TRIM(fa.answer_text)) = 'yes'")
                ->pluck('fa.response_id')
                ->flip()
            : collect();

        return $rows->map(function ($row) use ($harassmentIds) {
            $row->has_harassment = $harassmentIds->has($row->response_id);
            return $row;
        });
    }
}