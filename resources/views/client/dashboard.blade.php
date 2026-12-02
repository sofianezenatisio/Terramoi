@extends('layouts.app')

@section('title', 'Espace client')

@section('content')
    <section class="hero">
        <h2>Mon espace client</h2>

        <p>
            Bienvenue,
            {{ $client->prenom }} {{ $client->nom }}.
        </p>

        <p>Email : {{ $client->email ?? 'Non renseigné' }}</p>
        <p>Téléphone : {{ $client->telephone ?? 'Non renseigné' }}</p>
    </section>

    <section class="cards">
        <article class="card">
            <h3>Mes locations</h3>
            <p>{{ $client->locations->count() }}</p>
        </article>

        <article class="card">
            <h3>Mes demandes</h3>
            <p>{{ $client->demandes->count() }}</p>
        </article>

        <article class="card">
            <h3>Mes prestations</h3>
            <p>{{ $client->demandes->sum(fn ($demande) => $demande->prestations->count()) }}</p>
        </article>
    </section>

    <hr>

    <h2>Mes parcelles et locations</h2>

    @forelse($client->locations as $location)
        <article class="card">
            <h3>Location n°{{ $location->id }}</h3>

            <p>
                Site :
                {{ $location->parcelle->site->nom ?? 'Non renseigné' }}
            </p>

            <p>
                Parcelle n°{{ $location->parcelle->id ?? 'Non renseignée' }}
            </p>

            <p>
                Type :
                {{ $location->parcelle->typeParcelle->libelle ?? 'Non renseigné' }}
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

            <h4>Mes équipements</h4>

            @forelse($location->equipements as $equipement)
                <p>
                    {{ $equipement->libelle }}
                    — {{ number_format((float) $equipement->tarif_mensuel, 2, ',', ' ') }} €/mois
                </p>
            @empty
                <p>Aucun équipement associé.</p>
            @endforelse
        </article>
    @empty
        <p>Vous n'avez actuellement aucune location enregistrée.</p>
    @endforelse

    <hr>

    <h2>Mes demandes et prestations</h2>

    @forelse($client->demandes as $demande)
        <article class="card">
            <h3>Demande n°{{ $demande->id }}</h3>

            <p>Consultation : {{ $demande->consultation ?? 'Non renseignée' }}</p>
            <p>Statut : {{ $demande->statut ?? 'Non renseigné' }}</p>

            <h4>Prestations associées</h4>

            @forelse($demande->prestations as $prestation)
                <p>
                    {{ $prestation->type }}
                    — {{ number_format((float) $prestation->prix, 2, ',', ' ') }} €
                </p>
            @empty
                <p>Aucune prestation associée à cette demande.</p>
            @endforelse
        </article>
    @empty
        <p>Vous n'avez aucune demande enregistrée.</p>
    @endforelse
@endsection
