<?php

namespace App\Http\Controllers;

use App\Models\Site;
use App\Models\Client;
use App\Models\Demande;

class DashboardController extends Controller
{
    public function manager()
    {
        $user = auth()->user();

        abort_if(!$user->site_id, 403, 'Aucun site n’est affecté à ce compte.');

        $site = Site::with([
            'parcelles.typeParcelle',
            'parcelles.locations.client',
            'parcelles.locations.equipements',
        ])->findOrFail($user->site_id);

        $locations = $site->parcelles->flatMap(
            fn ($parcelle) => $parcelle->locations
        );

        $demandes = Demande::with(['client', 'prestations', 'location.parcelle.site'])
            ->whereHas('location.parcelle', function ($query) use ($site) {
                $query->where('site_id', $site->id);
            })
            ->orderByDesc('created_at')
            ->get();

        $statistiques = [
            'parcelles' => $site->parcelles->count(),
            'locations' => $locations->count(),
            'clients' => $locations->pluck('client_id')->unique()->count(),
        ];

        return view('manager.dashboard', compact('site', 'statistiques', 'demandes'));
    }

    public function client()
    {
        $user = auth()->user();

        abort_if(!$user->client_id, 403, 'Aucun dossier client n’est associé à ce compte.');

        $client = Client::with([
            'locations.parcelle.site',
            'locations.parcelle.typeParcelle',
            'locations.equipements',
            'demandes.prestations',
        ])->findOrFail($user->client_id);

        return view('client.dashboard', compact('client'));
    }
}
