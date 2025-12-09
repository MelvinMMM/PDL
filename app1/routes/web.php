<?php

use Illuminate\Support\Facades\Route;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider within a group which
| contains the "web" middleware group. Now create something great!
|
*/

Route::get('/', function () {
    return view('welcome');
});

Route::get('/dashboard', function () {
    return view('dashboard');
})->middleware(['auth', 'verified'])->name('dashboard');

require __DIR__.'/auth.php';

use Illuminate\Support\Facades\Mail;

Route::get('/test-mail', function () {
    Mail::raw('Ceci est un mail de test depuis app1.', function ($message) {
        $message->to('test@example.com')
                ->subject('Test mail app1');
    });

    return 'Mail envoyé (si tout va bien).';
});
