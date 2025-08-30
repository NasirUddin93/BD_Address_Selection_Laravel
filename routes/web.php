<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\LocationController;

/*
|--------------------------------------------------------------------------
| Web Routes
|--------------------------------------------------------------------------
|
| Here is where you can register web routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "web" middleware group. Make something great!
|
*/

Route::get('/', function () {
    return view('welcome');
});


Route::get('/locations', [LocationController::class, 'index'])->name('locations.index');
Route::get('/get-districts/{division}', [LocationController::class, 'getDistricts']);
Route::get('/get-upazilas/{district}', [LocationController::class, 'getUpazilas']);
Route::get('/get-unions/{upazila}', [LocationController::class, 'getUnions']);
