<?php

namespace App\Http\Controllers;

use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class ApprovalController extends Controller
{
    public function index()
    {
        $pengajuanHarga = DB::select(
            "SELECT * FROM v_pengajuan_harga WHERE kode_status_harga = 'P' ORDER BY `ID Detail Penerimaan` DESC"
        );
        $riwayatHarga = DB::select(
            "SELECT * FROM v_pengajuan_harga WHERE kode_status_harga IN ('S', 'T') ORDER BY `Waktu Proses` DESC LIMIT 10"
        );

        $pengajuanRetur = DB::select(
            "SELECT * FROM v_retur
            WHERE kode_status = 'A' AND `Jumlah Jenis Item` > 0
            ORDER BY `ID Retur` DESC"
        );

        $detailReturPending = DB::select(
            "SELECT * FROM v_riwayat_retur WHERE kode_status = 'A' ORDER BY `ID Retur` DESC"
        );

        $itemsByRetur = [];
        foreach ($detailReturPending as $row) {
            $itemsByRetur[$row->{'ID Retur'}][] = $row;
        }

        $riwayatRetur = DB::select(
            "SELECT * FROM v_retur WHERE kode_status IN ('S', 'T') ORDER BY `Waktu Proses` DESC LIMIT 10"
        );

        return view('approval.index', compact(
            'pengajuanHarga',
            'riwayatHarga',
            'pengajuanRetur',
            'itemsByRetur',
            'riwayatRetur'
        ));
    }

    public function setujuiHarga($id)
    {
        try {
            DB::statement('CALL sp_setujui_harga(?, ?)', [$id, session('user.iduser')]);
            return back()->with('success', 'Perubahan harga pokok disetujui. Harga master barang telah diperbarui.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menyetujui perubahan harga.');
        }
    }

    public function tolakHarga(Request $request, $id)
    {
        $request->validate([
            'catatan_admin' => 'nullable|string|max:200',
        ]);

        try {
            DB::statement('CALL sp_tolak_harga(?, ?, ?)', [
                $id,
                session('user.iduser'),
                $request->catatan_admin,
            ]);
            return back()->with('success', 'Pengajuan perubahan harga ditolak. Harga master tetap memakai harga lama.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menolak perubahan harga.');
        }
    }

    public function setujuiRetur($id)
    {
        try {
            DB::statement('CALL sp_setujui_retur(?, ?)', [$id, session('user.iduser')]);
            return back()->with('success', 'Pengajuan Retur ' . $id . ' disetujui & dieksekusi. Stok barang otomatis dikurangi di Kartu Stok.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menyetujui retur.');
        }
    }

    public function tolakRetur(Request $request, $id)
    {
        $request->validate([
            'catatan_admin' => 'nullable|string|max:200',
        ]);

        try {
            DB::statement('CALL sp_tolak_retur(?, ?, ?)', [
                $id,
                session('user.iduser'),
                $request->catatan_admin,
            ]);
            return back()->with('success', 'Pengajuan Retur ' . $id . ' ditolak. Stok tidak berubah dan kuota retur dikembalikan.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menolak retur.');
        }
    }
}
