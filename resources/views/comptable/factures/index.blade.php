@extends('layouts.app')

@section('title', 'Gestion des factures')

@section('content')
    <section class="hero">
        <h2>Gestion des factures</h2>
        <p>Consultez et suivez les factures de tous les clients.</p>
        <p><a href="{{ route('comptable.dashboard') }}">Retour au tableau de bord</a></p>
    </section>

    <section class="card">
        <h3>Filtres de recherche</h3>

        <form method="GET" action="{{ route('comptable.factures.index') }}">
            <div class="cards">
                <div>
                    <label for="client_id">Client</label>
                    <select name="client_id" id="client_id">
                        <option value="">Tous les clients</option>
                        @foreach ($clients as $client)
                            <option value="{{ $client->id }}"
                                @selected(($filtres['client_id'] ?? '') == $client->id)>
                                {{ $client->prenom }} {{ $client->nom }}
                            </option>
                        @endforeach
                    </select>
                </div>

                <div>
                    <label for="statut">Statut</label>
                    <select name="statut" id="statut">
                        <option value="">Tous les statuts</option>
                        <option value="en_attente" @selected(($filtres['statut'] ?? '') === 'en_attente')>En attente</option>
                        <option value="partielle" @selected(($filtres['statut'] ?? '') === 'partielle')>Partiellement payée</option>
                        <option value="payee" @selected(($filtres['statut'] ?? '') === 'payee')>Payée</option>
                    </select>
                </div>

                <div>
                    <label for="date_debut">Émise à partir du</label>
                    <input type="date" name="date_debut" id="date_debut"
                        value="{{ $filtres['date_debut'] ?? '' }}">
                </div>

                <div>
                    <label for="date_fin">Émise jusqu'au</label>
                    <input type="date" name="date_fin" id="date_fin"
                        value="{{ $filtres['date_fin'] ?? '' }}">
                </div>
            </div>

            <button type="submit">Rechercher</button>
            <a href="{{ route('comptable.factures.index') }}">Réinitialiser</a>
        </form>
    </section>

    <section class="card">
        <h3>Liste des factures</h3>

        @if ($factures->isEmpty())
            <p>Aucune facture ne correspond à votre recherche.</p>
        @else
            <div style="overflow-x:auto;">
                <table>
                    <thead>
                        <tr>
                            <th>N°</th>
                            <th>Client</th>
                            <th>Type</th>
                            <th>Émission</th>
                            <th>Échéance</th>
                            <th>Montant</th>
                            <th>Payé</th>
                            <th>Solde</th>
                            <th>Statut</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($factures as $facture)
                            @php
                                $paye = (float) ($facture->montant_paye ?? 0);
                                $solde = max(0, (float) $facture->montant_total - $paye);
                            @endphp
                            <tr>
                                <td>{{ $facture->id }}</td>
                                <td>
                                    {{ $facture->client?->prenom }}
                                    {{ $facture->client?->nom }}
                                </td>
                                <td>{{ ucfirst($facture->type) }}</td>
                                <td>{{ $facture->date_emission?->format('d/m/Y') }}</td>
                                <td>{{ $facture->date_echeance?->format('d/m/Y') }}</td>
                                <td>{{ number_format((float) $facture->montant_total, 2, ',', ' ') }} €</td>
                                <td>{{ number_format($paye, 2, ',', ' ') }} €</td>
                                <td>{{ number_format($solde, 2, ',', ' ') }} €</td>
                                <td>{{ ucfirst(str_replace('_', ' ', $facture->statut)) }}</td>
                                <td>
                                    <a href="{{ route('comptable.factures.show', $facture->id) }}">
                                        Voir / Gérer
                                    </a>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>

            <div style="margin-top:20px;">
                {{ $factures->links() }}
            </div>
        @endif
    </section>
@endsection
