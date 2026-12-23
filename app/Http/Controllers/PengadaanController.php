<?php

namespace App\Http\Controllers;

use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PengadaanController extends Controller
{
    public function index()
    {
        $pengadaan = DB::select('SELECT * FROM v_pengadaan ORDER BY `ID Pengadaan` DESC');
        $vendorAktif = DB::select('SELECT * FROM v_vendor_aktif ORDER BY `Nama Vendor` ASC');

        return view('pengadaan.index', compact('pengadaan', 'vendorAktif'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'vendor_idvendor' => 'required|integer',
        ]);

        try {
            $result = DB::select('CALL sp_buat_pengadaan(?, ?)', [
                session('user.iduser'),
                $request->vendor_idvendor,
            ]);

            $idpengadaan = $result[0]->idpengadaan;

            return redirect()
                ->route('pengadaan.show', $idpengadaan)
                ->with('success', 'Draft Pengadaan ' . $idpengadaan . ' berhasil dibuat. Silakan tambahkan daftar barang.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal membuat pengadaan.');
        }
    }

    public function show($id)
    {
        $headers = DB::select('SELECT * FROM v_pengadaan WHERE `ID Pengadaan` = ? LIMIT 1', [$id]);
        if (empty($headers)) {
            return redirect()->route('pengadaan.index')->with('error', 'Data pengadaan tidak ditemukan.');
        }
        $header = $headers[0];

        $details = DB::select('SELECT * FROM v_detail_pengadaan WHERE `ID Pengadaan` = ? ORDER BY `ID Detail Pengadaan` ASC', [$id]);
        $sisaItems = DB::select('SELECT * FROM v_sisa_pengadaan WHERE `ID Pengadaan` = ?', [$id]);
        $barangAktif = DB::select("SELECT * FROM v_barang WHERE `Status Barang` = 'Aktif' ORDER BY `Nama Barang` ASC");

        $cekPenerimaan = DB::select(
            "SELECT COUNT(*) AS total FROM penerimaan WHERE idpengadaan = ? AND status <> 'B'",
            [$id]
        );
        $sudahAdaPenerimaan = ($cekPenerimaan[0]->total ?? 0) > 0;

        return view('pengadaan.show', compact('header', 'details', 'sisaItems', 'barangAktif', 'sudahAdaPenerimaan'));
    }

    public function storeItem(Request $request, $id)
    {
        $request->validate([
            'idbarang'     => 'required|integer',
            'harga_satuan' => 'required|integer|min:1',
            'jumlah'       => 'required|integer|min:1',
        ]);

        try {
            DB::statement('CALL sp_tambah_detail_pengadaan(?, ?, ?, ?)', [
                $id,
                $request->idbarang,
                $request->harga_satuan,
                $request->jumlah,
            ]);

            return back()->with('success', 'Item pengadaan berhasil ditambahkan dan total/PPN diperbarui otomatis.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menambahkan item pengadaan.');
        }
    }

    public function destroyItem($iddetail)
    {
        try {
            DB::statement('CALL sp_hapus_detail_pengadaan(?)', [$iddetail]);
            return back()->with('success', 'Item pengadaan berhasil dihapus.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menghapus item pengadaan.');
        }
    }

    public function batal($id)
    {
        try {
            DB::statement('CALL sp_batal_pengadaan(?)', [$id]);
            return back()->with('success', 'Pengadaan ' . $id . ' berhasil dibatalkan.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal membatalkan pengadaan.');
        }
    }
}
