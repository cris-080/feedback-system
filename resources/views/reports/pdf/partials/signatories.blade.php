@php
    $prepared  = $signatories['prepared_by'] ?? ['full_name' => '', 'designation' => '(Unit Head)'];
    $reviewed  = $signatories['reviewed_by'] ?? ['full_name' => '', 'designation' => '(Dean/Director)'];
    $attested  = $signatories['attested_by'] ?? ['full_name' => '', 'designation' => 'Program (VP)'];
    $president = $signatories['president']   ?? ['full_name' => '', 'designation' => 'President'];
@endphp

<table class="signatories">
    <tr>
        <td>
            <div class="sig-role-label">Prepared by:</div>
            <div class="sig-space"></div>
            <div class="sig-name">{{ $prepared['full_name'] !== '' ? $prepared['full_name'] : "\u{00A0}" }}</div>
            <div class="sig-designation">{{ $prepared['designation'] }}</div>
        </td>
        <td>
            <div class="sig-role-label">Attested:</div>
            <div class="sig-space"></div>
            <div class="sig-name">{{ $attested['full_name'] !== '' ? $attested['full_name'] : "\u{00A0}" }}</div>
            <div class="sig-designation">{{ $attested['designation'] }}</div>
        </td>
    </tr>
    <tr>
        <td>
            <div class="sig-role-label">Reviewed by:</div>
            <div class="sig-space"></div>
            <div class="sig-name">{{ $reviewed['full_name'] !== '' ? $reviewed['full_name'] : "\u{00A0}" }}</div>
            <div class="sig-designation">{{ $reviewed['designation'] }}</div>
        </td>
        <td>
            <div class="sig-role-label">&nbsp;</div>
            <div class="sig-space"></div>
            <div class="sig-name">{{ $president['full_name'] !== '' ? $president['full_name'] : "\u{00A0}" }}</div>
            <div class="sig-designation">{{ $president['designation'] }}</div>
        </td>
    </tr>
</table>