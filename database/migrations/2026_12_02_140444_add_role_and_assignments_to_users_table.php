<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        $addRole = !Schema::hasColumn('users', 'role');
        $addClientId = !Schema::hasColumn('users', 'client_id');
        $addSiteId = !Schema::hasColumn('users', 'site_id');

        if (!$addRole && !$addClientId && !$addSiteId) {
            return;
        }

        Schema::table('users', function (Blueprint $table) use (
            $addRole,
            $addClientId,
            $addSiteId
        ) {
            if ($addRole) {
                $table->string('role')->default('client');
            }

            if ($addClientId) {
                $table->foreignId('client_id')
                    ->nullable()
                    ->unique()
                    ->constrained('clients')
                    ->nullOnDelete();
            }

            if ($addSiteId) {
                $table->foreignId('site_id')
                    ->nullable()
                    ->constrained('sites')
                    ->nullOnDelete();
            }
        });
    }

    public function down(): void
    {
        // On conserve volontairement les colonnes pour protéger
        // les éventuelles données préexistantes.
    }
};
