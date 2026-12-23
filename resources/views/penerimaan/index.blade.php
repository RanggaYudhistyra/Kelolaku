@extends('layouts.app')

@section('pretitle', 'Transaksi Gudang')
@section('title', 'Penerimaan Barang dari Vendor')

@section('actions')
<button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalBuatPenerimaan">
    <i class="ti ti-plus me-1"></i> Terima Barang Baru
</button>
@endsection

@section('content')
<div class="card">
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID Penerimaan</th>
                    <th>Tanggal</th>
                    <th>Ref. Pengadaan</th>
                    <th>Vendor</th>
                    <th>Petugas</th>
                    <th>Status</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($penerimaan as $pn)
                @php
                    $id = $pn->{'ID Penerimaan'};
                    $badge = match($pn->Status) {
                        'Selesai' => 'bg-success-lt',
                        'Batal'   => 'bg-danger-lt',
                        default   => 'bg-warning-lt',
                    };
                @endphp
                <tr>
                    <td class="fw-bold">{{ $id }}</td>
                    <td>{{ $pn->Tanggal }}</td>
                    <td><a href="{{ route('pengadaan.show', $pn->{'ID Pengadaan'}) }}">PO{{ $pn->{'ID Pengadaan'} }}</a></td>
                    <td>{{ $pn->{'Nama Vendor'} }}</td>
                    <td>{{ $pn->{'Dibuat oleh'} }}</td>
                    <td><span class="badge {{ $badge }}">{{ $pn->Status }}</span></td>
                    <td class="text-end">
                        <a href="{{ route('penerimaan.show', $id) }}" class="btn btn-sm btn-outline-primary">Detail / Input Item</a>
                    </td>
                </tr>
                @empty
                <tr><td colspan="7" class="text-center text-secondary">Belum ada data penerimaan barang.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

<!-- Modal Buat Penerimaan -->
<div class="modal modal-blur fade" id="modalBuatPenerimaan" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ route('penerimaan.store') }}" method="POST" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title">Buat Penerimaan Barang</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Pilih Nomor Pengadaan (PO Berstatus Proses)</label>
                    <select name="idpengadaan" class="form-select" required>
                        @forelse($pengadaanProses as $po)
                            <option value="{{ $po->{'ID Pengadaan'} }}">
                                PO{{ $po->{'ID Pengadaan'} }}: {{ $po->{'Nama Vendor'} }} (Total: Rp{{ number_format($po->Total, 0, ',', '.') }})
                            </option>
                        @empty
                            <option value="" disabled>Tidak ada PO berstatus Proses</option>
                        @endforelse
                    </select>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-link link-secondary" data-bs-dismiss="modal">Batal</button>
                <button type="submit" class="btn btn-primary" {{ empty($pengadaanProses) ? 'disabled' : '' }}>Buat Penerimaan</button>
            </div>
        </form>
    </div>
</div>
@endsection
