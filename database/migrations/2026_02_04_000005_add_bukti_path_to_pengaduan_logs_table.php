<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (! Schema::hasTable('pengaduan_logs')) {
            return;
        }

        if (Schema::hasColumn('pengaduan_logs', 'bukti_path')) {
            return;
        }

        Schema::table('pengaduan_logs', function (Blueprint $table) {
            $table->string('bukti_path')->nullable()->after('note');
        });
    }

    public function down(): void
    {
        if (! Schema::hasTable('pengaduan_logs')) {
            return;
        }

        if (! Schema::hasColumn('pengaduan_logs', 'bukti_path')) {
            return;
        }

        Schema::table('pengaduan_logs', function (Blueprint $table) {
            $table->dropColumn('bukti_path');
        });
    }
};
