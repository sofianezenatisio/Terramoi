@extends('layouts.app')

@section('title', 'Dossier du client')

@section('content')

    <h2>Dossier du client</h2>

    <div class="card">
        <p>
            <strong>Numéro du client :</strong>
            {{ $client->id }}
        </p>
    </div>

    <h3>Locations</h3>

    @forelse ($client->locations as $location)

        <div class="card">

            <p>
                <strong>Date :</strong>
                {{ $location->date?->format('d/m/Y') }}
            </p>

            <p><strong>Équipements :</strong></p>
            @forelse ($location->equipements as $equipement)
                <p>{{ $equipement->libelle }}</p>
            @empty
                <p>Aucun équipement associé.</p>
            @endforelse

            <p>
                <strong>Parcelle :</strong>
                {{ $location->parcelle?->id ?? 'Non renseignée' }}
            </p>

            <p>
                <strong>Site :</strong>
                {{ $location->parcelle?->site?->nom ?? 'Non renseigné' }}
            </p>

            <p>
                <strong>Type de parcelle :</strong>
                {{ $location->parcelle?->typeParcelle?->libelle ?? 'Non renseigné' }}
            </p>

        </div>

    @empty

        <div class="card">
            <p>Aucune location pour ce client.</p>
        </div>

    @endforelse


    <h3>Demandes</h3>

    @forelse ($client->demandes as $demande)

        <div class="card">

            <p>
                <strong>Consultation :</strong>
                {{ $demande->consultation }}
            </p>

            <h4>Prestations</h4>

            @forelse ($demande->prestations as $prestation)

                <p>
                    {{ $prestation->type }}
                    —
                    {{ number_format($prestation->prix, 2, ',', ' ') }} €
                </p>

            @empty

                <p>Aucune prestation.</p>

            @endforelse

        </div>

    @empty

        <div class="card">
            <p>Aucune demande pour ce client.</p>
        </div>

    @endforelse

@endsection
