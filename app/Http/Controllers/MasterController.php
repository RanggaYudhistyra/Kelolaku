<?php

namespace App\Http\Controllers;

use Illuminate\Database\QueryException;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class MasterController extends Controller
{
    private function handleDbError(QueryException $e, string $defaultMsg): string
    {
        $errorCode = $e->errorInfo[1] ?? 0;
        if ($errorCode === 1451) {
            return 'Data tidak dapat dihapus karena sudah digunakan dalam transaksi. Ubah statusnya menjadi Nonaktif.';
        }
        if ($errorCode === 1062) {
            return 'Data duplikat terdeteksi (nama/username sudah terdaftar).';
        }
        return $defaultMsg . ' (' . ($e->errorInfo[2] ?? $e->getMessage()) . ')';
    }

    // =========================================================================
    // 1. MASTER BARANG
    // =========================================================================
    public function barangIndex()
    {
        $barang = DB::select('SELECT * FROM v_barang ORDER BY `ID Barang` ASC');
        $barangRaw = collect(DB::select('SELECT idbarang, idsatuan, status FROM barang'))->keyBy('idbarang');
        $satuanAktif = DB::select('SELECT * FROM v_satuan_aktif ORDER BY `Nama Satuan` ASC');

        return view('master.barang', compact('barang', 'barangRaw', 'satuanAktif'));
    }

    public function barangStore(Request $request)
    {
        $request->validate([
            'jenis'    => 'required|string|size:1',
            'nama'     => 'required|string|max:45',
            'idsatuan' => 'required|integer',
            'harga'    => 'required|integer|min:0',
            'status'   => 'required|in:0,1',
        ]);

        try {
            DB::insert(
                'INSERT INTO barang (jenis, nama, idsatuan, status, harga) VALUES (?, ?, ?, ?, ?)',
                [strtoupper($request->jenis), $request->nama, $request->idsatuan, $request->status, $request->harga]
            );
            return back()->with('success', 'Barang baru berhasil ditambahkan.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menambah barang.'));
        }
    }

    public function barangUpdate(Request $request, $id)
    {
        $request->validate([
            'jenis'    => 'required|string|size:1',
            'nama'     => 'required|string|max:45',
            'idsatuan' => 'required|integer',
            'harga'    => 'required|integer|min:0',
            'status'   => 'required|in:0,1',
        ]);

        try {
            DB::update(
                'UPDATE barang SET jenis = ?, nama = ?, idsatuan = ?, status = ?, harga = ? WHERE idbarang = ?',
                [strtoupper($request->jenis), $request->nama, $request->idsatuan, $request->status, $request->harga, $id]
            );
            return back()->with('success', 'Data barang berhasil diperbarui.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal mengubah barang.'));
        }
    }

    public function barangDestroy($id)
    {
        try {
            DB::delete('DELETE FROM barang WHERE idbarang = ?', [$id]);
            return back()->with('success', 'Barang berhasil dihapus.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menghapus barang.'));
        }
    }

    // =========================================================================
    // 2. MASTER SATUAN
    // =========================================================================
    public function satuanIndex()
    {
        $satuan = DB::select('SELECT * FROM v_satuan ORDER BY `ID Satuan` ASC');
        return view('master.satuan', compact('satuan'));
    }

    public function satuanStore(Request $request)
    {
        $request->validate([
            'nama_satuan' => 'required|string|max:45',
            'status'      => 'required|in:0,1',
        ]);

        try {
            DB::insert(
                'INSERT INTO satuan (nama_satuan, status) VALUES (?, ?)',
                [$request->nama_satuan, $request->status]
            );
            return back()->with('success', 'Satuan baru berhasil ditambahkan.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menambah satuan.'));
        }
    }

    public function satuanUpdate(Request $request, $id)
    {
        $request->validate([
            'nama_satuan' => 'required|string|max:45',
            'status'      => 'required|in:0,1',
        ]);

        try {
            DB::update(
                'UPDATE satuan SET nama_satuan = ?, status = ? WHERE idsatuan = ?',
                [$request->nama_satuan, $request->status, $id]
            );
            return back()->with('success', 'Satuan berhasil diperbarui.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal mengubah satuan.'));
        }
    }

    public function satuanDestroy($id)
    {
        try {
            DB::delete('DELETE FROM satuan WHERE idsatuan = ?', [$id]);
            return back()->with('success', 'Satuan berhasil dihapus.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menghapus satuan.'));
        }
    }

    // =========================================================================
    // 3. MASTER VENDOR
    // =========================================================================
    public function vendorIndex()
    {
        $vendor = DB::select('SELECT * FROM v_vendor ORDER BY `ID Vendor` ASC');
        return view('master.vendor', compact('vendor'));
    }

    public function vendorStore(Request $request)
    {
        $request->validate([
            'nama_vendor' => 'required|string|max:100',
            'badan_hukum' => 'required|in:Y,N',
            'status'      => 'required|in:0,1',
        ]);

        try {
            DB::insert(
                'INSERT INTO vendor (nama_vendor, badan_hukum, status) VALUES (?, ?, ?)',
                [$request->nama_vendor, $request->badan_hukum, $request->status]
            );
            return back()->with('success', 'Vendor baru berhasil ditambahkan.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menambah vendor.'));
        }
    }

    public function vendorUpdate(Request $request, $id)
    {
        $request->validate([
            'nama_vendor' => 'required|string|max:100',
            'badan_hukum' => 'required|in:Y,N',
            'status'      => 'required|in:0,1',
        ]);

        try {
            DB::update(
                'UPDATE vendor SET nama_vendor = ?, badan_hukum = ?, status = ? WHERE idvendor = ?',
                [$request->nama_vendor, $request->badan_hukum, $request->status, $id]
            );
            return back()->with('success', 'Data vendor berhasil diperbarui.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal mengubah vendor.'));
        }
    }

    public function vendorDestroy($id)
    {
        try {
            DB::delete('DELETE FROM vendor WHERE idvendor = ?', [$id]);
            return back()->with('success', 'Vendor berhasil dihapus.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menghapus vendor.'));
        }
    }

    // =========================================================================
    // 4. MASTER MARGIN PENJUALAN (Memanggil Stored Procedure sp_set_margin_aktif)
    // =========================================================================
    public function marginIndex()
    {
        $margin = DB::select('SELECT * FROM v_margin_penjualan ORDER BY `ID Margin` DESC');
        return view('master.margin', compact('margin'));
    }

    public function marginStore(Request $request)
    {
        $request->validate([
            'persen' => 'required|numeric|min:0|max:500',
        ]);

        try {
            DB::statement('CALL sp_set_margin_aktif(?, ?)', [
                $request->persen,
                session('user.iduser'),
            ]);
            return back()->with('success', 'Margin baru berhasil ditambahkan dan diaktifkan.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menyimpan margin.'));
        }
    }

    public function marginAktifkan($id)
    {
        try {
            DB::statement('CALL sp_aktifkan_margin(?)', [$id]);
            return back()->with('success', 'Margin berhasil diaktifkan.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal mengaktifkan margin.'));
        }
    }

    public function marginDestroy($id)
    {
        try {
            DB::delete('DELETE FROM margin_penjualan WHERE idmargin_penjualan = ?', [$id]);
            return back()->with('success', 'Margin berhasil dihapus.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menghapus margin.'));
        }
    }

    // =========================================================================
    // 5. MASTER USER
    // =========================================================================
    public function userIndex()
    {
        $users = DB::select('SELECT * FROM v_user ORDER BY `ID Pengguna` ASC');
        $userRaw = collect(DB::select('SELECT iduser, idrole FROM `user`'))->keyBy('iduser');
        $roles = DB::select('SELECT idrole, nama_role FROM role ORDER BY idrole ASC');

        return view('master.user', compact('users', 'userRaw', 'roles'));
    }

    public function userStore(Request $request)
    {
        $request->validate([
            'username' => 'required|string|max:45',
            'password' => 'required|string|min:4',
            'idrole'   => 'required|integer',
        ]);

        try {
            DB::insert(
                'INSERT INTO `user` (username, `password`, idrole) VALUES (?, ?, ?)',
                [$request->username, Hash::make($request->password), $request->idrole]
            );
            return back()->with('success', 'Pengguna baru berhasil ditambahkan.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menambah pengguna.'));
        }
    }

    public function userUpdate(Request $request, $id)
    {
        $request->validate([
            'username' => 'required|string|max:45',
            'password' => 'nullable|string|min:4',
            'idrole'   => 'required|integer',
        ]);

        try {
            if ($request->filled('password')) {
                DB::update(
                    'UPDATE `user` SET username = ?, `password` = ?, idrole = ? WHERE iduser = ?',
                    [$request->username, Hash::make($request->password), $request->idrole, $id]
                );
            } else {
                DB::update(
                    'UPDATE `user` SET username = ?, idrole = ? WHERE iduser = ?',
                    [$request->username, $request->idrole, $id]
                );
            }
            return back()->with('success', 'Data pengguna berhasil diperbarui.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal mengubah pengguna.'));
        }
    }

    public function userDestroy($id)
    {
        if ((int) $id === (int) session('user.iduser')) {
            return back()->with('error', 'Tidak dapat menghapus akun yang sedang digunakan login.');
        }

        try {
            DB::delete('DELETE FROM `user` WHERE iduser = ?', [$id]);
            return back()->with('success', 'Pengguna berhasil dihapus.');
        } catch (QueryException $e) {
            return back()->with('error', $this->handleDbError($e, 'Gagal menghapus pengguna.'));
        }
    }
}
