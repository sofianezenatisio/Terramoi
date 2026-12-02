<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\DossierController;
use App\Http\Controllers\ContratController;
use App\Http\Controllers\ParcelleController;
use App\Http\Controllers\SiteController;
use App\Http\Controllers\ClientController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\DemandeController;
use App\Http\Controllers\ComptabiliteController;

Route::get('/', [AuthController::class, 'redirectToDashboard'])
    ->middleware('auth')
    ->name('welcome');

Route::get('/connexion', [AuthController::class, 'showLogin'])
    ->name('login');

Route::post('/connexion', [AuthController::class, 'login'])
    ->middleware('guest')
    ->name('login.post');

Route::post('/deconnexion', [AuthController::class, 'logout'])
    ->middleware('auth')
    ->name('logout');

/*
|--------------------------------------------------------------------------
| Administration
|--------------------------------------------------------------------------
*/
Route::middleware(['auth', 'role:admin'])->group(function () {
    Route::get('/admin', fn () => view('admin.dashboard'))
        ->name('admin.dashboard');

    Route::get('/admin/sites', [SiteController::class, 'index'])
        ->name('admin.sites.index');

    Route::get('/admin/sites/{id}', [SiteController::class, 'show'])
        ->whereNumber('id')
        ->name('admin.sites.show');

    Route::get('/admin/clients', [ClientController::class, 'index'])
        ->name('admin.clients.index');

    // Création client : avant la route {id}
    Route::get('/admin/clients/creer', [ClientController::class, 'create'])
        ->name('admin.clients.create');

    Route::post('/admin/clients', [ClientController::class, 'store'])
        ->name('admin.clients.store');

    Route::get('/admin/clients/{id}', [ClientController::class, 'show'])
        ->whereNumber('id')
        ->name('admin.clients.show');

    Route::delete('/admin/clients/{id}', [ClientController::class, 'destroy'])
        ->whereNumber('id')
        ->name('admin.clients.destroy');

    Route::post('/admin/clients/{id}/compte', [ClientController::class, 'createAccount'])
        ->whereNumber('id')
        ->name('admin.clients.create-account');

    Route::get('/admin/contrats', [ContratController::class, 'index'])
        ->name('admin.contrats.index');

    Route::get('/dossiers/{id}', [DossierController::class, 'show'])
        ->name('dossiers.show');

    Route::get('/gererContrats/{id}', [ContratController::class, 'show'])
        ->name('contrats.show');

    Route::get('/sites/parcelles/{id}', [ParcelleController::class, 'show'])
        ->name('parcelles.show');
});

/*
|--------------------------------------------------------------------------
| Espace gestionnaire
|--------------------------------------------------------------------------
*/
Route::middleware(['auth', 'role:gestionnaire'])->group(function () {
    Route::get('/gestionnaire', [DashboardController::class, 'manager'])
        ->name('manager.dashboard');

    Route::patch('/gestionnaire/demandes/{id}/statut', [DemandeController::class, 'updateStatut'])
        ->whereNumber('id')
        ->name('manager.demandes.statut');
});

/*
|--------------------------------------------------------------------------
| Espace client
|--------------------------------------------------------------------------
*/
Route::middleware(['auth', 'role:client'])->group(function () {
    Route::get('/client', [DashboardController::class, 'client'])
        ->name('client.dashboard');
});

/*
|--------------------------------------------------------------------------
| Espace comptable
|--------------------------------------------------------------------------
*/
Route::middleware(['auth', 'role:comptable'])->group(function () {
    Route::get('/comptable', [ComptabiliteController::class, 'index'])
        ->name('comptable.dashboard');

    Route::get('/comptable/factures', [ComptabiliteController::class, 'factures'])
        ->name('comptable.factures.index');

    Route::get('/comptable/factures/{id}', [ComptabiliteController::class, 'showFacture'])
        ->whereNumber('id')
        ->name('comptable.factures.show');

    Route::post('/comptable/factures/{id}/paiements', [ComptabiliteController::class, 'enregistrerPaiement'])
        ->whereNumber('id')
        ->name('comptable.factures.paiements.store');

    Route::get('/comptable/factures/creer', [ComptabiliteController::class, 'creer'])
        ->name('comptable.factures.creer');

    Route::post('/comptable/factures/generer-mensuelles', [ComptabiliteController::class, 'genererMensuelles'])
        ->name('comptable.factures.generer-mensuelles');

    Route::post('/comptable/factures/generer-prestations', [ComptabiliteController::class, 'genererPrestations'])
        ->name('comptable.factures.generer-prestations');
});

Route::fallback(fn () => abort(404));
