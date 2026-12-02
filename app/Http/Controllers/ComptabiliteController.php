<?php

namespace App\Http\Controllers;

use App\Models\Client;
use App\Models\Facture;
use App\Models\Paiement;
use App\Models\Prestation;
use App\Services\FacturationService;
use App\Services\PaiementService;
use Illuminate\Http\Request;
use Throwable;

class ComptabiliteController extends Controller
{
    public function index()
    {
        $factures = Facture::query();

        $totalFacture = (float) (clone $factures)->sum('montant_total');
        $totalEncaisse = (float) Paiement::sum('montant');
        $totalRestant = max(0, $totalFacture - $totalEncaisse);

        $nombreFactures = (clone $factures)->count();

        $facturesEnAttente = (clone $factures)
            ->whereIn('statut', ['en_attente', 'partielle'])
            ->count();

        $facturesEnRetard = (clone $factures)
            ->whereIn('statut', ['en_attente', 'partielle'])
            ->whereDate('date_echeance', '<', now('Europe/Paris')->toDateString())
            ->count();

        $dernieresFactures = Facture::with('client')
            ->orderByDesc('date_emission')
            ->orderByDesc('id')
            ->limit(10)
            ->get();

        return view('comptable.dashboard', compact(
            'totalFacture',
            'totalEncaisse',
            'totalRestant',
            'nombreFactures',
            'facturesEnAttente',
            'facturesEnRetard',
            'dernieresFactures'
        ));
    }

    public function factures(Request $request)
    {
        $filtres = $request->validate([
            'client_id' => ['nullable', 'integer', 'exists:clients,id'],
            'statut' => ['nullable', 'in:en_attente,partielle,payee'],
            'date_debut' => ['nullable', 'date'],
            'date_fin' => ['nullable', 'date', 'after_or_equal:date_debut'],
        ]);

        $query = Facture::with('client')
            ->withSum('paiements as montant_paye', 'montant');

        $query->when($filtres['client_id'] ?? null, fn ($q, $id) =>
            $q->where('client_id', $id)
        );

        $query->when($filtres['statut'] ?? null, fn ($q, $statut) =>
            $q->where('statut', $statut)
        );

        $query->when($filtres['date_debut'] ?? null, fn ($q, $date) =>
            $q->whereDate('date_emission', '>=', $date)
        );

        $query->when($filtres['date_fin'] ?? null, fn ($q, $date) =>
            $q->whereDate('date_emission', '<=', $date)
        );

        $factures = $query
            ->orderByDesc('date_emission')
            ->orderByDesc('id')
            ->paginate(15)
            ->withQueryString();

        $clients = Client::orderBy('nom')->orderBy('prenom')->get();

        return view('comptable.factures.index', compact(
            'factures',
            'clients',
            'filtres'
        ));
    }


    public function showFacture(int $id)
    {
        $facture = Facture::with(['client', 'paiements'])
            ->findOrFail($id);

        $totalPaye = (float) $facture->paiements->sum('montant');
        $solde = max(0, (float) $facture->montant_total - $totalPaye);

        return view('comptable.factures.show', compact(
            'facture',
            'totalPaye',
            'solde'
        ));
    }

    public function enregistrerPaiement(
        Request $request,
        int $id,
        PaiementService $service
    ) {
        $donnees = $request->validate([
            'montant' => ['required', 'numeric', 'gt:0'],
            'date_paiement' => ['nullable', 'date', 'before_or_equal:today'],
            'moyen_paiement' => ['nullable', 'string', 'max:100'],
            'reference' => ['nullable', 'string', 'max:255'],
            'commentaire' => ['nullable', 'string', 'max:2000'],
        ]);

        try {
            $resultat = $service->enregistrerPaiement(
                $id,
                $donnees['montant'],
                $donnees['date_paiement'] ?? null,
                $donnees['moyen_paiement'] ?? null,
                $donnees['reference'] ?? null,
                $donnees['commentaire'] ?? null
            );

            return redirect()
                ->route('comptable.factures.show', $id)
                ->with('success',
                    'Paiement de '
                    . number_format($resultat['montant_paye'], 2, ',', ' ')
                    . ' € enregistré. Solde restant : '
                    . number_format($resultat['solde_restant'], 2, ',', ' ')
                    . ' €.'
                );
        } catch (Throwable $e) {
            return back()
                ->withInput()
                ->with('error', 'Le paiement a échoué : ' . $e->getMessage());
        }
    }

    public function creer()
    {
        $prestations = Prestation::with('demande.client')
            ->whereDoesntHave('factureLigne')
            ->whereHas('demande', function ($query) {
                $query->where('statut', 'Terminée');
            })
            ->orderBy('id')
            ->get();

        return view('comptable.factures.creer', compact('prestations'));
    }

    public function genererMensuelles(FacturationService $service)
    {
        try {
            $resultat = $service->genererFacturesMensuelles();

            return redirect()
                ->route('comptable.factures.index')
                ->with('success', $resultat['factures_creees']
                    . ' facture(s) mensuelle(s) créée(s). '
                    . $resultat['locations_deja_facturees']
                    . ' location(s) déjà facturée(s) ignorée(s).');
        } catch (Throwable $e) {
            report($e);

            return back()->with('error', 'La génération a échoué : ' . $e->getMessage());
        }
    }

    public function genererPrestations(
        Request $request,
        FacturationService $service
    ) {
        $donnees = $request->validate([
            'prestation_ids' => ['required', 'array', 'min:1'],
            'prestation_ids.*' => ['required', 'integer', 'distinct', 'exists:prestations,id'],
            'date_emission' => ['nullable', 'date', 'before_or_equal:today'],
        ]);

        try {
            $resultat = $service->genererFacturesPrestations(
                $donnees['prestation_ids'],
                $donnees['date_emission'] ?? null
            );

            return redirect()
                ->route('comptable.factures.index')
                ->with('success', $resultat['factures_creees']
                    . ' facture(s) de prestations créée(s), contenant '
                    . $resultat['prestations_facturees']
                    . ' prestation(s).');
        } catch (Throwable $e) {
            report($e);

            return back()
                ->withInput()
                ->with('error', 'La facturation a échoué : ' . $e->getMessage());
        }
    }
}
