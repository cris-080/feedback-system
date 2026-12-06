<?php

namespace App\Http\Requests;

use Illuminate\Foundation\Http\FormRequest;

class ManageInstitutionalSignatoryRequest extends FormRequest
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
        $isPresidentRoute = str_contains((string) $this->route()?->getName(), 'president');

        return [
            'full_name'   => ($isPresidentRoute ? 'nullable' : 'required') . '|string|max:255',
            'designation' => 'nullable|string|max:255',
        ];
    }
}