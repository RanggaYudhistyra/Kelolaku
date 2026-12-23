<?php

namespace App\Http\Controllers;

use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ReturController extends Controller
{
    public function index()
    {
        $daftarRetur = DB::select('SELECT * FROM v_retur ORDER BY `ID Retur` DESC');
        $daftarPenerimaan = DB::select("SELECT * FROM v_penerimaan WHERE Status <> 'Batal' ORDER BY `ID Penerimaan` DESC");

        return view('retur.index', compact('daftarRetur', 'daftarPenerimaan'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'idpenerimaan' => 'required|integer',
        ]);

        try {
            $result = DB::select('CALL sp_buat_retur(?, ?)', [
                $request->idpenerimaan,
                session('user.iduser'),
            ]);

            $idretur = $result[0]->idretur;

            return redirect()
                ->route('retur.show', $idretur)
                ->with('success', 'Draft Pengajuan Retur ' . $idretur . ' dibuat. Tambahkan barang yang akan diajukan ke Admin.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal membuat pengajuan retur.');
        }
    }

    public function show($id)
    {
        $headers = DB::select('SELECT * FROM v_retur WHERE `ID Retur` = ? LIMIT 1', [$id]);
        if (empty($headers)) {
            return redirect()->route('retur.index')->with('error', 'Data retur tidak ditemukan.');
        }
        $header = $headers[0];

        $details = DB::select('SELECT * FROM v_riwayat_retur WHERE `ID Retur` = ?', [$id]);

        $itemBisaRetur = $header->kode_status === 'A'
            ? DB::select(
                'SELECT dpn.iddetail_penerimaan, b.nama AS nama_barang, dpn.jumlah_terima,
                        fn_sisa_retur(dpn.iddetail_penerimaan) AS sisa_retur,
                        fn_stok_barang(dpn.barang_idbarang) AS stok_saat_ini
                 FROM detail_penerimaan dpn
                 JOIN barang b ON b.idbarang = dpn.barang_idbarang
                 WHERE dpn.idpenerimaan = ? AND fn_sisa_retur(dpn.iddetail_penerimaan) > 0',
                [$header->{'ID Penerimaan'}]
            )
            : [];

        return view('retur.show', compact('header', 'details', 'itemBisaRetur'));
    }

    public function storeItem(Request $request, $id)
    {
        $request->validate([
            'iddetail_penerimaan' => 'required|integer',
            'jumlah'              => 'required|integer|min:1',
            'alasan'              => 'required|string|max:200',
        ]);

        try {
            DB::statement('CALL sp_tambah_detail_retur(?, ?, ?, ?)', [
                $id,
                $request->iddetail_penerimaan,
                $request->jumlah,
                $request->alasan,
            ]);

            return back()->with('success', 'Item ditambahkan ke pengajuan retur. Stok baru akan dipotong setelah Admin menyetujui.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menyimpan detail retur.');
        }
    }
}
