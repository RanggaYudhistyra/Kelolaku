@extends('layouts.app')

@php $role = strtolower(trim(session('user.nama_role', ''))); @endphp

@section('pretitle', $role === 'gudang' ? 'Informasi Pembelian (Read-Only)' : 'Transaksi Pembelian')
@section('title', $role === 'gudang' ? 'Rekapitulasi Pengadaan (PO)' : 'Daftar Pengadaan (Purchase Order)')

@section('actions')
@if($role === 'admin')
<button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalBuatPO">
    <i class="ti ti-plus me-1"></i> Buat Pengadaan Baru
</button>
@endif
@endsection

@section('content')
<div class="card">
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID PO</th>
                    <th>Tanggal</th>
                    <th>Vendor</th>
                    <th>Dibuat Oleh</th>
                    <th>Status</th>
                    <th class="text-end">Subtotal</th>
                    <th class="text-end">PPN (11%)</th>
                    <th class="text-end">Total Nilai</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @if(count($pengadaan) > 0)
                    @foreach($pengadaan as $po)
                    @php
                        $id = $po->{'ID Pengadaan'};
                        $badge = match($po->Status) {
                            'Selesai' => 'bg-success-lt',
                            'Batal'   => 'bg-danger-lt',
                            default   => 'bg-warning-lt',
                        };
                    @endphp
                    <tr>
                        <td class="fw-bold">{{ $id }}</td>
                        <td>{{ $po->Tanggal }}</td>
                        <td>{{ $po->{'Nama Vendor'} }}</td>
                        <td>{{ $po->{'Dibuat oleh'} }}</td>
                        <td><span class="badge {{ $badge }}">{{ $po->Status }}</span></td>
                        <td class="text-end">Rp{{ number_format($po->Subtotal, 0, ',', '.') }}</td>
                        <td class="text-end">Rp{{ number_format($po->PPN, 0, ',', '.') }}</td>
                        <td class="text-end fw-bold text-primary">Rp{{ number_format($po->Total, 0, ',', '.') }}</td>
                        <td class="text-end">
                            <a href="{{ route('pengadaan.show', $id) }}" class="btn btn-sm btn-outline-primary">Detail</a>
                            @if($role === 'admin' && $po->Status === 'Proses')
                            <form action="{{ route('pengadaan.batal', $id) }}" method="POST" class="d-inline" onsubmit="return confirm('Batalkan pengadaan {{ $id }}?')">
                                @csrf
                                <button type="submit" class="btn btn-sm btn-outline-danger">Batal</button>
                            </form>
                            @endif
                        </td>
                    </tr>
                    @endforeach
                @else
                    <tr><td colspan="9" class="text-center text-secondary">Belum ada data pengadaan.</td></tr>
                @endif
            </tbody>
        </table>
    </div>
</div>

@if($role === 'admin')
<div class="modal fade" id="modalBuatPO" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('pengadaan.store') }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Buat Purchase Order (PO) Baru</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Pilih Vendor / Supplier</label>
                        <select name="vendor_idvendor" class="form-select" required>
                            @foreach($vendorAktif as $v)
                                <option value="{{ $v->{'ID Vendor'} }}">
                                    {{ $v->{'Nama Vendor'} }} ({{ $v->{'Status Badan Hukum'} }})
                                </option>
                            @endforeach
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-link link-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-primary">Lanjut Input Barang</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endif
@endsection
