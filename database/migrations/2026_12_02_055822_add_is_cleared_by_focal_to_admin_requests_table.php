<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (!Schema::hasColumn('admin_requests', 'is_cleared_by_focal')) {
            Schema::table('admin_requests', function (Blueprint $table) {
                $table->boolean('is_cleared_by_focal')
                    ->default(false)
                    ->after('is_cleared_by_committee');
            });
        }
    }

    public function down(): void
    {
        if (Schema::hasColumn('admin_requests', 'is_cleared_by_focal')) {
            Schema::table('admin_requests', function (Blueprint $table) {
                $table->dropColumn('is_cleared_by_focal');
            });
        }
    }
};