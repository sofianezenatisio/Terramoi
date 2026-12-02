<?php

namespace App\Http\Controllers;

use App\Models\Client;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class ClientController extends Controller
{
    public function index()
    {
        $clients = Client::with('user')
            ->withCount(['locations', 'demandes'])
            ->get();

        return view('admin.clients.index', compact('clients'));
    }

    public function create()
    {
        return view('admin.clients.create');
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'nom' => ['required', 'string', 'max:255'],
            'prenom' => ['required', 'string', 'max:255'],
            'email' => ['required', 'email', 'max:255', 'unique:clients,email', Rule::unique('users', 'email')],
            'telephone' => ['nullable', 'string', 'max:30'],
            'adresse' => ['nullable', 'string', 'max:255'],
        ]);

        $client = Client::create($validated);

        return redirect()->route('admin.clients.show', $client->id)
            ->with('success', 'Client créé. Vous pouvez maintenant créer son compte.');
    }

    public function show(int $id)
    {
        $client = Client::with([
            'user',
            'locations.equipements',
            'locations.parcelle.site',
            'locations.parcelle.typeParcelle',
            'demandes.prestations',
        ])->findOrFail($id);

        return view('admin.clients.show', compact('client'));
    }


    public function destroy(int $id)
    {
        $client = Client::findOrFail($id);

       if ($client->locations()->exists()
    || $client->demandes()->exists()
    || (\Illuminate\Support\Facades\Schema::hasTable('factures')
        && $client->factures()->exists())) {
            return back()->with('error',
                'Suppression impossible : ce client possède un historique.');
        }

        DB::transaction(function () use ($client) {
            $client->user()->delete();
            $client->delete();
        });

        return redirect()->route('admin.clients.index')
            ->with('success', 'Client et compte supprimés.');
    }

    public function createAccount(int $id)
    {
        $client = Client::findOrFail($id);

        if ($client->user()->exists()) {
            return back()->with('error', 'Ce client possède déjà un compte.');
        }

        if (!$client->email || !filter_var($client->email, FILTER_VALIDATE_EMAIL)) {
            return back()->with('error', 'Adresse email invalide.');
        }

        if (User::where('email', $client->email)->exists()) {
            return back()->with('error', 'Cette adresse email est déjà utilisée.');
        }

        $client->user()->create([
            'name' => trim($client->prenom . ' ' . $client->nom),
            'email' => $client->email,
            'password' => 'azerty',
            'role' => 'client',
        ]);

        return back()->with('success', 'Compte client créé avec succès.');
    }
}
