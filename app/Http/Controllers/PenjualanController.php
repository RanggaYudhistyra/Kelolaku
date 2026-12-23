<?php

namespace App\Http\Controllers;

use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class PenjualanController extends Controller
{
    public function index()
    {
        $penjualan = DB::select('SELECT * FROM v_penjualan ORDER BY `ID Penjualan` DESC');
        return view('penjualan.index', compact('penjualan'));
    }

    public function store()
    {
        try {
            $result = DB::select('CALL sp_buat_penjualan(?)', [
                session('user.iduser'),
            ]);

            $idpenjualan = $result[0]->idpenjualan;

            return redirect()
                ->route('penjualan.show', $idpenjualan)
                ->with('success', 'Draft Nota Penjualan ' . $idpenjualan . ' berhasil dibuat.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal membuat transaksi penjualan.');
        }
    }

    public function show($id)
    {
        $headers = DB::select('SELECT * FROM v_penjualan WHERE `ID Penjualan` = ? LIMIT 1', [$id]);
        if (empty($headers)) {
            return redirect()->route('penjualan.index')->with('error', 'Nota penjualan tidak ditemukan.');
        }
        $header = $headers[0];

        $details = DB::select(
            'SELECT * FROM v_detail_penjualan WHERE `ID Penjualan` = ? ORDER BY `ID Detail Penjualan` ASC',
            [$id]
        );
        $katalogKasir = DB::select('SELECT * FROM v_barang_kasir ORDER BY `Nama Barang` ASC');

        return view('penjualan.show', compact('header', 'details', 'katalogKasir'));
    }

    public function storeItem(Request $request, $id)
    {
        $request->validate([
            'idbarang' => 'required|integer',
            'jumlah'   => 'required|integer|min:1',
        ]);

        try {
            DB::statement('CALL sp_tambah_detail_penjualan(?, ?, ?)', [
                $id,
                $request->idbarang,
                $request->jumlah,
            ]);

            return back()->with('success', 'Item ditambahkan ke keranjang. Harga jual & potongan stok dihitung otomatis.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menambahkan item penjualan.');
        }
    }

    public function destroyItem($iddetail)
    {
        try {
            DB::statement('CALL sp_hapus_detail_penjualan(?)', [$iddetail]);
            return back()->with('success', 'Item dihapus dari keranjang dan stok otomatis dipulihkan di Kartu Stok (via Trigger).');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menghapus item penjualan.');
        }
    }

    public function selesai($id)
    {
        try {
            DB::statement('CALL sp_selesaikan_penjualan(?)', [$id]);
            return redirect()
                ->route('penjualan.show', $id)
                ->with('success', 'Pembayaran dikonfirmasi. Nota Penjualan ' . $id . ' telah dikunci (Read-Only).');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal mengonfirmasi pembayaran.');
        }
    }

    public function destroy($id)
    {
        try {
            DB::statement('CALL sp_hapus_penjualan(?)', [$id]);
            return redirect()
                ->route('penjualan.index')
                ->with('success', 'Draft Nota ' . $id . ' berhasil dihapus.');
        } catch (QueryException $e) {
            if (($e->errorInfo[1] ?? 0) === 1451) {
                return back()->with('error', 'Draft nota tidak dapat dihapus karena masih berisi barang (FK ON DELETE RESTRICT). Hapus seluruh item terlebih dahulu.');
            }
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal menghapus draft nota.');
        }
    }

    public function void($id)
    {
        try {
            DB::statement('CALL sp_void_penjualan(?)', [$id]);
            return redirect()
                ->route('penjualan.show', $id)
                ->with('success', 'Nota Penjualan ' . $id . ' berhasil di-Void (status menjadi Batal). Nomor nota tetap tersimpan dan stok dikembalikan otomatis.');
        } catch (QueryException $e) {
            return back()->with('error', $e->errorInfo[2] ?? 'Gagal memproses Void nota.');
        }
    }
}
