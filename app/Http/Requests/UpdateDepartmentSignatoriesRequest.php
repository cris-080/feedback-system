<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class UpdateDepartmentSignatoriesRequest extends FormRequest
{
    public function authorize(): bool
    {
        $user = $this->user();
        if (!$user) {
            return false;
        }

        $role = strtolower(trim((string) ($user->role ?? '')));

        return in_array($role, ['superadmin', 'feedback committee', 'feedbackcommittee'], true);
    }

    public function rules(): array
    {
        return [
            'department_id'           => 'nullable|integer',
            'prepared_by'             => 'nullable|array',
            'prepared_by.full_name'   => 'nullable|string|max:255',
            'prepared_by.designation' => 'nullable|string|max:255',
            'reviewed_by'             => 'nullable|array',
            'reviewed_by.full_name'   => 'nullable|string|max:255',
            'reviewed_by.designation' => 'nullable|string|max:255',
            'attested_by'             => 'nullable|array',
            'attested_by.full_name'   => 'nullable|string|max:255',
            'attested_by.designation' => 'nullable|string|max:255',
            'president'               => 'nullable|array',
            'president.full_name'     => 'nullable|string|max:255',
            'president.designation'   => 'nullable|string|max:255',
        ];
    }
}