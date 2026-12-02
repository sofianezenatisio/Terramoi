@extends('layouts.app')

@section('title', 'Espace comptable')

@section('content')
    <section class="hero">
        <h2>Espace comptable</h2>
        <p>Suivi des factures, des paiements et des règlements de Terramoi.</p>

        <p>
            <a href="{{ route('comptable.factures.creer') }}">
                Créer des factures
            </a>
            |
            <a href="{{ route('comptable.factures.index') }}">
                Voir toutes les factures
            </a>
        </p>
    </section>

    <section class="cards">
        <div class="card">
            <h3>Total facturé</h3>
            <p><strong>{{ number_format($totalFacture, 2, ',', ' ') }} €</strong></p>
        </div>

        <div class="card">
            <h3>Total encaissé</h3>
            <p><strong>{{ number_format($totalEncaisse, 2, ',', ' ') }} €</strong></p>
        </div>

        <div class="card">
            <h3>Reste à payer</h3>
            <p><strong>{{ number_format($totalRestant, 2, ',', ' ') }} €</strong></p>
        </div>

        <div class="card">
            <h3>Nombre de factures</h3>
            <p><strong>{{ $nombreFactures }}</strong></p>
        </div>

        <div class="card">
            <h3>Factures en attente</h3>
            <p><strong>{{ $facturesEnAttente }}</strong></p>
        </div>

        <div class="card">
            <h3>Factures en retard</h3>
            <p><strong>{{ $facturesEnRetard }}</strong></p>
        </div>
    </section>

    <hr>

    <section>
        <h2>Dernières factures</h2>

        @if ($dernieresFactures->isEmpty())
            <p>Aucune facture n'a encore été créée.</p>
        @else
            <div style="overflow-x: auto;">
                <table>
                    <thead>
                        <tr>
                            <th>N°</th>
                            <th>Client</th>
                            <th>Type</th>
                            <th>Date d'émission</th>
                            <th>Échéance</th>
                            <th>Montant</th>
                            <th>Statut</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($dernieresFactures as $facture)
                            <tr>
                                <td>{{ $facture->id }}</td>
                                <td>
                                    {{ $facture->client?->prenom }}
                                    {{ $facture->client?->nom }}
                                </td>
                                <td>{{ ucfirst($facture->type) }}</td>
                                <td>{{ $facture->date_emission?->format('d/m/Y') }}</td>
                                <td>{{ $facture->date_echeance?->format('d/m/Y') }}</td>
                                <td>{{ number_format($facture->montant_total, 2, ',', ' ') }} €</td>
                                <td>{{ ucfirst(str_replace('_', ' ', $facture->statut)) }}</td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        @endif
    </section>
@endsection
