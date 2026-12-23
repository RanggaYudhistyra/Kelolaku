@extends('layouts.app')

@section('pretitle', 'Point of Sale (Kasir)')
@section('title', 'Nota Penjualan ' . $header->{'ID Penjualan'})

@section('actions')
<div class="d-flex gap-2">
    @if($header->Status === 'Proses')
        @if(count($details) > 0)
            <form action="{{ route('penjualan.selesai', $header->{'ID Penjualan'}) }}" method="POST" onsubmit="return confirm('Konfirmasi pembayaran dan kunci nota ini? Setelah dikunci, item tidak dapat ditambah atau dihapus.')">
                @csrf
                <button type="submit" class="btn btn-success">
                    <i class="ti ti-lock-check me-1"></i> Konfirmasi Pembayaran
                </button>
            </form>
        @endif
        <form action="{{ route('penjualan.destroy', $header->{'ID Penjualan'}) }}" method="POST" onsubmit="return confirm('Hapus draft nota {{ $header->{'ID Penjualan'} }}? (Hanya berhasil jika keranjang kosong)')">
            @csrf
            @method('DELETE')
            <button type="submit" class="btn btn-outline-danger">
                <i class="ti ti-trash me-1"></i> Hapus Draft
            </button>
        </form>
    @elseif($header->Status === 'Selesai' && strtolower(session('user.nama_role')) === 'admin')
        <form action="{{ route('penjualan.void', $header->{'ID Penjualan'}) }}" method="POST" onsubmit="return confirm('Void nota {{ $header->{'ID Penjualan'} }}? Nomor nota tetap tersimpan sebagai Batal dan stok dikembalikan otomatis.')">
            @csrf
            <button type="submit" class="btn btn-danger">
                <i class="ti ti-ban me-1"></i> Void Nota
            </button>
        </form>
    @endif
    <a href="{{ route('penjualan.index') }}" class="btn btn-outline-secondary">
        <i class="ti ti-arrow-left me-1"></i> Daftar Penjualan
    </a>
</div>
@endsection

@section('content')
<div class="row row-cards">
    <!-- Kolom Kiri: Form Kasir / Info Status + Ringkasan -->
    <div class="col-lg-5">
        @if($header->Status === 'Proses')
            <div class="card mb-3">
                <div class="card-header">
                    <h3 class="card-title">Pilih Barang (Dari View <code>v_barang_kasir</code>)</h3>
                </div>
                <div class="card-body">
                    <form action="{{ route('penjualan.item.store', $header->{'ID Penjualan'}) }}" method="POST">
                        @csrf
                        <div class="mb-3">
                            <label class="form-label">Barang</label>
                            <select name="idbarang" id="selectBarangKasir" class="form-select" required onchange="infoBarangKasir()">
                                <option value="" data-harga="0" data-stok="0">-- Pilih Produk --</option>
                                @foreach($katalogKasir as $item)
                                    <option value="{{ $item->{'ID Barang'} }}"
                                            data-harga="{{ $item->{'Harga Jual'} }}"
                                            data-stok="{{ $item->{'Stok Tersedia'} }}"
                                            {{ $item->{'Stok Tersedia'} <= 0 ? 'disabled' : '' }}>
                                        {{ $item->{'Nama Barang'} }} — Rp{{ number_format($item->{'Harga Jual'}, 0, ',', '.') }} (Stok: {{ $item->{'Stok Tersedia'} }})
                                    </option>
                                @endforeach
                            </select>
                        </div>
                        <div class="row mb-3">
                            <div class="col-6">
                                <label class="form-label">Harga Jual Otomatis</label>
                                <input type="text" id="previewHargaJual" class="form-control bg-light" value="Rp0" readonly>
                            </div>
                            <div class="col-6">
                                <label class="form-label">Stok Tersedia</label>
                                <input type="text" id="previewStokKasir" class="form-control bg-light" value="0" readonly>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Jumlah Beli</label>
                            <input type="number" name="jumlah" id="inputJumlahJual" min="1" value="1" class="form-control" required>
                        </div>
                        <button type="submit" class="btn btn-primary w-100">
                            <i class="ti ti-plus me-1"></i> Tambah ke Keranjang
                        </button>
                    </form>
                </div>
            </div>
        @elseif($header->Status === 'Selesai')
            <div class="alert alert-success mb-3">
                <div class="d-flex">
                    <div><i class="ti ti-lock me-2"></i></div>
                    <div>
                        <h4 class="alert-title">Nota Terkunci (Read-Only)</h4>
                        <div class="text-secondary">Pembayaran telah dikonfirmasi pada {{ $header->Tanggal }}. Isi nota tidak dapat diubah atau dihapus.</div>
                    </div>
                </div>
            </div>
        @else
            <div class="alert alert-danger mb-3">
                <div class="d-flex">
                    <div><i class="ti ti-ban me-2"></i></div>
                    <div>
                        <h4 class="alert-title">Nota Dibatalkan (Void)</h4>
                        <div class="text-secondary">Baris nota tetap disimpan untuk jejak audit agar nomor urut tidak bolong. Stok barang telah dipulihkan otomatis dan transaksi tidak dihitung ke omzet.</div>
                    </div>
                </div>
            </div>
        @endif

        <!-- Ringkasan Pembayaran -->
        <div class="card {{ $header->Status === 'Batal (Void)' ? 'bg-danger-lt' : 'bg-azure-lt' }}">
            <div class="card-body">
                @php
                    $statusBadge = match($header->Status) {
                        'Selesai'      => 'bg-success',
                        'Batal (Void)' => 'bg-danger',
                        default        => 'bg-warning',
                    };
                @endphp
                <div class="d-flex justify-content-between mb-1">
                    <span>Status Nota:</span>
                    <span class="badge {{ $statusBadge }}">{{ $header->Status }}</span>
                </div>
                <div class="d-flex justify-content-between mb-1">
                    <span>Kasir / Margin Aktif:</span>
                    <strong>{{ $header->Kasir }} ({{ $header->{'Persentase Margin'} }}%)</strong>
                </div>
                <div class="d-flex justify-content-between mb-1">
                    <span>Subtotal:</span>
                    <strong>Rp{{ number_format($header->Subtotal, 0, ',', '.') }}</strong>
                </div>
                <div class="d-flex justify-content-between mb-2">
                    <span>PPN (11%):</span>
                    <strong>Rp{{ number_format($header->PPN, 0, ',', '.') }}</strong>
                </div>
                <hr class="my-2">
                <div class="d-flex justify-content-between align-items-center">
                    <span class="fs-3 fw-bold">TOTAL BAYAR</span>
                    <span class="h1 mb-0 {{ $header->Status === 'Batal (Void)' ? 'text-decoration-line-through text-danger' : 'text-primary' }}">
                        Rp{{ number_format($header->Total, 0, ',', '.') }}
                    </span>
                </div>
            </div>
        </div>
    </div>

    <!-- Kolom Kanan: Keranjang Belanja -->
    <div class="col-lg-7">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Daftar Item Belanja</h3>
            </div>
            <div class="table-responsive">
                <table class="table table-vcenter card-table">
                    <thead>
                        <tr>
                            <th>Nama Barang</th>
                            <th class="text-end">Harga Satuan</th>
                            <th class="text-center">Qty</th>
                            <th class="text-end">Subtotal</th>
                            @if($header->Status === 'Proses')
                                <th class="text-end">Aksi</th>
                            @endif
                        </tr>
                    </thead>
                    <tbody>
                        @if(count($details) > 0)
                            @foreach($details as $d)
                            <tr>
                                <td class="fw-medium">{{ $d->{'Nama Barang'} }}</td>
                                <td class="text-end">Rp{{ number_format($d->{'Harga Satuan'}, 0, ',', '.') }}</td>
                                <td class="text-center">{{ $d->Kuantitas }}</td>
                                <td class="text-end fw-bold">Rp{{ number_format($d->Subtotal, 0, ',', '.') }}</td>
                                @if($header->Status === 'Proses')
                                    <td class="text-end">
                                        <form action="{{ route('penjualan.item.destroy', $d->{'ID Detail Penjualan'}) }}" method="POST" onsubmit="return confirm('Hapus {{ $d->{'Nama Barang'} }} dari keranjang? Stok akan dikembalikan otomatis.')">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" class="btn btn-sm btn-outline-danger">Hapus</button>
                                        </form>
                                    </td>
                                @endif
                            </tr>
                            @endforeach
                        @else
                            <tr>
                                <td colspan="{{ $header->Status === 'Proses' ? 5 : 4 }}" class="text-center text-secondary py-4">
                                    Keranjang masih kosong.
                                </td>
                            </tr>
                        @endif
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<script>
function infoBarangKasir() {
    const sel = document.getElementById('selectBarangKasir');
    if (!sel) return;
    const opt = sel.options[sel.selectedIndex];
    const harga = parseInt(opt.getAttribute('data-harga') || 0);
    const stok = parseInt(opt.getAttribute('data-stok') || 0);
    document.getElementById('previewHargaJual').value = 'Rp' + harga.toLocaleString('id-ID');
    document.getElementById('previewStokKasir').value = stok;
    if (stok > 0) {
        document.getElementById('inputJumlahJual').max = stok;
    }
}
</script>
@endsection
