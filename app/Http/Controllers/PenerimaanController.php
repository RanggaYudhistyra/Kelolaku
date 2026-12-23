<?php

namespace App\Http\Controllers;

use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PenerimaanController extends Controller
{
    public function index()
    {
        $penerimaan = DB::select('SELECT * FROM v_penerimaan ORDER BY `ID Penerimaan` DESC');
        $pengadaanProses = DB::select("SELECT * FROM v_pengadaan WHERE Status = 'Proses' ORDER BY `ID Pengadaan` DESC");

        return view('penerimaan.index', compact('penerimaan', 'pengadaanProses'));
    }

    public function store(Request $request)
    {
        $request->validate([
            'idpengadaan' => 'required|integer',
        ]);

        try {
            $result = DB::select('CALL sp_buat_penerimaan(?, ?)', [
                $request->idpengadaan,
                session('user.iduser'),
            ]);

            $idpenerimaan = $result[0]->idpenerimaan;

            return redirect()
                ->route('penerimaan.show', $idpenerimaan)
                ->with('success', 'Dokumen Penerimaan ' . $idpenerimaan . ' berhasil dibuat.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal membuat penerimaan.');
        }
    }

    public function show($id)
    {
        $headers = DB::select('SELECT * FROM v_penerimaan WHERE `ID Penerimaan` = ? LIMIT 1', [$id]);
        if (empty($headers)) {
            return redirect()->route('penerimaan.index')->with('error', 'Data penerimaan tidak ditemukan.');
        }
        $header = $headers[0];

        $details = DB::select('SELECT * FROM v_detail_penerimaan WHERE `ID Penerimaan` = ? ORDER BY `ID Detail Penerimaan` ASC', [$id]);

        $sisaPO = DB::select(
            'SELECT s.*,
                    (SELECT dp.harga_satuan FROM detail_pengadaan dp
                     WHERE dp.idpengadaan = s.`ID Pengadaan` AND dp.idbarang = s.`ID Barang` LIMIT 1) AS harga_po,
                    (SELECT b.harga FROM barang b
                     WHERE b.idbarang = s.`ID Barang` LIMIT 1) AS harga_pokok
             FROM v_sisa_pengadaan s
             WHERE s.`ID Pengadaan` = ? AND s.Sisa > 0',
            [$header->{'ID Pengadaan'}]
        );

        return view('penerimaan.show', compact('header', 'details', 'sisaPO'));
    }

    public function storeItem(Request $request, $id)
    {
        $request->validate([
            'barang_idbarang'     => 'required|integer',
            'jumlah_terima'       => 'required|integer|min:1',
            'harga_satuan_terima' => 'required|integer|min:1',
            'catatan_harga'       => 'nullable|string|max:200',
        ]);

        try {
            $hargaMaster = (int) (DB::select(
                'SELECT harga FROM barang WHERE idbarang = ? LIMIT 1',
                [$request->barang_idbarang]
            )[0]->harga ?? 0);

            DB::statement('CALL sp_tambah_detail_penerimaan(?, ?, ?, ?, ?, ?)', [
                $id,
                $request->barang_idbarang,
                $request->jumlah_terima,
                $request->harga_satuan_terima,
                $request->catatan_harga,
                session('user.iduser'),
            ]);

            if ($hargaMaster > 0 && (int) $request->harga_satuan_terima !== $hargaMaster) {
                return back()->with(
                    'success',
                    'Barang diterima & stok langsung bertambah. Karena harga terima berbeda dari harga pokok lama (Rp' . number_format($hargaMaster, 0, ',', '.') . '), pengajuan perubahan harga telah dikirim ke Admin untuk disetujui.'
                );
            }

            return back()->with('success', 'Barang diterima dan stok otomatis bertambah di Kartu Stok.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menyimpan detail penerimaan.');
        }
    }
}
