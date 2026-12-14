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

        if (in_array($role, ['focal person', 'focalperson'], true)) {
            $userDeptId = (int) ($user->department_id ?? 0);
            if ($userDeptId <= 0) {
                return false;
            }

            if ($this->filled('department_id') && (int) $this->input('department_id') !== $userDeptId) {
                return false;
            }

            return true;
        }

        return false;
    }

    public function rules(): array
    {
        return [
            'department_id'           => 'nullable|integer|exists:department,department_id',
            'fields'                  => 'nullable|array',
            'fields.*.key'            => 'required_with:fields|string|max:100',
            'fields.*.label'          => 'required_with:fields|string|max:200',
            'fields.*.full_name'      => 'nullable|string|max:255',
            'fields.*.designation'    => 'nullable|string|max:255',
            'fields.*.is_custom'      => 'nullable|boolean',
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