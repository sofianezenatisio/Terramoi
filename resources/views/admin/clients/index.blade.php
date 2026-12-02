@extends('layouts.app')

@section('title', 'Gestion des clients')

@section('content')

    <h2>Gestion des clients</h2>

    <p>
        Voici les clients enregistrés dans Terramoi.
    </p>

    <p>
        <a href="{{ route('admin.clients.create') }}" class="btn">
            + Ajouter un client
        </a>
    </p>

    <div class="cards">

        @forelse ($clients as $client)

            <div class="card">

                <h3>
                    {{ $client->prenom }} {{ $client->nom }}
                </h3>

                <p>
                    <strong>Email :</strong>
                    {{ $client->email }}
                </p>

                <p>
                    <strong>Compte :</strong>
                    @if ($client->user)
                        Compte créé
                    @else
                        Aucun compte
                    @endif
                </p>

                <p>
                    <strong>Téléphone :</strong>
                    {{ $client->telephone ?? 'Non renseigné' }}
                </p>

                <p>
                    <strong>Locations :</strong>
                    {{ $client->locations_count }}
                </p>

                <p>
                    <strong>Demandes :</strong>
                    {{ $client->demandes_count }}
                </p>

                <a href="{{ route('admin.clients.show', $client->id) }}">
                    Voir le client
                </a>

                <form method="POST"
                      action="{{ route('admin.clients.destroy', $client->id) }}"
                      onsubmit="return confirm('Supprimer ce client et son compte ? Cette action est irréversible.');">
                    @csrf
                    @method('DELETE')
                    <button type="submit">Supprimer le client</button>
                </form>

            </div>

        @empty

            <div class="card">

                <h3>Aucun client</h3>

                <p>
                    Aucun client n'est actuellement enregistré.
                </p>

            </div>

        @endforelse

    </div>

    <p>
        <a href="{{ route('admin.dashboard') }}">
            ← Retour à l'administration
        </a>
    </p>

@endsection

