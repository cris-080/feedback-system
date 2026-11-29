<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('audit_logs', function (Blueprint $table) {
            $table->boolean('is_cleared_by_superadmin')->default(false)->after('created_at')->index();
            $table->boolean('is_cleared_by_committee')->default(false)->after('is_cleared_by_superadmin')->index();
        });

        // Preserve any logs previously cleared by SuperAdmin via SoftDeletes
        DB::table('audit_logs')
            ->whereNotNull('deleted_at')
            ->update(['is_cleared_by_superadmin' => true]);
    }

    public function down(): void
    {
        Schema::table('audit_logs', function (Blueprint $table) {
            $table->dropIndex(['is_cleared_by_superadmin']);
            $table->dropIndex(['is_cleared_by_committee']);
            $table->dropColumn(['is_cleared_by_superadmin', 'is_cleared_by_committee']);
        });
    }
};