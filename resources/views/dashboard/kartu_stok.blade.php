@extends('layouts.app')

@section('pretitle', 'Audit Trail Mutasi')
@section('title', 'Kartu Stok Barang')

@section('actions')
<form method="GET" action="{{ route('kartu-stok') }}" class="d-flex gap-2">
    <select name="idbarang" class="form-select" onchange="this.form.submit()">
        <option value="">Semua Barang</option>
        @foreach($daftarBarang as $b)
            <option value="{{ $b->idbarang }}" {{ $idbarang == $b->idbarang ? 'selected' : '' }}>
                {{ $b->nama }}
            </option>
        @endforeach
    </select>
    @if($idbarang)
        <a href="{{ route('kartu-stok') }}" class="btn btn-outline-secondary">Reset</a>
    @endif
</form>
@endsection

@section('content')
<div class="card">
    <div class="card-header">
        <h3 class="card-title">Riwayat Mutasi Kartu Stok</h3>
    </div>
    <div class="table-responsive">
        <table class="table table-vcenter card-table table-striped">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Waktu Transaksi</th>
                    <th>Nama Barang</th>
                    <th>Jenis Transaksi</th>
                    <th>ID Ref</th>
                    <th class="text-end text-success">Masuk</th>
                    <th class="text-end text-danger">Keluar</th>
                    <th class="text-end">Saldo Stok</th>
                </tr>
            </thead>
            <tbody>
                @forelse($kartuStok as $ks)
                <tr>
                    <td class="text-secondary">{{ $ks->{'ID Kartu Stok'} }}</td>
                    <td>{{ $ks->{'Waktu Transaksi'} }}</td>
                    <td class="fw-medium">{{ $ks->{'Nama Barang'} }}</td>
                    <td>
                        @php
                            $badge = str_starts_with($ks->{'Jenis Transaksi'}, 'Masuk') ? 'bg-success-lt' : 'bg-danger-lt';
                        @endphp
                        <span class="badge {{ $badge }}">{{ $ks->{'Jenis Transaksi'} }}</span>
                    </td>
                    <td>{{ $ks->{'ID Transaksi'} }}</td>
                    <td class="text-end text-success fw-medium">{{ $ks->Masuk > 0 ? '+' . $ks->Masuk : '-' }}</td>
                    <td class="text-end text-danger fw-medium">{{ $ks->Keluar > 0 ? '-' . $ks->Keluar : '-' }}</td>
                    <td class="text-end fw-bold">{{ $ks->{'Saldo Stok'} }}</td>
                </tr>
                @empty
                <tr><td colspan="8" class="text-center text-secondary">Belum ada mutasi stok tercatat.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>
@endsection
