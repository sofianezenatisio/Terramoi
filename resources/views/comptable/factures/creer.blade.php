@extends('layouts.app')

@section('title', 'Créer des factures')

@section('content')
    <section class="hero">
        <h2>Créer des factures</h2>
        <p>Génération des factures de location et de prestations.</p>
        <p>
            <a href="{{ route('comptable.dashboard') }}">Tableau de bord</a> |
            <a href="{{ route('comptable.factures.index') }}">Liste des factures</a>
        </p>
    </section>

    @if (session('success'))
        <div class="card" style="border-left: 5px solid green;">
            {{ session('success') }}
        </div>
    @endif

    @if (session('error'))
        <div class="card" style="border-left: 5px solid red;">
            {{ session('error') }}
        </div>
    @endif

    @if ($errors->any())
        <div class="card" style="border-left: 5px solid red;">
            <strong>Veuillez corriger les erreurs :</strong>
            <ul>
                @foreach ($errors->all() as $erreur)
                    <li>{{ $erreur }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <section class="card">
        <h3>1. Factures mensuelles de location</h3>
        <p>
            Génère les factures du mois en cours pour les locations actives,
            avec le tarif de la parcelle et les équipements associés.
        </p>
        <p>
            <strong>Mois concerné :</strong>
            {{ now('Europe/Paris')->translatedFormat('F Y') }}
        </p>

        <form method="POST"
              action="{{ route('comptable.factures.generer-mensuelles') }}"
              onsubmit="return confirm('Confirmez-vous la génération des factures mensuelles de location ?');">
            @csrf
            <button type="submit">Générer les factures mensuelles</button>
        </form>
    </section>

    <section class="card">
        <h3>2. Factures de prestations</h3>
        <p>
            Sélectionnez les prestations à facturer.
            Une facture sera créée par client.
            Les prestations déjà facturées ne sont pas proposées.
        </p>

        <form method="POST"
              action="{{ route('comptable.factures.generer-prestations') }}"
              onsubmit="return confirm('Confirmez-vous la création des factures pour les prestations sélectionnées ?');">
            @csrf

            <p>
                <label for="date_emission">Date d'émission</label><br>
                <input type="date"
                       id="date_emission"
                       name="date_emission"
                       value="{{ old('date_emission', now('Europe/Paris')->toDateString()) }}"
                       max="{{ now('Europe/Paris')->toDateString() }}">
            </p>

            @if ($prestations->isEmpty())
                <p>Aucune prestation disponible à facturer.</p>
            @else
                <div style="overflow-x:auto;">
                    <table>
                        <thead>
                            <tr>
                                <th>Sélection</th>
                                <th>Prestation</th>
                                <th>Client</th>
                                <th>Prix</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($prestations as $prestation)
                                <tr>
                                    <td>
                                        <input type="checkbox"
                                               name="prestation_ids[]"
                                               value="{{ $prestation->id }}"
                                               @checked(in_array($prestation->id, old('prestation_ids', [])))>
                                    </td>
                                    <td>{{ $prestation->type }}</td>
                                    <td>
                                        {{ $prestation->demande?->client?->prenom }}
                                        {{ $prestation->demande?->client?->nom }}
                                    </td>
                                    <td>
                                        {{ number_format((float) $prestation->prix, 2, ',', ' ') }} €
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>

                <p>
                    <button type="submit">Facturer les prestations sélectionnées</button>
                </p>
            @endif
        </form>
    </section>
@endsection
