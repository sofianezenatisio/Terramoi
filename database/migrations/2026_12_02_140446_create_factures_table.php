<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('factures', function (Blueprint $table) {
            $table->id();

            $table->foreignId('client_id')
                ->constrained('clients')
                ->restrictOnDelete();

            $table->foreignId('location_id')
                ->nullable()
                ->constrained('locations')
                ->restrictOnDelete();

            // location ou prestation
            $table->string('type')->default('location');

            // Premier jour du mois pour une facture de location.
            // Null pour une facture de prestations.
            $table->date('periode')->nullable();

            $table->date('date_emission');
            $table->date('date_echeance');

            $table->decimal('montant_total', 10, 2)->default(0);

            $table->string('statut')->default('en_attente');

            $table->timestamps();

            // Une facture mensuelle maximum par location et par période.
            $table->unique(['location_id', 'periode']);
            $table->index(['client_id', 'date_emission', 'type']);
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('factures');
    }
};
