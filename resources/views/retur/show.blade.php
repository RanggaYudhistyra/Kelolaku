@extends('layouts.app')

@php $role = strtolower(trim(session('user.nama_role', ''))); @endphp

@section('pretitle', 'Detail Pengajuan Retur')
@section('title', 'Retur Barang ' . $header->{'ID Retur'})

@section('actions')
<div class="d-flex gap-2">
    @if($role === 'admin' && $header->kode_status === 'A')
        @if(count($details) > 0)
        <form action="{{ route('approval.retur.setujui', $header->{'ID Retur'}) }}" method="POST" onsubmit="return confirm('Setujui dan eksekusi Retur {{ $header->{'ID Retur'} }}? Stok barang akan langsung dipotong di Kartu Stok.')">
            @csrf
            <button type="submit" class="btn btn-success">
                <i class="ti ti-check me-1"></i> Setujui & Eksekusi Retur
            </button>
        </form>
        @endif
        <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#modalTolakReturShow">
            <i class="ti ti-x me-1"></i> Tolak
        </button>
    @endif
    <a href="{{ route('retur.index') }}" class="btn btn-outline-secondary">
        <i class="ti ti-arrow-left me-1"></i> Kembali
    </a>
</div>
@endsection

@section('content')
<div class="card mb-3">
    <div class="card-body">
        <div class="row">
            <div class="col-md-2">
                <div class="text-secondary small">Ref. Penerimaan</div>
                <div class="fw-bold"><a href="{{ route('penerimaan.show', $header->{'ID Penerimaan'}) }}">Penerimaan {{ $header->{'ID Penerimaan'} }}</a></div>
            </div>
            <div class="col-md-3">
                <div class="text-secondary small">Vendor</div>
                <div class="fw-bold">{{ $header->{'Nama Vendor'} }}</div>
            </div>
            <div class="col-md-3">
                <div class="text-secondary small">Tanggal Pengajuan</div>
                <div>{{ $header->Tanggal }}</div>
            </div>
            <div class="col-md-2">
                <div class="text-secondary small">Diajukan Oleh</div>
                <div>{{ $header->{'Diajukan oleh'} }}</div>
            </div>
            <div class="col-md-2">
                <div class="text-secondary small">Status</div>
                @php
                    $badge = match($header->kode_status) {
                        'S'     => 'bg-success-lt',
                        'T'     => 'bg-danger-lt',
                        default => 'bg-warning-lt',
                    };
                @endphp
                <span class="badge {{ $badge }}">{{ $header->Status }}</span>
            </div>
        </div>
    </div>
</div>

@if($header->kode_status === 'A')
    <div class="alert alert-warning mb-3">
        Pengajuan ini berstatus <strong>Diajukan</strong>. Stok barang <strong>belum dipotong</strong> sampai Admin menyetujui dan mengeksekusi retur.
    </div>
@elseif($header->kode_status === 'S')
    <div class="alert alert-success mb-3">
        Disetujui & dieksekusi oleh <strong>{{ $header->{'Diproses oleh'} ?? '-' }}</strong> ({{ $header->{'Waktu Proses'} ?? '-' }}). Stok barang telah dikurangi di Kartu Stok.
    </div>
@else
    <div class="alert alert-danger mb-3">
        Ditolak oleh <strong>{{ $header->{'Diproses oleh'} ?? '-' }}</strong> ({{ $header->{'Waktu Proses'} ?? '-' }}). Stok tidak berubah dan kuota retur barang telah dikembalikan.
        @if(!empty($header->{'Catatan Admin'}))
            <div class="mt-1"><strong>Catatan Admin:</strong> {{ $header->{'Catatan Admin'} }}</div>
        @endif
    </div>
@endif

@if($header->kode_status === 'A' && !empty($itemBisaRetur))
<div class="card mb-3">
    <div class="card-header">
        <h3 class="card-title">Input Item Barang yang Diajukan Retur</h3>
    </div>
    <div class="card-body">
        <form action="{{ route('retur.item.store', $header->{'ID Retur'}) }}" method="POST" class="row g-3">
            @csrf
            <div class="col-md-4">
                <label class="form-label">Barang dari Penerimaan {{ $header->{'ID Penerimaan'} }}</label>
                <select name="iddetail_penerimaan" id="selectBarangRetur" class="form-select" required onchange="setMaxRetur()">
                    <option value="" data-max="1">-- Pilih Barang --</option>
                    @foreach($itemBisaRetur as $item)
                        <option value="{{ $item->iddetail_penerimaan }}" data-max="{{ min($item->sisa_retur, $item->stok_saat_ini) }}">
                            {{ $item->nama_barang }} (Kuota: {{ $item->sisa_retur }} | Stok: {{ $item->stok_saat_ini }})
                        </option>
                    @endforeach
                </select>
            </div>
            <div class="col-md-2">
                <label class="form-label">Jumlah Retur</label>
                <input type="number" name="jumlah" id="inputJumlahRetur" min="1" value="1" class="form-control" required>
            </div>
            <div class="col-md-4">
                <label class="form-label">Alasan Pengembalian</label>
                <input type="text" name="alasan" class="form-control" placeholder="Misal: Kemasan rusak / kedaluwarsa" required>
            </div>
            <div class="col-md-2 d-flex align-items-end">
                <button type="submit" class="btn btn-warning w-100"><i class="ti ti-plus me-1"></i> Tambah</button>
            </div>
        </form>
    </div>
</div>
@endif

<div class="card">
    <div class="card-header">
        <h3 class="card-title">Rincian Barang Retur</h3>
    </div>
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>Nama Barang</th>
                    <th class="text-center">Kuantitas Diretur</th>
                    <th>Alasan</th>
                </tr>
            </thead>
            <tbody>
                @if(count($details) > 0)
                    @foreach($details as $d)
                    <tr>
                        <td class="fw-medium">{{ $d->{'Nama Barang'} }}</td>
                        <td class="text-center text-danger fw-bold">{{ $d->Kuantitas }}</td>
                        <td>{{ $d->Alasan }}</td>
                    </tr>
                    @endforeach
                @else
                    <tr><td colspan="3" class="text-center text-secondary">Belum ada item barang pada pengajuan retur ini.</td></tr>
                @endif
            </tbody>
        </table>
    </div>
</div>

@if($role === 'admin' && $header->kode_status === 'A')
<div class="modal fade" id="modalTolakReturShow" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('approval.retur.tolak', $header->{'ID Retur'}) }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Tolak Pengajuan Retur {{ $header->{'ID Retur'} }}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <label class="form-label">Alasan Penolakan</label>
                    <input type="text" name="catatan_admin" class="form-control" placeholder="Misal: Kondisi barang masih layak jual">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-link link-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-danger">Tolak Pengajuan</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endif

<script>
function setMaxRetur() {
    const sel = document.getElementById('selectBarangRetur');
    if (!sel) return;
    const max = sel.options[sel.selectedIndex].getAttribute('data-max');
    if (max) {
        document.getElementById('inputJumlahRetur').max = max;
    }
}
</script>
@endsection
