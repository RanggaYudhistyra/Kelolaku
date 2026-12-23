@extends('layouts.app')

@php $role = strtolower(trim(session('user.nama_role', ''))); @endphp

@section('pretitle', 'Transaksi Pengembalian')
@section('title', $role === 'gudang' ? 'Pengajuan Retur ke Admin' : 'Daftar Retur Barang ke Vendor')

@section('actions')
<button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalBuatRetur">
    <i class="ti ti-plus me-1"></i> Ajukan Retur Baru
</button>
@endsection

@section('content')
<div class="card">
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID Retur</th>
                    <th>Tanggal</th>
                    <th>Ref. Penerimaan</th>
                    <th>Vendor</th>
                    <th class="text-center">Item / Unit</th>
                    <th>Diajukan Oleh</th>
                    <th>Status</th>
                    <th>Diproses Oleh</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @if(count($daftarRetur) > 0)
                    @foreach($daftarRetur as $rt)
                    @php
                        $id = $rt->{'ID Retur'};
                        $badge = match($rt->kode_status) {
                            'S'     => 'bg-success-lt',
                            'T'     => 'bg-danger-lt',
                            default => 'bg-warning-lt',
                        };
                    @endphp
                    <tr>
                        <td class="fw-bold">{{ $id }}</td>
                        <td>{{ $rt->Tanggal }}</td>
                        <td><a href="{{ route('penerimaan.show', $rt->{'ID Penerimaan'}) }}">Penerimaan {{ $rt->{'ID Penerimaan'} }}</a></td>
                        <td>{{ $rt->{'Nama Vendor'} }}</td>
                        <td class="text-center">{{ $rt->{'Jumlah Jenis Item'} }} item ({{ $rt->{'Total Unit'} }} unit)</td>
                        <td>{{ $rt->{'Diajukan oleh'} }}</td>
                        <td><span class="badge {{ $badge }}">{{ $rt->Status }}</span></td>
                        <td>{{ $rt->{'Diproses oleh'} ?? '-' }}</td>
                        <td class="text-end">
                            <a href="{{ route('retur.show', $id) }}" class="btn btn-sm btn-outline-primary">Detail</a>
                        </td>
                    </tr>
                    @endforeach
                @else
                    <tr><td colspan="9" class="text-center text-secondary">Belum ada pengajuan retur barang.</td></tr>
                @endif
            </tbody>
        </table>
    </div>
</div>

<div class="modal fade" id="modalBuatRetur" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('retur.store') }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Buat Pengajuan Retur Barang</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Pilih Dokumen Penerimaan yang Akan Diretur</label>
                        <select name="idpenerimaan" class="form-select" required>
                            @foreach($daftarPenerimaan as $pn)
                                <option value="{{ $pn->{'ID Penerimaan'} }}">
                                    Penerimaan {{ $pn->{'ID Penerimaan'} }} — {{ $pn->{'Nama Vendor'} }} ({{ $pn->Tanggal }})
                                </option>
                            @endforeach
                        </select>
                        <div class="form-hint">Pengajuan retur akan masuk ke antrean Admin. Stok baru dipotong setelah Admin menyetujui.</div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-link link-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-primary">Lanjut Pilih Barang</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
