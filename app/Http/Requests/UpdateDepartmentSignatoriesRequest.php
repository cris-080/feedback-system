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

        if (in_array($role, ['superadmin', 'feedback committee', 'feedbackcommittee'], true)) {
            return true;
        }

        // Focal Persons may only edit their own department and cannot assign Program VPs or institutional roles
        if (!$user->department_id) {
            return false;
        }

        if ($this->has('vp_signatory_id') || $this->has('attested_by') || $this->has('president')) {
            return false;
        }

        return (int) $this->input('department_id') === (int) $user->department_id;
    }

    public function rules(): array
    {
        return [
            'department_id'           => 'required|integer|exists:department,department_id',
            'prepared_by'             => 'nullable|array',
            'prepared_by.full_name'   => 'nullable|string|max:255',
            'prepared_by.designation' => 'nullable|string|max:255',
            'reviewed_by'             => 'nullable|array',
            'reviewed_by.full_name'   => 'nullable|string|max:255',
            'reviewed_by.designation' => 'nullable|string|max:255',
            'vp_signatory_id'         => 'nullable|integer|exists:signatories,id',
        ];
    }
}