@extends('layouts.app')

@section('title', 'Ajouter un client')

@section('content')
<div class="container">
    <h1>Ajouter un client</h1>

    @if ($errors->any())
        <div class="card">
            <ul>
                @foreach ($errors->all() as $error)
                    <li>{{ $error }}</li>
                @endforeach
            </ul>
        </div>
    @endif

    <div class="card">
        <form method="POST" action="{{ route('admin.clients.store') }}">
            @csrf

            <p>
                <label for="nom">Nom *</label><br>
                <input id="nom" name="nom" value="{{ old('nom') }}" required>
            </p>

            <p>
                <label for="prenom">Prénom *</label><br>
                <input id="prenom" name="prenom" value="{{ old('prenom') }}" required>
            </p>

            <p>
                <label for="email">Email *</label><br>
                <input id="email" type="email" name="email" value="{{ old('email') }}" required>
            </p>

            <p>
                <label for="telephone">Téléphone</label><br>
                <input id="telephone" name="telephone" value="{{ old('telephone') }}">
            </p>

            <p>
                <label for="adresse">Adresse</label><br>
                <input id="adresse" name="adresse" value="{{ old('adresse') }}">
            </p>

            <button type="submit">Enregistrer le client</button>
            <a href="{{ route('admin.clients.index') }}">Annuler</a>
        </form>
    </div>
</div>
@endsection
