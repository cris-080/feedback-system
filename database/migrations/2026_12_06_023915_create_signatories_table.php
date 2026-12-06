<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('signatories', function (Blueprint $table) {
            $table->id();
            $table->integer('department_id')->nullable();
            $table->enum('role_key', ['prepared_by', 'reviewed_by', 'attested_by', 'president']);
            $table->string('full_name', 255);
            $table->string('designation', 255)->nullable();
            $table->integer('updated_by')->nullable()->index();
            $table->timestamps();

            $table->foreign('department_id')
                ->references('department_id')
                ->on('department')
                ->onDelete('cascade');

            $table->unique(['department_id', 'role_key'], 'signatories_dept_role_unique');
            $table->index(['role_key', 'department_id'], 'signatories_role_dept_idx');
        });

        Schema::table('department', function (Blueprint $table) {
            if (!Schema::hasColumn('department', 'vp_signatory_id')) {
                $table->unsignedBigInteger('vp_signatory_id')->nullable()->after('focal_person_id');
                $table->foreign('vp_signatory_id')
                    ->references('id')
                    ->on('signatories')
                    ->onDelete('set null');
            }
        });
    }

    public function down(): void
    {
        Schema::table('department', function (Blueprint $table) {
            if (Schema::hasColumn('department', 'vp_signatory_id')) {
                $table->dropForeign(['vp_signatory_id']);
                $table->dropColumn('vp_signatory_id');
            }
        });

        Schema::dropIfExists('signatories');
    }
};