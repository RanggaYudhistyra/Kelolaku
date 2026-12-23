# Kelolaku: Sistem Manajemen Toko

Proyek Praktikum Pemrograman Basis Data berupa sistem informasi inventaris dan kasir berbasis web untuk mengelola data master, pengadaan barang, penerimaan barang, penjualan, retur, serta persetujuan transaksi.

**Penyusun:** Faldian Adiwirangga Yudhistyra  
**NIM:** 434251058

## Teknologi

- **Framework:** Laravel 13 (PHP >= 8.3)
- **Database:** MariaDB / MySQL (`db_toko`)
- **Tampilan:** Blade + Tabler UI (via CDN)
- **Logika database:** View, Trigger, Stored Procedure, dan Function
- **Tools pengembangan:** Composer, Git

## Fitur Utama

### Autentikasi dan Hak Akses
- Login multi-role: **Admin**, **Kasir**, dan **Gudang**
- Pembatasan akses fitur berdasarkan role menggunakan middleware

### Operasional Toko
- **Dashboard dan Kartu Stok:** ringkasan data toko dan riwayat stok barang
- **Pengadaan Barang:** membuat, menambah/menghapus detail, dan membatalkan pengadaan; gudang dapat melihat rekap pengadaan secara read-only
- **Penerimaan Barang:** membuat penerimaan dan menambah detail barang yang diterima
- **Penjualan:** membuat transaksi penjualan, menambah/menghapus item, menyelesaikan transaksi, dan void penjualan (khusus admin)
- **Retur Barang:** mengajukan retur beserta detail barang; persetujuan atau penolakan retur dilakukan oleh admin
- **Pusat Persetujuan (Admin):** menyetujui/menolak pengajuan harga dan retur
- **Data Master (Admin):** mengelola barang, satuan, vendor, margin penjualan, dan user

### Hak Akses per Modul

| Modul | Admin | Kasir | Gudang |
| --- | :---: | :---: | :---: |
| Dashboard & Kartu Stok | ✅ | ✅ | ✅ |
| Penjualan | ✅ | ✅ | - |
| Pengadaan (rekap) | ✅ | - | ✅ (read-only) |
| Penerimaan Barang | ✅ | - | ✅ |
| Retur Barang | ✅ | - | ✅ |
| Void Penjualan, Pusat Persetujuan, Data Master | ✅ | - | - |

## Struktur Proyek

```text
Kelolaku/
├── app/Http/Controllers/        # Controller utama aplikasi
├── database/sql/
│   └── db_toko_dump.sql         # Dump database db_toko
├── resources/views/             # Tampilan Blade per modul
├── routes/web.php               # Definisi route dan middleware role
├── .env.example                 # Contoh konfigurasi environment
├── composer.json
└── ...
```

## Instalasi

### Prasyarat

- PHP >= 8.3 beserta extension yang dibutuhkan Laravel
- [Composer](https://getcomposer.org/)
- MySQL/MariaDB (misalnya dari XAMPP atau Laragon)
- Git

> Aplikasi ini tidak membutuhkan build Node.js untuk tampilannya karena aset UI menggunakan Tabler dari CDN.

### Langkah Menjalankan

1. **Clone repository**

   ```bash
   git clone https://github.com/RanggaYudhistyra/Kelolaku.git
   cd Kelolaku
   ```

2. **Install dependency PHP**

   ```bash
   composer install
   ```

3. **Salin file environment dan generate application key**

   ```bash
   copy .env.example .env
   php artisan key:generate
   ```

   Di Linux/macOS gunakan `cp .env.example .env`.

4. **Import database**

   Jalankan MySQL/MariaDB, lalu import file `database/sql/db_toko_dump.sql` melalui phpMyAdmin atau terminal:

   ```bash
   mysql -u root < database/sql/db_toko_dump.sql
   ```

5. **Sesuaikan konfigurasi `.env`**

   ```env
   APP_NAME=Kelolaku
   APP_URL=http://127.0.0.1:8000

   DB_CONNECTION=mysql
   DB_HOST=127.0.0.1
   DB_PORT=3306
   DB_DATABASE=db_toko
   DB_USERNAME=root
   DB_PASSWORD=

   SESSION_DRIVER=file
   CACHE_STORE=file
   QUEUE_CONNECTION=sync
   ```

   Sesuaikan `DB_USERNAME` dan `DB_PASSWORD` jika konfigurasi MySQL kamu berbeda.

6. **Jalankan aplikasi**

   ```bash
   php artisan serve
   ```

   Buka `http://127.0.0.1:8000` lalu login melalui halaman `/login`.

   Alternatif jika dijalankan lewat XAMPP: buka `http://localhost/Kelolaku/public`.

> **Catatan:** Tidak perlu menjalankan `php artisan migrate` karena file dump sudah berisi struktur tabel, view, trigger, stored procedure, function, dan data contoh database `db_toko`.

## Basis Data

- **Nama database:** `db_toko`
- **File dump:** `database/sql/db_toko_dump.sql`
- Dump database sudah mencakup tabel-tabel utama seperti `role`, `user`, `satuan`, `vendor`, `barang`, `margin_penjualan`, `pengadaan`, `detail_pengadaan`, `penerimaan`, `detail_penerimaan`, `penjualan`, `detail_penjualan`, `retur`, `detail_retur`, dan `kartu_stok`, serta objek SQL pendukung (view, trigger, stored procedure, dan function).

---

Dibuat untuk keperluan Praktikum Pemrograman Basis Data.
