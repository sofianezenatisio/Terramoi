<?php

namespace App\Http\Controllers;

use App\Models\Demande;
use Illuminate\Http\Request;

class DemandeController extends Controller
{
    public function updateStatut(Request $request, int $id)
    {
        $donnees = $request->validate([
            'statut' => ['required', 'in:Nouvelle demande,En cours,Terminée'],
        ]);

        $user = auth()->user();

        abort_if(!$user->site_id, 403, 'Aucun site affecté.');

        $demande = Demande::whereHas('location.parcelle', function ($query) use ($user) {
            $query->where('site_id', $user->site_id);
        })->findOrFail($id);

        $demande->update([
            'statut' => $donnees['statut'],
        ]);

        return redirect()
            ->route('manager.dashboard')
            ->with('success', 'Statut de la demande mis à jour.');
    }
}
