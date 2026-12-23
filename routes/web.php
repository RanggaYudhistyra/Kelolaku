<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\ApprovalController;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\DashboardController;
use App\Http\Controllers\MasterController;
use App\Http\Controllers\PengadaanController;
use App\Http\Controllers\PenerimaanController;
use App\Http\Controllers\PenjualanController;
use App\Http\Controllers\ReturController;

// Autentikasi
Route::get('/login', [AuthController::class, 'showLogin'])->name('login');
Route::post('/login', [AuthController::class, 'login'])->name('login.post');
Route::post('/logout', [AuthController::class, 'logout'])->name('logout');

Route::middleware('cek.login')->group(function () {
    // Akses Bersama: Admin, Kasir, Gudang
    Route::get('/', [DashboardController::class, 'index'])->name('dashboard');
    Route::get('/kartu-stok', [DashboardController::class, 'kartuStok'])->name('kartu-stok');

    // Penjualan (Admin & Kasir; Gudang ditolak)
    Route::middleware('cek.role:admin,kasir')->group(function () {
        Route::get('/penjualan', [PenjualanController::class, 'index'])->name('penjualan.index');
        Route::post('/penjualan', [PenjualanController::class, 'store'])->name('penjualan.store');
        Route::get('/penjualan/{id}', [PenjualanController::class, 'show'])->name('penjualan.show');
        Route::post('/penjualan/{id}/item', [PenjualanController::class, 'storeItem'])->name('penjualan.item.store');
        Route::delete('/penjualan/item/{iddetail}', [PenjualanController::class, 'destroyItem'])->name('penjualan.item.destroy');
        Route::post('/penjualan/{id}/selesai', [PenjualanController::class, 'selesai'])->name('penjualan.selesai');
        Route::delete('/penjualan/{id}', [PenjualanController::class, 'destroy'])->name('penjualan.destroy');
    });

    // Operasional Gudang (Admin & Gudang; Kasir ditolak)
    Route::middleware('cek.role:admin,gudang')->group(function () {
        // Rekap Pengadaan (Gudang read-only)
        Route::get('/pengadaan', [PengadaanController::class, 'index'])->name('pengadaan.index');
        Route::get('/pengadaan/{id}', [PengadaanController::class, 'show'])->name('pengadaan.show');

        // Penerimaan Barang
        Route::get('/penerimaan', [PenerimaanController::class, 'index'])->name('penerimaan.index');
        Route::post('/penerimaan', [PenerimaanController::class, 'store'])->name('penerimaan.store');
        Route::get('/penerimaan/{id}', [PenerimaanController::class, 'show'])->name('penerimaan.show');
        Route::post('/penerimaan/{id}/item', [PenerimaanController::class, 'storeItem'])->name('penerimaan.item.store');

        // Pengajuan Retur Barang
        Route::get('/retur', [ReturController::class, 'index'])->name('retur.index');
        Route::post('/retur', [ReturController::class, 'store'])->name('retur.store');
        Route::get('/retur/{id}', [ReturController::class, 'show'])->name('retur.show');
        Route::post('/retur/{id}/item', [ReturController::class, 'storeItem'])->name('retur.item.store');
    });

    // Akses Khusus Admin
    Route::middleware('cek.role:admin')->group(function () {
        // Post-Void Penjualan
        Route::post('/penjualan/{id}/void', [PenjualanController::class, 'void'])->name('penjualan.void');

        // Pusat Persetujuan (Harga & Retur)
        Route::get('/approval', [ApprovalController::class, 'index'])->name('approval.index');
        Route::post('/approval/harga/{id}/setujui', [ApprovalController::class, 'setujuiHarga'])->name('approval.harga.setujui');
        Route::post('/approval/harga/{id}/tolak', [ApprovalController::class, 'tolakHarga'])->name('approval.harga.tolak');
        Route::post('/approval/retur/{id}/setujui', [ApprovalController::class, 'setujuiRetur'])->name('approval.retur.setujui');
        Route::post('/approval/retur/{id}/tolak', [ApprovalController::class, 'tolakRetur'])->name('approval.retur.tolak');

        // Mutasi Pengadaan (Hanya Admin)
        Route::post('/pengadaan', [PengadaanController::class, 'store'])->name('pengadaan.store');
        Route::post('/pengadaan/{id}/item', [PengadaanController::class, 'storeItem'])->name('pengadaan.item.store');
        Route::delete('/pengadaan/item/{iddetail}', [PengadaanController::class, 'destroyItem'])->name('pengadaan.item.destroy');
        Route::post('/pengadaan/{id}/batal', [PengadaanController::class, 'batal'])->name('pengadaan.batal');

        // Data Master
        Route::get('/master/barang', [MasterController::class, 'barangIndex'])->name('master.barang');
        Route::post('/master/barang', [MasterController::class, 'barangStore'])->name('master.barang.store');
        Route::put('/master/barang/{id}', [MasterController::class, 'barangUpdate'])->name('master.barang.update');
        Route::delete('/master/barang/{id}', [MasterController::class, 'barangDestroy'])->name('master.barang.destroy');

        Route::get('/master/satuan', [MasterController::class, 'satuanIndex'])->name('master.satuan');
        Route::post('/master/satuan', [MasterController::class, 'satuanStore'])->name('master.satuan.store');
        Route::put('/master/satuan/{id}', [MasterController::class, 'satuanUpdate'])->name('master.satuan.update');
        Route::delete('/master/satuan/{id}', [MasterController::class, 'satuanDestroy'])->name('master.satuan.destroy');

        Route::get('/master/vendor', [MasterController::class, 'vendorIndex'])->name('master.vendor');
        Route::post('/master/vendor', [MasterController::class, 'vendorStore'])->name('master.vendor.store');
        Route::put('/master/vendor/{id}', [MasterController::class, 'vendorUpdate'])->name('master.vendor.update');
        Route::delete('/master/vendor/{id}', [MasterController::class, 'vendorDestroy'])->name('master.vendor.destroy');

        Route::get('/master/margin', [MasterController::class, 'marginIndex'])->name('master.margin');
        Route::post('/master/margin', [MasterController::class, 'marginStore'])->name('master.margin.store');
        Route::post('/master/margin/{id}/aktifkan', [MasterController::class, 'marginAktifkan'])->name('master.margin.aktifkan');
        Route::delete('/master/margin/{id}', [MasterController::class, 'marginDestroy'])->name('master.margin.destroy');

        Route::get('/master/user', [MasterController::class, 'userIndex'])->name('master.user');
        Route::post('/master/user', [MasterController::class, 'userStore'])->name('master.user.store');
        Route::put('/master/user/{id}', [MasterController::class, 'userUpdate'])->name('master.user.update');
        Route::delete('/master/user/{id}', [MasterController::class, 'userDestroy'])->name('master.user.destroy');
    });
});
