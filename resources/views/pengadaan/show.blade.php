@extends('layouts.app')

@php
    $isAdmin = strtolower(trim(session('user.nama_role', ''))) === 'admin';
@endphp

@section('pretitle', $isAdmin ? 'Detail Purchase Order' : 'Rekapitulasi Pengadaan (Read-Only)')
@section('title', 'Pengadaan ' . $header->{'ID Pengadaan'})

@section('actions')
<a href="{{ route('pengadaan.index') }}" class="btn btn-outline-secondary">
    <i class="ti ti-arrow-left me-1"></i> Kembali
</a>
@endsection

@section('content')
<div class="row row-cards mb-3">
    <div class="col-md-8">
        <div class="card">
            <div class="card-body">
                <div class="row">
                    <div class="col-sm-6 mb-2">
                        <div class="text-secondary small">Vendor</div>
                        <div class="fw-bold fs-3">{{ $header->{'Nama Vendor'} }}</div>
                    </div>
                    <div class="col-sm-3 mb-2">
                        <div class="text-secondary small">Tanggal</div>
                        <div>{{ $header->Tanggal }}</div>
                    </div>
                    <div class="col-sm-3 mb-2">
                        <div class="text-secondary small">Status</div>
                        @php
                            $badge = match($header->Status) {
                                'Selesai' => 'bg-success-lt',
                                'Batal'   => 'bg-danger-lt',
                                default   => 'bg-warning-lt',
                            };
                        @endphp
                        <span class="badge {{ $badge }}">{{ $header->Status }}</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-md-4">
        <div class="card bg-primary-lt">
            <div class="card-body">
                <div class="d-flex justify-content-between">
                    <span>Subtotal:</span>
                    <strong>Rp{{ number_format($header->Subtotal, 0, ',', '.') }}</strong>
                </div>
                <div class="d-flex justify-content-between">
                    <span>PPN (11%):</span>
                    <strong>Rp{{ number_format($header->PPN, 0, ',', '.') }}</strong>
                </div>
                <hr class="my-2">
                <div class="d-flex justify-content-between fs-3">
                    <span>Total:</span>
                    <strong class="text-primary">Rp{{ number_format($header->Total, 0, ',', '.') }}</strong>
                </div>
            </div>
        </div>
    </div>
</div>

@if($isAdmin && $header->Status === 'Proses' && !$sudahAdaPenerimaan)
<div class="card mb-3">
    <div class="card-header">
        <h3 class="card-title">Tambah Item Barang ke Pengadaan</h3>
    </div>
    <div class="card-body">
        <form action="{{ route('pengadaan.item.store', $header->{'ID Pengadaan'}) }}" method="POST" class="row g-3">
            @csrf
            <div class="col-md-5">
                <label class="form-label">Barang</label>
                <select name="idbarang" id="selectBarangPO" class="form-select" required onchange="isiHargaPokok()">
                    <option value="" data-harga="0">-- Pilih Barang --</option>
                    @foreach($barangAktif as $b)
                        <option value="{{ $b->{'ID Barang'} }}" data-harga="{{ $b->{'Harga Pokok'} }}">
                            {{ $b->{'Nama Barang'} }} ({{ $b->{'Satuan Barang'} }})
                        </option>
                    @endforeach
                </select>
            </div>
            <div class="col-md-3">
                <label class="form-label">Harga Beli Satuan (Rp)</label>
                <input type="number" name="harga_satuan" id="inputHargaPO" min="1" class="form-control" required>
            </div>
            <div class="col-md-2">
                <label class="form-label">Jumlah</label>
                <input type="number" name="jumlah" min="1" value="1" class="form-control" required>
            </div>
            <div class="col-md-2 d-flex align-items-end">
                <button type="submit" class="btn btn-primary w-100"><i class="ti ti-plus me-1"></i> Tambah</button>
            </div>
        </form>
    </div>
</div>
@endif

<div class="card mb-3">
    <div class="card-header">
        <h3 class="card-title">Rincian Item Pengadaan</h3>
    </div>
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nama Barang</th>
                    <th>Satuan</th>
                    <th class="text-end">Harga Satuan</th>
                    <th class="text-center">Kuantitas</th>
                    <th class="text-end">Subtotal</th>
                    @if($isAdmin && $header->Status === 'Proses' && !$sudahAdaPenerimaan)
                    <th class="text-end">Aksi</th>
                    @endif
                </tr>
            </thead>
            <tbody>
                @if(count($details) > 0)
                    @foreach($details as $d)
                    <tr>
                        <td class="text-secondary">{{ $d->{'ID Detail Pengadaan'} }}</td>
                        <td class="fw-medium">{{ $d->{'Nama Barang'} }}</td>
                        <td>{{ $d->{'Satuan Barang'} }}</td>
                        <td class="text-end">Rp{{ number_format($d->{'Harga Satuan'}, 0, ',', '.') }}</td>
                        <td class="text-center">{{ $d->Kuantitas }}</td>
                        <td class="text-end fw-bold">Rp{{ number_format($d->Subtotal, 0, ',', '.') }}</td>
                        @if($isAdmin && $header->Status === 'Proses' && !$sudahAdaPenerimaan)
                        <td class="text-end">
                            <form action="{{ route('pengadaan.item.destroy', $d->{'ID Detail Pengadaan'}) }}" method="POST" onsubmit="return confirm('Hapus item ini?')">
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
                        <td colspan="{{ ($isAdmin && $header->Status === 'Proses' && !$sudahAdaPenerimaan) ? 7 : 6 }}" class="text-center text-secondary">
                            Belum ada item barang pada pengadaan ini.
                        </td>
                    </tr>
                @endif
            </tbody>
        </table>
    </div>
</div>

@if(!empty($sisaItems))
<div class="card">
    <div class="card-header">
        <h3 class="card-title">Status Penerimaan Barang (dari View <code>v_sisa_pengadaan</code>)</h3>
    </div>
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>Nama Barang</th>
                    <th class="text-center">Dipesan</th>
                    <th class="text-center">Sudah Diterima</th>
                    <th class="text-center">Sisa Belum Diterima</th>
                </tr>
            </thead>
            <tbody>
                @foreach($sisaItems as $s)
                <tr>
                    <td class="fw-medium">{{ $s->{'Nama Barang'} }}</td>
                    <td class="text-center">{{ $s->{'Jumlah Dipesan'} }}</td>
                    <td class="text-center text-success">{{ $s->{'Jumlah Diterima'} }}</td>
                    <td class="text-center fw-bold {{ $s->Sisa > 0 ? 'text-warning' : 'text-success' }}">{{ $s->Sisa }}</td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>
</div>
@endif

<script>
function isiHargaPokok() {
    const sel = document.getElementById('selectBarangPO');
    if (!sel) return;
    const harga = sel.options[sel.selectedIndex].getAttribute('data-harga');
    document.getElementById('inputHargaPO').value = harga || '';
}
</script>
@endsection
