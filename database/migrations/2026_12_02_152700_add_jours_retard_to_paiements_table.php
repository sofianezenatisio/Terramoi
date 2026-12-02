<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (!Schema::hasColumn('paiements', 'jours_retard')) {
            Schema::table('paiements', function (Blueprint $table) {
                $table->unsignedInteger('jours_retard')->default(0);
            });
        }
    }

    public function down(): void
    {
        // Conservation de l'historique des retards.
    }
};
