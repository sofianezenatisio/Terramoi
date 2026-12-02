<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('facture_lignes', function (Blueprint $table) {
            $table->id();

            $table->foreignId('facture_id')
                ->constrained('factures')
                ->restrictOnDelete();

            // Une prestation ne peut être facturée qu'une seule fois.
            $table->foreignId('prestation_id')
                ->nullable()
                ->unique()
                ->constrained('prestations')
                ->restrictOnDelete();

            // parcelle, equipement ou prestation
            $table->string('type_ligne');

            $table->string('description');

            $table->decimal('quantite', 8, 2)->default(1);
            $table->decimal('prix_unitaire', 10, 2);
            $table->decimal('montant', 10, 2);

            $table->timestamps();

            $table->index('type_ligne');
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('facture_lignes');
    }
};
