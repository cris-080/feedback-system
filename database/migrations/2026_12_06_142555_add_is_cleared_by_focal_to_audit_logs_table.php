<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('audit_logs', function (Blueprint $table) {
            if (!Schema::hasColumn('audit_logs', 'is_cleared_by_focal')) {
                $table->boolean('is_cleared_by_focal')
                    ->default(false)
                    ->after('is_cleared_by_committee');
            }
        });
    }

    public function down(): void
    {
        Schema::table('audit_logs', function (Blueprint $table) {
            if (Schema::hasColumn('audit_logs', 'is_cleared_by_focal')) {
                $table->dropColumn('is_cleared_by_focal');
            }
        });
    }
};