@extends('layouts.app')

@section('pretitle', 'Ringkasan Sistem')
@section('title', 'Dashboard Toko')

@section('content')
@php
    $role = strtolower(trim(session('user.nama_role', '')));
    $totalPending = $pendingHargaCount + $pendingReturCount;
@endphp

@if($role === 'admin' && $totalPending > 0)
<div class="alert alert-warning d-flex align-items-center justify-content-between mb-4">
    <div>
        <strong>{{ $totalPending }} pengajuan menunggu persetujuan</strong>
        ({{ $pendingHargaCount }} perubahan harga, {{ $pendingReturCount }} pengajuan retur).
    </div>
    <a href="{{ route('approval.index') }}" class="btn btn-sm btn-warning">Tinjau Sekarang</a>
</div>
@endif

<!-- Kartu KPI -->
<div class="row row-deck row-cards mb-4">
    @if($role === 'admin')
        <div class="col-sm-6 col-lg-3">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Barang Aktif</div>
                    <div class="h1 mb-0 mt-2">{{ $ringkasan->total_barang_aktif ?? 0 }} <span class="fs-4 text-secondary fw-normal">item</span></div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Stok Menipis (&lt; 10)</div>
                    <div class="h1 mb-0 mt-2 {{ ($ringkasan->barang_stok_menipis ?? 0) > 0 ? 'text-danger' : 'text-success' }}">
                        {{ $ringkasan->barang_stok_menipis ?? 0 }} <span class="fs-4 text-secondary fw-normal">item</span>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Pengadaan Proses (PO)</div>
                    <div class="h1 mb-0 mt-2 text-warning">{{ $ringkasan->pengadaan_proses ?? 0 }} <span class="fs-4 text-secondary fw-normal">transaksi</span></div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Total Omzet Penjualan</div>
                    <div class="h2 mb-0 mt-2 text-primary">Rp{{ number_format($ringkasan->total_omzet ?? 0, 0, ',', '.') }}</div>
                    <div class="text-secondary small mt-1">Hari ini: Rp{{ number_format($ringkasan->omzet_hari_ini ?? 0, 0, ',', '.') }}</div>
                </div>
            </div>
        </div>
    @elseif($role === 'gudang')
        <div class="col-sm-6 col-lg-3">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Barang Aktif</div>
                    <div class="h1 mb-0 mt-2">{{ $ringkasan->total_barang_aktif ?? 0 }} <span class="fs-4 text-secondary fw-normal">item</span></div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Stok Menipis (&lt; 10)</div>
                    <div class="h1 mb-0 mt-2 {{ ($ringkasan->barang_stok_menipis ?? 0) > 0 ? 'text-danger' : 'text-success' }}">
                        {{ $ringkasan->barang_stok_menipis ?? 0 }} <span class="fs-4 text-secondary fw-normal">item</span>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Pengadaan Proses (PO)</div>
                    <div class="h1 mb-0 mt-2 text-warning">{{ $ringkasan->pengadaan_proses ?? 0 }} <span class="fs-4 text-secondary fw-normal">transaksi</span></div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-3">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Menunggu Approval Admin</div>
                    <div class="h1 mb-0 mt-2 {{ $totalPending > 0 ? 'text-danger' : 'text-success' }}">
                        {{ $totalPending }} <span class="fs-4 text-secondary fw-normal">pengajuan</span>
                    </div>
                    <div class="text-secondary small mt-1">{{ $pendingHargaCount }} harga &middot; {{ $pendingReturCount }} retur</div>
                </div>
            </div>
        </div>
    @else
        <!-- Kasir: 3 kartu simetris tanpa PO & total omzet kumulatif -->
        <div class="col-sm-6 col-lg-4">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Barang Aktif</div>
                    <div class="h1 mb-0 mt-2">{{ $ringkasan->total_barang_aktif ?? 0 }} <span class="fs-4 text-secondary fw-normal">item</span></div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-4">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Stok Menipis (&lt; 10)</div>
                    <div class="h1 mb-0 mt-2 {{ ($ringkasan->barang_stok_menipis ?? 0) > 0 ? 'text-danger' : 'text-success' }}">
                        {{ $ringkasan->barang_stok_menipis ?? 0 }} <span class="fs-4 text-secondary fw-normal">item</span>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-sm-6 col-lg-4">
            <div class="card">
                <div class="card-body">
                    <div class="subheader">Omzet Penjualan Hari Ini</div>
                    <div class="h2 mb-0 mt-2 text-primary">Rp{{ number_format($ringkasan->omzet_hari_ini ?? 0, 0, ',', '.') }}</div>
                    <div class="text-secondary small mt-1">{{ now()->format('d M Y') }}</div>
                </div>
            </div>
        </div>
    @endif
</div>

<div class="row row-cards">
    <!-- Tabel Stok Real-Time -->
    <div class="col-lg-7">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Monitoring Stok Barang (Real-Time)</h3>
                <div class="card-actions">
                    <a href="{{ route('kartu-stok') }}" class="btn btn-sm btn-outline-primary">Lihat Kartu Stok</a>
                </div>
            </div>
            <div class="table-responsive">
                <table class="table table-vcenter card-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nama Barang</th>
                            <th>Satuan</th>
                            <th>Status</th>
                            <th class="text-end">Sisa Stok</th>
                        </tr>
                    </thead>
                    <tbody>
                        @php
                            $tampilStok = $role === 'kasir'
                                ? array_filter($stokBarang, fn($item) => $item->{'Status Barang'} === 'Aktif')
                                : $stokBarang;
                        @endphp
                        @if(count($tampilStok) > 0)
                            @foreach($tampilStok as $item)
                            <tr>
                                <td class="text-secondary">{{ $item->{'ID Barang'} }}</td>
                                <td class="fw-medium">{{ $item->{'Nama Barang'} }}</td>
                                <td>{{ $item->{'Satuan Barang'} }}</td>
                                <td>
                                    <span class="badge {{ $item->{'Status Barang'} === 'Aktif' ? 'bg-success-lt' : 'bg-secondary-lt' }}">
                                        {{ $item->{'Status Barang'} }}
                                    </span>
                                </td>
                                <td class="text-end fw-bold {{ $item->Stok < 10 ? 'text-danger' : '' }}">
                                    {{ $item->Stok }}
                                </td>
                            </tr>
                            @endforeach
                        @else
                            <tr><td colspan="5" class="text-center text-secondary">Belum ada data barang.</td></tr>
                        @endif
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- Kolom Kanan: Rekap Pengadaan (Gudang) vs Rekap Penjualan (Admin/Kasir) -->
    <div class="col-lg-5">
        @if($role === 'gudang')
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Rekap Pengadaan Terbaru</h3>
                <div class="card-actions">
                    <a href="{{ route('pengadaan.index') }}" class="btn btn-sm btn-outline-primary">Lihat Semua</a>
                </div>
            </div>
            <div class="table-responsive">
                <table class="table table-vcenter card-table">
                    <thead>
                        <tr>
                            <th>ID PO</th>
                            <th>Vendor</th>
                            <th>Status</th>
                            <th class="text-end">Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @if(count($pengadaanTerbaru) > 0)
                            @foreach($pengadaanTerbaru as $po)
                            @php
                                $poBadge = match($po->Status) {
                                    'Selesai' => 'bg-success-lt',
                                    'Batal'   => 'bg-danger-lt',
                                    default   => 'bg-warning-lt',
                                };
                            @endphp
                            <tr>
                                <td class="fw-bold">{{ $po->{'ID Pengadaan'} }}</td>
                                <td>{{ $po->{'Nama Vendor'} }}</td>
                                <td><span class="badge {{ $poBadge }}">{{ $po->Status }}</span></td>
                                <td class="text-end">
                                    <a href="{{ route('pengadaan.show', $po->{'ID Pengadaan'}) }}" class="btn btn-sm btn-outline-secondary">Detail</a>
                                </td>
                            </tr>
                            @endforeach
                        @else
                            <tr><td colspan="4" class="text-center text-secondary">Belum ada data pengadaan.</td></tr>
                        @endif
                    </tbody>
                </table>
            </div>
        </div>
        @else
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Rekap Penjualan Harian</h3>
            </div>
            <div class="table-responsive">
                <table class="table table-vcenter card-table">
                    <thead>
                        <tr>
                            <th>Tanggal</th>
                            <th class="text-center">Nota</th>
                            <th class="text-end">Total Penjualan</th>
                        </tr>
                    </thead>
                    <tbody>
                        @if(count($penjualanHarian) > 0)
                            @foreach($penjualanHarian as $row)
                            <tr>
                                <td>{{ $row->Tanggal }}</td>
                                <td class="text-center">{{ $row->{'Jumlah Transaksi'} }}</td>
                                <td class="text-end fw-bold text-primary">Rp{{ number_format($row->{'Total Penjualan'}, 0, ',', '.') }}</td>
                            </tr>
                            @endforeach
                        @else
                            <tr><td colspan="3" class="text-center text-secondary">Belum ada transaksi penjualan.</td></tr>
                        @endif
                    </tbody>
                </table>
            </div>
        </div>
        @endif
    </div>
</div>
@endsection
