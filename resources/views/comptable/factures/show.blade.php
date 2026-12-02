@extends('layouts.app')

@section('title', 'Détail de la facture')

@section('content')
    <section class="hero">
        <h2>Facture n°{{ $facture->id }}</h2>
        <p>Consultez les informations et les règlements de cette facture.</p>
        <p><a href="{{ route('comptable.factures.index') }}">Retour aux factures</a></p>
    </section>

    @if (session('success'))
        <section class="card">
            <p>{{ session('success') }}</p>
        </section>
    @endif

    @if (session('error'))
        <section class="card">
            <p>{{ session('error') }}</p>
        </section>
    @endif

    @if ($errors->any())
        <section class="card">
            @foreach ($errors->all() as $error)
                <p>{{ $error }}</p>
            @endforeach
        </section>
    @endif

    <section class="card">
        <h3>Informations de la facture</h3>

        <p><strong>Client :</strong>
            {{ $facture->client?->prenom }} {{ $facture->client?->nom }}
        </p>
        <p><strong>Type :</strong> {{ ucfirst($facture->type) }}</p>
        <p><strong>Date d'émission :</strong>
            {{ $facture->date_emission?->format('d/m/Y') }}
        </p>
        <p><strong>Date d'échéance :</strong>
            {{ $facture->date_echeance?->format('d/m/Y') }}
        </p>
        <p><strong>Montant total :</strong>
            {{ number_format((float) $facture->montant_total, 2, ',', ' ') }} €
        </p>
        <p><strong>Total payé :</strong>
            {{ number_format($totalPaye, 2, ',', ' ') }} €
        </p>
        <p><strong>Solde restant :</strong>
            {{ number_format($solde, 2, ',', ' ') }} €
        </p>
        <p><strong>Statut :</strong>
            {{ ucfirst(str_replace('_', ' ', $facture->statut)) }}
        </p>
    </section>

    @if ($solde > 0)
        <section class="card">
            <h3>Enregistrer un paiement</h3>

            <form method="POST"
                action="{{ route('comptable.factures.paiements.store', $facture->id) }}">
                @csrf

                <div class="cards">
                    <div>
                        <label for="montant">Montant payé (€)</label>
                        <input type="number" name="montant" id="montant"
                            min="0.01" max="{{ number_format($solde, 2, '.', '') }}"
                            step="0.01" value="{{ old('montant') }}" required>
                    </div>

                    <div>
                        <label for="date_paiement">Date du paiement</label>
                        <input type="date" name="date_paiement" id="date_paiement"
                            max="{{ now('Europe/Paris')->toDateString() }}"
                            value="{{ old('date_paiement', now('Europe/Paris')->toDateString()) }}">
                    </div>

                    <div>
                        <label for="moyen_paiement">Moyen de paiement</label>
                        <select name="moyen_paiement" id="moyen_paiement">
                            <option value="">Non précisé</option>
                            <option value="Virement" @selected(old('moyen_paiement') === 'Virement')>Virement</option>
                            <option value="Carte bancaire" @selected(old('moyen_paiement') === 'Carte bancaire')>Carte bancaire</option>
                            <option value="Chèque" @selected(old('moyen_paiement') === 'Chèque')>Chèque</option>
                            <option value="Espèces" @selected(old('moyen_paiement') === 'Espèces')>Espèces</option>
                        </select>
                    </div>

                    <div>
                        <label for="reference">Référence</label>
                        <input type="text" name="reference" id="reference"
                            value="{{ old('reference') }}">
                    </div>
                </div>

                <div>
                    <label for="commentaire">Commentaire</label>
                    <textarea name="commentaire" id="commentaire"
                        rows="3">{{ old('commentaire') }}</textarea>
                </div>

                <button type="submit">Enregistrer le paiement</button>
            </form>
        </section>
    @endif

    <section class="card">
        <h3>Historique des paiements</h3>

        @if ($facture->paiements->isEmpty())
            <p>Aucun paiement enregistré pour cette facture.</p>
        @else
            <div style="overflow-x:auto;">
                <table>
                    <thead>
                        <tr>
                            <th>Date</th>
                            <th>Montant</th>
                            <th>Moyen</th>
                            <th>Référence</th>
                            <th>Retard constaté</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($facture->paiements->sortByDesc('date_paiement') as $paiement)
                            <tr>
                                <td>{{ $paiement->date_paiement?->format('d/m/Y') }}</td>
                                <td>{{ number_format((float) $paiement->montant, 2, ',', ' ') }} €</td>
                                <td>{{ $paiement->moyen_paiement ?: 'Non précisé' }}</td>
                                <td>{{ $paiement->reference ?: '—' }}</td>
                                <td>{{ $paiement->jours_retard }} jour(s)</td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        @endif
    </section>
@endsection
