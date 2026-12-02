<?php

namespace App\Services;

use App\Models\Facture;
use App\Models\Paiement;
use Carbon\CarbonImmutable;
use Illuminate\Support\Facades\DB;
use InvalidArgumentException;
use RuntimeException;

class PaiementService
{
    /**
     * Enregistre un paiement total ou partiel.
     * Un paiement après échéance reste autorisé.
     */
    public function enregistrerPaiement(
        int $factureId,
        string|int|float $montant,
        ?string $datePaiement = null,
        ?string $moyenPaiement = null,
        ?string $reference = null,
        ?string $commentaire = null
    ): array {
        if (!is_numeric($montant)) {
            throw new InvalidArgumentException('Le montant doit être numérique.');
        }

        $montantCentimes = (int) round((float) $montant * 100);

        if ($montantCentimes <= 0) {
            throw new InvalidArgumentException(
                'Le montant du paiement doit être supérieur à zéro.'
            );
        }

        $date = $datePaiement
            ? CarbonImmutable::parse($datePaiement, 'Europe/Paris')->startOfDay()
            : CarbonImmutable::now('Europe/Paris')->startOfDay();

        return DB::transaction(function () use (
            $factureId,
            $montantCentimes,
            $date,
            $moyenPaiement,
            $reference,
            $commentaire
        ) {
            // Le verrou empêche deux paiements simultanés
            // de dépasser le montant de la facture.
            $facture = Facture::query()
                ->lockForUpdate()
                ->findOrFail($factureId);

            $totalFacture = (int) round(
                (float) $facture->montant_total * 100
            );

            $totalDejaPaye = (int) round(
                (float) $facture->paiements()->sum('montant') * 100
            );

            $solde = $totalFacture - $totalDejaPaye;

            if ($solde <= 0) {
                throw new RuntimeException(
                    'Cette facture est déjà entièrement réglée.'
                );
            }

            if ($montantCentimes > $solde) {
                throw new InvalidArgumentException(
                    'Le paiement dépasse le solde restant de '
                    . number_format($solde / 100, 2, ',', ' ')
                    . ' €.'
                );
            }

            $dateEcheance = CarbonImmutable::parse(
                $facture->date_echeance,
                'Europe/Paris'
            )->startOfDay();

            $joursRetard = $date->greaterThan($dateEcheance)
                ? (int) $dateEcheance->diffInDays($date)
                : 0;

            $paiement = $facture->paiements()->create([
                'montant' => $montantCentimes / 100,
                'date_paiement' => $date->toDateString(),
                'moyen_paiement' => $moyenPaiement,
                'reference' => $reference,
                'commentaire' => $commentaire,
                'jours_retard' => $joursRetard,
            ]);

            $nouveauTotalPaye = $totalDejaPaye + $montantCentimes;

            $nouveauStatut = $nouveauTotalPaye >= $totalFacture
                ? 'payee'
                : 'partielle';

            $facture->update([
                'statut' => $nouveauStatut,
            ]);

            return [
                'paiement_id' => $paiement->id,
                'facture_id' => $facture->id,
                'montant_paye' => $montantCentimes / 100,
                'total_paye' => $nouveauTotalPaye / 100,
                'solde_restant' => ($totalFacture - $nouveauTotalPaye) / 100,
                'jours_retard' => $joursRetard,
                'statut' => $nouveauStatut,
            ];
        });
    }

    /**
     * Calcule le retard actuel d'une facture non entièrement réglée.
     */
    public function calculerRetard(Facture $facture): int
    {
        $totalFacture = (int) round(
            (float) $facture->montant_total * 100
        );

        $totalPaye = (int) round(
            (float) $facture->paiements()->sum('montant') * 100
        );

        if ($totalPaye >= $totalFacture) {
            return 0;
        }

        $echeance = CarbonImmutable::parse(
            $facture->date_echeance,
            'Europe/Paris'
        )->startOfDay();

        $aujourdHui = CarbonImmutable::now('Europe/Paris')->startOfDay();

        return $aujourdHui->greaterThan($echeance)
            ? (int) $echeance->diffInDays($aujourdHui)
            : 0;
    }
}
