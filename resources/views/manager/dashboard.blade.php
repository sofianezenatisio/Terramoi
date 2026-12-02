@extends('layouts.app')

@section('title', 'Espace gestionnaire')

@section('content')
    <section class="hero">
        <h2>Espace gestionnaire</h2>
        <p>Bienvenue, {{ auth()->user()->name }}.</p>
        <p>Gestion du site : <strong>{{ $site->nom }}</strong></p>
        @if($site->adresse)
            <p>{{ $site->adresse }}</p>
        @endif
    </section>

    <section class="cards">
        <article class="card">
            <h3>Parcelles</h3>
            <p>{{ $statistiques['parcelles'] }}</p>
        </article>

        <article class="card">
            <h3>Locations</h3>
            <p>{{ $statistiques['locations'] }}</p>
        </article>

        <article class="card">
            <h3>Clients</h3>
            <p>{{ $statistiques['clients'] }}</p>
        </article>
    </section>

    <hr>

    <h2>Les parcelles de mon site</h2>

    @forelse($site->parcelles as $parcelle)
        <article class="card">
            <h3>
                Parcelle n°{{ $parcelle->id }}
            </h3>

            <p>
                Type :
                {{ $parcelle->typeParcelle->libelle ?? 'Non renseigné' }}
            </p>

            <p>
                Superficie :
                {{ $parcelle->typeParcelle->superficie ?? 'Non renseignée' }}
            </p>

            <p>
                Statut : {{ $parcelle->statut }}
            </p>

            <h4>Locations</h4>

            @forelse($parcelle->locations as $location)
                <div>
                    <p>
                        Client :
                        {{ $location->client->prenom ?? '' }}
                        {{ $location->client->nom ?? 'Non renseigné' }}
                    </p>

                    <p>
                        Début :
                        {{ $location->date_location?->format('d/m/Y')
                            ?? $location->date?->format('d/m/Y')
                            ?? 'Non renseigné' }}
                    </p>

                    <p>
                        Fin :
                        {{ $location->date_fin?->format('d/m/Y') ?? 'En cours ou non définie' }}
                    </p>

                    <p>Équipements :</p>

                    @forelse($location->equipements as $equipement)
                        <span>{{ $equipement->libelle }}</span>
                        @if(!$loop->last), @endif
                    @empty
                        <span>Aucun équipement associé.</span>
                    @endforelse
                </div>
                <hr>
            @empty
                <p>Aucune location pour cette parcelle.</p>
            @endforelse
        </article>
    @empty
        <p>Aucune parcelle enregistrée pour ce site.</p>
    @endforelse

    <hr>

    <h2>Demandes de prestations de mon site</h2>

    @if (session('success'))
        <div class="card">{{ session('success') }}</div>
    @endif

    @forelse ($demandes as $demande)
        <article class="card">
            <h3>Demande n°{{ $demande->id }}</h3>

            <p>
                Client :
                {{ $demande->client?->prenom }}
                {{ $demande->client?->nom }}
            </p>

            <p>Demande : {{ $demande->consultation }}</p>
            <p>Statut actuel : <strong>{{ $demande->statut }}</strong></p>

            @if ($demande->prestations->isNotEmpty())
                <p>Prestations associées :</p>
                <ul>
                    @foreach ($demande->prestations as $prestation)
                        <li>
                            {{ $prestation->type }} —
                            {{ number_format((float) $prestation->prix, 2, ',', ' ') }} €
                        </li>
                    @endforeach
                </ul>
            @endif

            <form method="POST"
                  action="{{ route('manager.demandes.statut', $demande->id) }}">
                @csrf
                @method('PATCH')

                <label for="statut-{{ $demande->id }}">Modifier le statut</label>

                <select id="statut-{{ $demande->id }}" name="statut">
                    @foreach (['Nouvelle demande', 'En cours', 'Terminée'] as $statut)
                        <option value="{{ $statut }}"
                            @selected($demande->statut === $statut)>
                            {{ $statut }}
                        </option>
                    @endforeach
                </select>

                <button type="submit">Enregistrer le statut</button>
            </form>
        </article>
    @empty
        <p>Aucune demande pour les clients de ce site.</p>
    @endforelse

@endsection
