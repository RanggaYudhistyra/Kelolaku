<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class DashboardController extends Controller
{
    public function index()
    {
        $role = strtolower(trim(session('user.nama_role', '')));

        $ringkasan = DB::select('SELECT * FROM v_dashboard_ringkasan LIMIT 1')[0] ?? null;
        $stokBarang = DB::select('SELECT * FROM v_stok_barang ORDER BY Stok ASC, `Nama Barang` ASC');
        $penjualanHarian = $role === 'gudang'
            ? []
            : DB::select('SELECT * FROM v_penjualan_harian ORDER BY Tanggal DESC LIMIT 7');

        $pengadaanTerbaru = $role === 'gudang'
            ? DB::select('SELECT * FROM v_pengadaan ORDER BY `ID Pengadaan` DESC LIMIT 7')
            : [];

        $pendingHargaCount = 0;
        $pendingReturCount = (int) (DB::select(
            "SELECT COUNT(*) AS total FROM retur r
            WHERE r.status = 'A'
            AND EXISTS (SELECT 1 FROM detail_retur dr WHERE dr.idretur = r.idretur)"
        )[0]->total ?? 0);

        return view('dashboard.index', compact(
            'ringkasan',
            'stokBarang',
            'penjualanHarian',
            'pengadaanTerbaru',
            'pendingHargaCount',
            'pendingReturCount'
        ));
    }

    public function kartuStok(Request $request)
    {
        $idbarang = $request->query('idbarang') ?: null;
        $daftarBarang = DB::select('SELECT idbarang, nama FROM barang ORDER BY nama ASC');

        if ($idbarang) {
            $ringkasanStok = [];
            $stokTerpilih = DB::select(
                'SELECT * FROM v_stok_barang WHERE `ID Barang` = ? LIMIT 1',
                [$idbarang]
            )[0] ?? null;

            $ringkasanMutasi = DB::select(
                'SELECT COALESCE(SUM(Masuk), 0) AS total_masuk,
                        COALESCE(SUM(Keluar), 0) AS total_keluar
                 FROM v_kartu_stok
                 WHERE `ID Barang` = ?',
                [$idbarang]
            )[0] ?? null;

            $kartuStok = DB::select(
                'SELECT * FROM v_kartu_stok WHERE `ID Barang` = ? ORDER BY `ID Kartu Stok` DESC',
                [$idbarang]
            );
        } else {
            $ringkasanStok = DB::select('SELECT * FROM v_stok_barang ORDER BY Stok ASC, `Nama Barang` ASC');
            $stokTerpilih = null;
            $ringkasanMutasi = null;
            $kartuStok = DB::select('SELECT * FROM v_kartu_stok ORDER BY `ID Kartu Stok` DESC');
        }

        return view('dashboard.kartu_stok', compact(
            'ringkasanStok',
            'stokTerpilih',
            'ringkasanMutasi',
            'kartuStok',
            'daftarBarang',
            'idbarang'
        ));
    }
}
