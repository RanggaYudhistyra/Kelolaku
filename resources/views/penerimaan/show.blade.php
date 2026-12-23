@extends('layouts.app')

@section('pretitle', 'Detail Penerimaan')
@section('title', 'Penerimaan ' . $header->{'ID Penerimaan'})

@section('actions')
<a href="{{ route('penerimaan.index') }}" class="btn btn-outline-secondary">
    <i class="ti ti-arrow-left me-1"></i> Kembali
</a>
@endsection

@section('content')
<div class="card mb-3">
    <div class="card-body">
        <div class="row">
            <div class="col-md-3">
                <div class="text-secondary small">Ref. Pengadaan</div>
                <div class="fw-bold"><a href="{{ route('pengadaan.show', $header->{'ID Pengadaan'}) }}">PO {{ $header->{'ID Pengadaan'} }}</a></div>
            </div>
            <div class="col-md-4">
                <div class="text-secondary small">Vendor</div>
                <div class="fw-bold">{{ $header->{'Nama Vendor'} }}</div>
            </div>
            <div class="col-md-3">
                <div class="text-secondary small">Tanggal</div>
                <div>{{ $header->Tanggal }}</div>
            </div>
            <div class="col-md-2">
                <div class="text-secondary small">Status</div>
                <span class="badge {{ $header->Status === 'Selesai' ? 'bg-success-lt' : 'bg-warning-lt' }}">{{ $header->Status }}</span>
            </div>
        </div>
    </div>
</div>

@if(!empty($sisaPO))
<div class="card mb-3">
    <div class="card-header">
        <h3 class="card-title">Input Barang Diterima (Sisa Pesanan PO {{ $header->{'ID Pengadaan'} }})</h3>
    </div>
    <div class="card-body">
        <form action="{{ route('penerimaan.item.store', $header->{'ID Penerimaan'}) }}" method="POST" class="row g-3">
            @csrf
            <div class="col-md-5">
                <label class="form-label">Barang (Sisa Belum Diterima)</label>
                <select name="barang_idbarang" id="selectBarangTerima" class="form-select" required onchange="isiDetailTerima()">
                    <option value="" data-sisa="" data-harga="" data-pokok="0">-- Pilih Barang --</option>
                    @foreach($sisaPO as $item)
                        <option value="{{ $item->{'ID Barang'} }}"
                                data-sisa="{{ $item->Sisa }}"
                                data-harga="{{ $item->harga_po }}"
                                data-pokok="{{ $item->harga_pokok }}">
                            {{ $item->{'Nama Barang'} }} (Sisa: {{ $item->Sisa }} | HPP: Rp{{ number_format($item->harga_pokok, 0, ',', '.') }})
                        </option>
                    @endforeach
                </select>
            </div>
            <div class="col-md-2">
                <label class="form-label">Jumlah Terima</label>
                <input type="number" name="jumlah_terima" id="inputJumlahTerima" min="1" class="form-control" required>
            </div>
            <div class="col-md-3">
                <label class="form-label">Harga Satuan Terima (Rp)</label>
                <input type="number" name="harga_satuan_terima" id="inputHargaTerima" min="1" class="form-control" required oninput="cekBedaHarga()">
            </div>
            <div class="col-md-2 d-flex align-items-end">
                <button type="submit" class="btn btn-success w-100"><i class="ti ti-check me-1"></i> Terima</button>
            </div>

            <div class="col-12 d-none" id="boxCatatanHarga">
                <div class="alert alert-warning mb-2 py-2">
                    Harga terima berbeda dari harga pokok master (<strong id="textHargaPokokLama">Rp0</strong>).
                    Stok tetap langsung masuk, dan pengajuan perubahan harga akan dikirim ke <strong>Admin</strong> untuk disetujui.
                </div>
                <label class="form-label">Catatan / Alasan Perubahan Harga (dikirim ke Admin)</label>
                <input type="text" name="catatan_harga" class="form-control" placeholder="Misal: Kenaikan harga supplier terbaru / diskon promo satu kali kirim">
            </div>
        </form>
    </div>
</div>
@else
<div class="alert alert-success">
    <i class="ti ti-circle-check me-2"></i> Seluruh item pada Pengadaan {{ $header->{'ID Pengadaan'} }} telah lunas diterima. Status PO otomatis menjadi <strong>Selesai</strong>.
</div>
@endif

<div class="card">
    <div class="card-header">
        <h3 class="card-title">Daftar Barang Diterima pada Dokumen Ini</h3>
    </div>
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID Detail</th>
                    <th>Nama Barang</th>
                    <th class="text-center">Kuantitas Diterima</th>
                    <th class="text-end">Harga Satuan Terima</th>
                    <th class="text-end">Subtotal</th>
                    <th>Status Harga Master</th>
                </tr>
            </thead>
            <tbody>
                @if(count($details) > 0)
                    @foreach($details as $d)
                    @php
                        $badgeHarga = match($d->kode_status_harga ?? 'N') {
                            'P'     => 'bg-warning-lt',
                            'S'     => 'bg-success-lt',
                            'T'     => 'bg-danger-lt',
                            default => 'bg-secondary-lt',
                        };
                    @endphp
                    <tr>
                        <td class="text-secondary">{{ $d->{'ID Detail Penerimaan'} }}</td>
                        <td class="fw-medium">{{ $d->{'Nama Barang'} }}</td>
                        <td class="text-center text-success fw-bold">+{{ $d->{'Kuantitas Diterima'} }}</td>
                        <td class="text-end">Rp{{ number_format($d->{'Harga Satuan'}, 0, ',', '.') }}</td>
                        <td class="text-end fw-bold">Rp{{ number_format($d->Subtotal, 0, ',', '.') }}</td>
                        <td>
                            <span class="badge {{ $badgeHarga }}">{{ $d->{'Status Harga'} }}</span>
                            @if(($d->kode_status_harga ?? 'N') !== 'N' && $d->{'Harga Pokok Lama'})
                                <div class="text-secondary small">
                                    Lama: Rp{{ number_format($d->{'Harga Pokok Lama'}, 0, ',', '.') }}
                                </div>
                            @endif
                            @if(!empty($d->{'Catatan Admin'}))
                                <div class="text-danger small">Admin: {{ $d->{'Catatan Admin'} }}</div>
                            @endif
                        </td>
                    </tr>
                    @endforeach
                @else
                    <tr><td colspan="6" class="text-center text-secondary">Belum ada barang yang diinput pada penerimaan ini.</td></tr>
                @endif
            </tbody>
        </table>
    </div>
</div>

<script>
let hargaPokokAktif = 0;

function isiDetailTerima() {
    const sel = document.getElementById('selectBarangTerima');
    if (!sel) return;
    const opt = sel.options[sel.selectedIndex];
    const sisa = opt.getAttribute('data-sisa');
    const harga = opt.getAttribute('data-harga');
    hargaPokokAktif = parseInt(opt.getAttribute('data-pokok') || 0);

    const inputJml = document.getElementById('inputJumlahTerima');
    inputJml.value = sisa || '';
    // if (sisa) inputJml.max = sisa;
    document.getElementById('inputHargaTerima').value = harga || '';
    cekBedaHarga();
}

function cekBedaHarga() {
    const inputHarga = document.getElementById('inputHargaTerima');
    const boxCatatan = document.getElementById('boxCatatanHarga');
    const infoPokok = document.getElementById('textHargaPokokLama');
    if (!inputHarga || !boxCatatan) return;

    const val = parseInt(inputHarga.value || 0);
    if (hargaPokokAktif > 0 && val > 0 && val !== hargaPokokAktif) {
        infoPokok.textContent = 'Rp' + hargaPokokAktif.toLocaleString('id-ID');
        boxCatatan.classList.remove('d-none');
    } else {
        boxCatatan.classList.add('d-none');
    }
}
</script>
@endsection
