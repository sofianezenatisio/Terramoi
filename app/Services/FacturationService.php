<?php

namespace App\Services;

use App\Models\Facture;
use App\Models\FactureLigne;
use App\Models\Location;
use App\Models\Prestation;
use App\Models\TypeParcelleAnnee;
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;
use InvalidArgumentException;
use RuntimeException;

class FacturationService
{
    /**
     * Génère les factures de location du mois en cours.
     * Aucun rattrapage automatique des mois précédents.
     */
    public function genererFacturesMensuelles(): array
    {
        $aujourdHui = CarbonImmutable::now('Europe/Paris');
        $periode = $aujourdHui->startOfMonth();
        $finPeriode = $aujourdHui->endOfMonth();

        return DB::transaction(function () use (
            $aujourdHui,
            $periode,
            $finPeriode
        ) {
            $locations = Location::query()
                ->with([
                    'client',
                    'parcelle.typeParcelle',
                    'equipements',
                ])
                ->whereRaw(
                    'COALESCE(date_location, `date`) <= ?',
                    [$finPeriode->toDateString()]
                )
                ->where(function ($query) use ($periode) {
                    $query->whereNull('date_fin')
                        ->orWhereDate('date_fin', '>=', $periode);
                })
                ->orderBy('id')
                ->lockForUpdate()
                ->get();

            $creees = 0;
            $ignorees = 0;

            foreach ($locations as $location) {
                $existe = Facture::query()
                    ->where('location_id', $location->id)
                    ->whereDate('periode', $periode)
                    ->exists();

                if ($existe) {
                    $ignorees++;
                    continue;
                }

                if (!$location->client || !$location->parcelle ||
                    !$location->parcelle->typeParcelle) {
                    throw new RuntimeException(
                        "Données incomplètes pour la location {$location->id}."
                    );
                }

                $typeParcelle = $location->parcelle->typeParcelle;

                $tarifAnnuel = TypeParcelleAnnee::query()
                    ->where('type_parcelle_id', $typeParcelle->id)
                    ->whereHas('annee', function ($query) use ($periode) {
                        $query->where('annee', $periode->year);
                    })
                    ->first();

                if (!$tarifAnnuel) {
                    throw new RuntimeException(
                        "Tarif annuel manquant pour {$typeParcelle->libelle}, année {$periode->year}."
                    );
                }

                $prixParcelle = round((float) $tarifAnnuel->prix / 12, 2);

                $lignes = [
                    [
                        'type_ligne' => 'parcelle',
                        'description' => "Location parcelle {$typeParcelle->libelle} - {$periode->format('m/Y')}",
                        'quantite' => 1,
                        'prix_unitaire' => $prixParcelle,
                        'montant' => $prixParcelle,
                    ],
                ];

                $totalCentimes = (int) round($prixParcelle * 100);

                foreach ($location->equipements as $equipement) {
                    $prix = round((float) $equipement->tarif_mensuel, 2);

                    $lignes[] = [
                        'type_ligne' => 'equipement',
                        'description' => $equipement->libelle,
                        'quantite' => 1,
                        'prix_unitaire' => $prix,
                        'montant' => $prix,
                    ];

                    $totalCentimes += (int) round($prix * 100);
                }

                $facture = Facture::create([
                    'client_id' => $location->client_id,
                    'location_id' => $location->id,
                    'type' => 'location',
                    'periode' => $periode->toDateString(),
                    'date_emission' => $aujourdHui->toDateString(),
                    'date_echeance' => $periode->addDays(4)->toDateString(),
                    'montant_total' => $totalCentimes / 100,
                    'statut' => 'en_attente',
                ]);

                foreach ($lignes as $ligne) {
                    $facture->lignes()->create($ligne);
                }

                $creees++;
            }

            return [
                'periode' => $periode->format('m/Y'),
                'factures_creees' => $creees,
                'locations_deja_facturees' => $ignorees,
            ];
        });
    }

    /**
     * Facture les prestations sélectionnées.
     * Une facture est créée par client pour la date d'émission choisie.
     */
    public function genererFacturesPrestations(
        array $prestationIds,
        ?string $dateEmission = null
    ): array {
        $ids = array_values(array_unique(array_map('intval', $prestationIds)));

        if (empty($ids) || min($ids) <= 0) {
            throw new InvalidArgumentException(
                'Sélectionnez au moins une prestation valide.'
            );
        }

        $emission = $dateEmission
            ? CarbonImmutable::parse($dateEmission, 'Europe/Paris')->startOfDay()
            : CarbonImmutable::now('Europe/Paris')->startOfDay();

        $echeance = $emission->startOfMonth()->addDays(4);

        return DB::transaction(function () use ($ids, $emission, $echeance) {
            $prestations = Prestation::query()
                ->with('demande')
                ->whereIn('id', $ids)
                ->orderBy('id')
                ->lockForUpdate()
                ->get();

            if ($prestations->count() !== count($ids)) {
                throw new RuntimeException(
                    'Une ou plusieurs prestations sélectionnées sont introuvables.'
                );
            }

            $dejaFacturees = FactureLigne::query()
                ->whereIn('prestation_id', $ids)
                ->pluck('prestation_id')
                ->all();

            if (!empty($dejaFacturees)) {
                throw new RuntimeException(
                    'Certaines prestations sélectionnées ont déjà été facturées : '
                    . implode(', ', $dejaFacturees)
                );
            }

            foreach ($prestations as $prestation) {
                if (!$prestation->demande || !$prestation->demande->client_id) {
                    throw new RuntimeException(
                        "La prestation {$prestation->id} n'est pas rattachée à un client valide."
                    );
                }

                if ($prestation->demande->statut !== 'Terminée') {
                    throw new RuntimeException(
                        "La prestation {$prestation->id} ne peut pas être facturée : sa demande n'est pas terminée."
                    );
                }

                if ((float) $prestation->prix < 0) {
                    throw new RuntimeException(
                        "Le prix de la prestation {$prestation->id} est invalide."
                    );
                }
            }

            $groupes = $prestations->groupBy(
                fn ($prestation) => $prestation->demande->client_id
            );

            $facturesCreees = 0;
            $totalPrestations = 0;

            foreach ($groupes as $clientId => $prestationsClient) {
                $totalCentimes = 0;

                foreach ($prestationsClient as $prestation) {
                    $totalCentimes += (int) round(
                        (float) $prestation->prix * 100
                    );
                }

                $facture = Facture::create([
                    'client_id' => $clientId,
                    'location_id' => null,
                    'type' => 'prestation',
                    'periode' => null,
                    'date_emission' => $emission->toDateString(),
                    'date_echeance' => $echeance->toDateString(),
                    'montant_total' => $totalCentimes / 100,
                    'statut' => 'en_attente',
                ]);

                foreach ($prestationsClient as $prestation) {
                    $prix = round((float) $prestation->prix, 2);

                    $facture->lignes()->create([
                        'prestation_id' => $prestation->id,
                        'type_ligne' => 'prestation',
                        'description' => $prestation->type,
                        'quantite' => 1,
                        'prix_unitaire' => $prix,
                        'montant' => $prix,
                    ]);

                    $totalPrestations++;
                }

                $facturesCreees++;
            }

            return [
                'date_emission' => $emission->toDateString(),
                'date_echeance' => $echeance->toDateString(),
                'factures_creees' => $facturesCreees,
                'prestations_facturees' => $totalPrestations,
            ];
        });
    }
}
