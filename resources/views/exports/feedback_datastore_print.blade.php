<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CLSU Feedback Datastore — {{ $presetLabel }}</title>
    <style>
        @page {
            size: A4 portrait;
            margin: 14mm;
        }
        * {
            box-sizing: border-box;
        }
        body {
            margin: 0;
            padding: 20px;
            font-family: Arial, Helvetica, sans-serif;
            color: #111827;
            background: #f3f4f6;
        }
        .no-print {
            max-width: 960px;
            margin: 0 auto 16px auto;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #ffffff;
            border: 1px solid #d1d5db;
            border-radius: 10px;
            padding: 12px 16px;
        }
        .btn {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            border: none;
            cursor: pointer;
            text-decoration: none;
        }
        .btn-primary {
            background: #009639;
            color: #ffffff;
        }
        .btn-primary:hover {
            background: #1E6031;
        }
        .btn-secondary {
            background: #e5e7eb;
            color: #374151;
        }
        .sheet {
            max-width: 960px;
            margin: 0 auto;
            background: #ffffff;
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            padding: 28px 32px;
        }
        .header {
            border-bottom: 3px solid #009639;
            padding-bottom: 14px;
            margin-bottom: 18px;
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            gap: 16px;
        }
        .header h1 {
            margin: 2px 0 4px 0;
            font-size: 20px;
            color: #1E6031;
        }
        .header .sub {
            margin: 0;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: #6b7280;
            font-weight: 700;
        }
        .meta-right {
            text-align: right;
            font-size: 11px;
            color: #4b5563;
            line-height: 1.5;
        }
        .filter-bar {
            background: #f9fafb;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            padding: 10px 14px;
            margin-bottom: 18px;
            display: flex;
            flex-wrap: wrap;
            gap: 12px 24px;
            font-size: 12px;
        }
        .filter-item strong {
            color: #374151;
        }
        .filter-item span {
            color: #111827;
            font-weight: 600;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 12px;
        }
        thead th {
            background: #009639;
            color: #ffffff;
            text-transform: uppercase;
            font-size: 10px;
            letter-spacing: 0.6px;
            padding: 10px 10px;
            text-align: left;
            border: 1px solid #009639;
        }
        thead th.center,
        tbody td.center {
            text-align: center;
        }
        tbody td {
            padding: 10px;
            border-bottom: 1px solid #e5e7eb;
            vertical-align: middle;
        }
        tbody tr.harassment-row {
            background-color: #fef2f2;
        }
        .office-pill {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 6px;
            background: #eff6ff;
            color: #1d4ed8;
            border: 1px solid #dbeafe;
            font-size: 11px;
            font-weight: 600;
        }
        .badge {
            display: inline-block;
            padding: 3px 8px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: 700;
            border: 1px solid #d1d5db;
        }
        .badge-positive { background: #f0fdf4; color: #15803d; border-color: #bbf7d0; }
        .badge-negative { background: #fef2f2; color: #b91c1c; border-color: #fecaca; }
        .badge-neutral  { background: #f3f4f6; color: #374151; border-color: #e5e7eb; }
        .badge-reported { background: #fee2e2; color: #991b1b; border-color: #fecaca; }
        .confidence {
            display: block;
            margin-top: 3px;
            font-size: 10px;
            color: #6b7280;
        }
        .muted {
            color: #9ca3af;
            font-style: italic;
        }
        .footer {
            margin-top: 18px;
            padding-top: 10px;
            border-top: 1px solid #e5e7eb;
            display: flex;
            justify-content: space-between;
            font-size: 11px;
            color: #6b7280;
        }
        @media print {
            body {
                background: #ffffff;
                padding: 0;
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }
            .no-print {
                display: none !important;
            }
            .sheet {
                border: none;
                border-radius: 0;
                padding: 0;
                max-width: 100%;
            }
            thead {
                display: table-header-group;
            }
            tr {
                page-break-inside: avoid;
            }
        }
    </style>
</head>
<body>
    <div class="no-print">
        <div style="font-size: 13px; font-weight: 700; color: #374151;">
            Print Preview — {{ $feedbacks->count() }} matching {{ $feedbacks->count() === 1 ? 'result' : 'results' }}
        </div>
        <div style="display: flex; gap: 8px;">
            <button type="button" class="btn btn-primary" onclick="window.print()">Print / Save PDF</button>
            <button type="button" class="btn btn-secondary" onclick="window.close()">Close</button>
        </div>
    </div>

    <div class="sheet">
        <div class="header">
            <div>
                <p class="sub">Central Luzon State University • Feedback Management System</p>
                <h1>Feedback Datastore Filtered Report</h1>
            </div>
            <div class="meta-right">
                <div><strong>Printed:</strong> {{ $generatedAt }}</div>
                <div><strong>Prepared by:</strong> {{ $generatedBy }}@if($generatedRole) ({{ $generatedRole }})@endif</div>
            </div>
        </div>

        <div class="filter-bar">
            <div class="filter-item"><strong>Quick View:</strong> <span>{{ $presetLabel }}</span></div>
            <div class="filter-item"><strong>Office / Dept:</strong> <span>{{ $departmentScope }}</span></div>
            <div class="filter-item"><strong>Sentiment:</strong> <span>{{ $sentimentFilter !== '' ? $sentimentFilter : 'All Sentiments' }}</span></div>
            @if($searchQuery !== '')
                <div class="filter-item"><strong>Search:</strong> <span>"{{ $searchQuery }}"</span></div>
            @endif
            <div class="filter-item"><strong>Total Results:</strong> <span>{{ $feedbacks->count() }}</span></div>
        </div>

        <table>
            <thead>
                <tr>
                    <th style="width: 24%;">Control Number</th>
                    <th style="width: 32%;">Department / Office</th>
                    <th style="width: 20%;">Date &amp; Time Submitted</th>
                    <th class="center" style="width: 11%;">Harassment</th>
                    <th class="center" style="width: 13%;">Sentiment Analysis</th>
                </tr>
            </thead>
            <tbody>
                @forelse ($feedbacks as $item)
                    @php
                        $sentimentLower = strtolower((string) ($item->sentiment ?? ''));
                        $badgeClass = $sentimentLower === 'positive'
                            ? 'badge-positive'
                            : ($sentimentLower === 'negative' ? 'badge-negative' : 'badge-neutral');
                        $submittedFormatted = $item->submitted_at
                            ? \Carbon\Carbon::parse($item->submitted_at, 'UTC')->setTimezone('Asia/Manila')->format('M j, Y, h:i A')
                            : 'N/A';
                    @endphp
                    <tr class="{{ $item->has_harassment ? 'harassment-row' : '' }}">
                        <td style="font-weight: 700; white-space: nowrap;">{{ $item->control_number }}</td>
                        <td><span class="office-pill">{{ $item->department_name }}</span></td>
                        <td style="white-space: nowrap; color: #4b5563;">{{ $submittedFormatted }}</td>
                        <td class="center">
                            @if ($item->has_harassment)
                                <span class="badge badge-reported">Reported</span>
                            @else
                                <span style="color: #6b7280;">None</span>
                            @endif
                        </td>
                        <td class="center">
                            @if ($item->sentiment)
                                <span class="badge {{ $badgeClass }}">{{ ucfirst($item->sentiment) }}</span>
                                @if ($item->sentiment_score !== null)
                                    <span class="confidence">{{ number_format((float) $item->sentiment_score, 1) }}% Confidence</span>
                                @endif
                            @else
                                <span class="muted">Pending Analysis</span>
                            @endif
                        </td>
                    </tr>
                @empty
                    <tr>
                        <td colspan="5" class="center" style="padding: 28px; color: #6b7280;">
                            No feedback submissions match the selected filters.
                        </td>
                    </tr>
                @endforelse
            </tbody>
        </table>

        <div class="footer">
            <span>CLSU ARTA Client Satisfaction Measurement (CSM) Datastore</span>
            <span>Showing {{ $feedbacks->count() }} of {{ $feedbacks->count() }} filtered {{ $feedbacks->count() === 1 ? 'result' : 'results' }}</span>
        </div>
    </div>

    <script>
        window.addEventListener('load', function () {
            if (window.self === window.top) {
                window.print();
            }
        });
    </script>
</body>
</html>