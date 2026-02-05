<?php

use App\Http\Controllers\AuthController;
use App\Http\Controllers\ActivityLogController;
use App\Http\Controllers\ApresiasiDokterController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\DokterController;
use App\Http\Controllers\JadwalDokterController;
use App\Http\Controllers\JadwalRsController;
use App\Http\Controllers\KategoriPengaduanController;
use App\Http\Controllers\LevelController;
use App\Http\Controllers\MenuAccessController;
use App\Http\Controllers\MenuController;
use App\Http\Controllers\PengaduanController;
use App\Http\Controllers\SpesialisController;
use App\Http\Controllers\UserController;
use Illuminate\Support\Facades\Route;

Route::get('/', function () {
    return auth()->check() ? redirect()->route('dashboard') : redirect()->route('login');
});

Route::middleware('guest')->group(function () {
    Route::get('/login', [AuthController::class, 'showLogin'])->name('login');
    Route::post('/login', [AuthController::class, 'login'])->name('login.post');

    Route::get('/register', [AuthController::class, 'showRegister'])->name('register');
    Route::post('/register', [AuthController::class, 'register'])->name('register.post');
});

Route::post('/logout', [AuthController::class, 'logout'])->middleware('auth')->name('logout');

Route::middleware('auth')->group(function () {
    Route::get('/dashboard', [DashboardController::class, 'index'])->name('dashboard');

    Route::get('/activity-logs', [ActivityLogController::class, 'index'])->name('activity-logs.index');
    Route::get('/activity-logs/{activity_log}', [ActivityLogController::class, 'show'])->name('activity-logs.show');

    Route::patch('/pengaduan/{pengaduan}/status', [PengaduanController::class, 'updateStatus'])
        ->middleware('role:superadmin,admin')
        ->name('pengaduan.update-status');

    Route::resource('pengaduan', PengaduanController::class);

    Route::get('/apresiasi-dokter', [ApresiasiDokterController::class, 'index'])->name('apresiasi-dokter.index');
    Route::get('/apresiasi-dokter/create', [ApresiasiDokterController::class, 'create'])->name('apresiasi-dokter.create');
    Route::post('/apresiasi-dokter', [ApresiasiDokterController::class, 'store'])->name('apresiasi-dokter.store');
    Route::delete('/apresiasi-dokter/{apresiasi_dokter}', [ApresiasiDokterController::class, 'destroy'])->name('apresiasi-dokter.destroy');

    Route::middleware('role:superadmin,admin')->group(function () {
        Route::resource('kategori-pengaduan', KategoriPengaduanController::class)->except(['show']);
        Route::resource('spesialis', SpesialisController::class)->parameters(['spesialis' => 'spesialis'])->except(['show']);
        Route::resource('dokter', DokterController::class)->except(['show']);
        Route::resource('jadwal-dokter', JadwalDokterController::class)->except(['show']);
        Route::resource('jadwal-rs', JadwalRsController::class)->except(['show']);

        Route::get('/menu-access', [MenuAccessController::class, 'edit'])->name('menu-access.edit');
        Route::post('/menu-access', [MenuAccessController::class, 'update'])->name('menu-access.update');
    });

    Route::middleware('role:superadmin')->group(function () {
        Route::resource('users', UserController::class)->except(['show']);
        Route::resource('levels', LevelController::class)->except(['show']);
        Route::resource('menus', MenuController::class)->except(['show']);
    });
});
