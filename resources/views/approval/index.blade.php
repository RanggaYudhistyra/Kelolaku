@extends('layouts.app')

@section('pretitle', 'Otorisasi Admin')
@section('title', 'Pusat Persetujuan (Harga & Retur)')

@section('content')
<!-- 1. ANTREAN PERUBAHAN HARGA POKOK -->
<div class="card mb-4">
    <div class="card-header">
        <h3 class="card-title">Antrean Pengajuan Perubahan Harga Pokok ({{ count($pengajuanHarga) }})</h3>
    </div>
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>Ref. Terima</th>
                    <th>Barang</th>
                    <th class="text-end">HPP Saat Ini</th>
                    <th class="text-end">Harga Baru</th>
                    <th class="text-end">Selisih</th>
                    <th>Catatan Gudang</th>
                    <th>Pengaju</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @if(count($pengajuanHarga) > 0)
                    @foreach($pengajuanHarga as $ph)
                    @php $id = $ph->{'ID Detail Penerimaan'}; @endphp
                    <tr>
                        <td>
                            <a href="{{ route('penerimaan.show', $ph->{'ID Penerimaan'}) }}" class="fw-bold">PN {{ $ph->{'ID Penerimaan'} }}</a>
                            <div class="text-secondary small">{{ $ph->{'Nama Vendor'} }}</div>
                        </td>
                        <td class="fw-medium">{{ $ph->{'Nama Barang'} }}</td>
                        <td class="text-end">Rp{{ number_format($ph->{'Harga Master Saat Ini'}, 0, ',', '.') }}</td>
                        <td class="text-end fw-bold text-primary">Rp{{ number_format($ph->{'Harga Terima Baru'}, 0, ',', '.') }}</td>
                        <td class="text-end">
                            <span class="badge {{ $ph->Selisih > 0 ? 'bg-danger-lt' : 'bg-success-lt' }}">
                                {{ $ph->Selisih > 0 ? '+' : '' }}Rp{{ number_format($ph->Selisih, 0, ',', '.') }}
                            </span>
                        </td>
                        <td>{{ $ph->{'Catatan Gudang'} ?? '-' }}</td>
                        <td>{{ $ph->{'Diajukan oleh'} }}</td>
                        <td class="text-end">
                            <form action="{{ route('approval.harga.setujui', $id) }}" method="POST" class="d-inline" onsubmit="return confirm('Setujui perubahan harga {{ $ph->{'Nama Barang'} }} menjadi Rp{{ number_format($ph->{'Harga Terima Baru'}, 0, ',', '.') }}?')">
                                @csrf
                                <button type="submit" class="btn btn-sm btn-success">Setujui</button>
                            </form>
                            <button type="button" class="btn btn-sm btn-outline-danger" data-bs-toggle="modal" data-bs-target="#modalTolakHarga{{ $id }}">Tolak</button>
                        </td>
                    </tr>
                    @endforeach
                @else
                    <tr><td colspan="8" class="text-center text-secondary py-3">Tidak ada pengajuan perubahan harga yang menunggu persetujuan.</td></tr>
                @endif
            </tbody>
        </table>
    </div>
</div>

<!-- 2. ANTREAN PENGAJUAN RETUR BARANG -->
<div class="card mb-4">
    <div class="card-header">
        <h3 class="card-title">Antrean Pengajuan Retur Barang ({{ count($pengajuanRetur) }})</h3>
    </div>
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID Retur</th>
                    <th>Ref. Terima & Vendor</th>
                    <th>Rincian Item & Alasan</th>
                    <th>Pengaju</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @if(count($pengajuanRetur) > 0)
                    @foreach($pengajuanRetur as $pr)
                    @php
                        $idRt = $pr->{'ID Retur'};
                        $items = $itemsByRetur[$idRt] ?? [];
                    @endphp
                    <tr>
                        <td>
                            <a href="{{ route('retur.show', $idRt) }}" class="fw-bold">{{ $idRt }}</a>
                            <div class="text-secondary small">{{ $pr->Tanggal }}</div>
                        </td>
                        <td>
                            <a href="{{ route('penerimaan.show', $pr->{'ID Penerimaan'}) }}">PN {{ $pr->{'ID Penerimaan'} }}</a>
                            <div class="text-secondary small">{{ $pr->{'Nama Vendor'} }}</div>
                        </td>
                        <td>
                            @if(count($items) > 0)
                                @foreach($items as $it)
                                    <div class="small">
                                        <strong>{{ $it->{'Nama Barang'} }}</strong> ({{ $it->Kuantitas }} unit) — {{ $it->Alasan }}
                                    </div>
                                @endforeach
                            @else
                                <span class="text-secondary small">Belum ada item ditambahkan.</span>
                            @endif
                        </td>
                        <td>{{ $pr->{'Diajukan oleh'} }}</td>
                        <td class="text-end">
                            <a href="{{ route('retur.show', $idRt) }}" class="btn btn-sm btn-outline-secondary">Detail</a>
                            @if(count($items) > 0)
                            <form action="{{ route('approval.retur.setujui', $idRt) }}" method="POST" class="d-inline" onsubmit="return confirm('Setujui dan eksekusi Retur {{ $idRt }}? Stok akan langsung dipotong di Kartu Stok.')">
                                @csrf
                                <button type="submit" class="btn btn-sm btn-success">Setujui</button>
                            </form>
                            @endif
                            <button type="button" class="btn btn-sm btn-outline-danger" data-bs-toggle="modal" data-bs-target="modalTolakRetur{{ $idRt }}">Tolak</button>
                        </td>
                    </tr>
                    @endforeach
                @else
                    <tr><td colspan="5" class="text-center text-secondary py-3">Tidak ada pengajuan retur yang menunggu persetujuan.</td></tr>
                @endif
            </tbody>
        </table>
    </div>
</div>

<!-- 3. RIWAYAT KEPUTUSAN TERAKHIR -->
<div class="row row-cards">
    <div class="col-lg-6">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Riwayat Keputusan Harga</h3>
            </div>
            <div class="table-responsive">
                <table class="table table-vcenter table-sm card-table">
                    <thead>
                        <tr>
                            <th>Barang</th>
                            <th class="text-end">Lama &rarr; Baru</th>
                            <th>Status</th>
                            <th>Catatan Admin</th>
                        </tr>
                    </thead>
                    <tbody>
                        @if(count($riwayatHarga) > 0)
                            @foreach($riwayatHarga as $rh)
                            <tr>
                                <td>{{ $rh->{'Nama Barang'} }}<div class="text-secondary small">PN {{ $rh->{'ID Penerimaan'} }}</div></td>
                                <td class="text-end small">
                                    Rp{{ number_format($rh->{'Harga Lama Pengajuan'} ?? 0, 0, ',', '.') }} &rarr;
                                    <strong>Rp{{ number_format($rh->{'Harga Terima Baru'}, 0, ',', '.') }}</strong>
                                </td>
                                <td>
                                    <span class="badge {{ $rh->kode_status_harga === 'S' ? 'bg-success-lt' : 'bg-danger-lt' }}">{{ $rh->Status }}</span>
                                </td>
                                <td class="small text-secondary">{{ $rh->{'Catatan Admin'} ?? '-' }}</td>
                            </tr>
                            @endforeach
                        @else
                            <tr><td colspan="4" class="text-center text-secondary">Belum ada riwayat keputusan harga.</td></tr>
                        @endif
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <div class="col-lg-6">
        <div class="card">
            <div class="card-header">
                <h3 class="card-title">Riwayat Keputusan Retur</h3>
            </div>
            <div class="table-responsive">
                <table class="table table-vcenter table-sm card-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Vendor</th>
                            <th class="text-center">Unit</th>
                            <th>Status</th>
                            <th>Catatan Admin</th>
                        </tr>
                    </thead>
                    <tbody>
                        @if(count($riwayatRetur) > 0)
                            @foreach($riwayatRetur as $rr)
                            <tr>
                                <td><a href="{{ route('retur.show', $rr->{'ID Retur'}) }}">{{ $rr->{'ID Retur'} }}</a></td>
                                <td class="small">{{ $rr->{'Nama Vendor'} }}</td>
                                <td class="text-center">{{ $rr->{'Total Unit'} }}</td>
                                <td>
                                    <span class="badge {{ $rr->kode_status === 'S' ? 'bg-success-lt' : 'bg-danger-lt' }}">{{ $rr->Status }}</span>
                                </td>
                                <td class="small text-secondary">{{ $rr->{'Catatan Admin'} ?? '-' }}</td>
                            </tr>
                            @endforeach
                        @else
                            <tr><td colspan="5" class="text-center text-secondary">Belum ada riwayat keputusan retur.</td></tr>
                        @endif
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<!-- Modal Tolak Harga (di luar card/table) -->
@foreach($pengajuanHarga as $ph)
@php $id = $ph->{'ID Detail Penerimaan'}; @endphp
<div class="modal fade" id="modalTolakHarga{{ $id }}" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('approval.harga.tolak', $id) }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Tolak Perubahan Harga — {{ $ph->{'Nama Barang'} }}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p class="small text-secondary">
                        Harga faktur penerimaan (Rp{{ number_format($ph->{'Harga Terima Baru'}, 0, ',', '.') }}) tetap tercatat sebagai riwayat transaksi, namun harga pokok master barang akan tetap dipertahankan di Rp{{ number_format($ph->{'Harga Master Saat Ini'}, 0, ',', '.') }}.
                    </p>
                    <label class="form-label">Catatan Penolakan</label>
                    <input type="text" name="catatan_admin" class="form-control" placeholder="Misal: Hanya harga promo sekali kirim">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-link link-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-danger">Tolak Perubahan</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endforeach

<!-- Modal Tolak Retur (di luar card/table) -->
@foreach($pengajuanRetur as $pr)
@php $idRt = $pr->{'ID Retur'}; @endphp
<div class="modal fade" id="modalTolakRetur{{ $idRt }}" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('approval.retur.tolak', $idRt) }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Tolak Pengajuan Retur {{ $idRt }}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <p class="small text-secondary">Stok barang tidak akan dipotong dan kuota retur akan kembali tersedia.</p>
                    <label class="form-label">Catatan Penolakan</label>
                    <input type="text" name="catatan_admin" class="form-control" placeholder="Misal: Kemasan masih layak jual">
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-link link-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-danger">Tolak Retur</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endforeach
@endsection
