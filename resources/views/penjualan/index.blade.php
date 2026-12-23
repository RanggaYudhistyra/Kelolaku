@extends('layouts.app')

@section('pretitle', 'Transaksi Kasir')
@section('title', 'Riwayat Penjualan')

@section('actions')
<form action="{{ route('penjualan.store') }}" method="POST">
    @csrf
    <button type="submit" class="btn btn-primary">
        <i class="ti ti-shopping-cart-plus me-1"></i> Transaksi Kasir Baru
    </button>
</form>
@endsection

@section('content')
<div class="card">
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID Nota</th>
                    <th>Tanggal & Waktu</th>
                    <th>Kasir</th>
                    <th>Status</th>
                    <th class="text-center">Margin</th>
                    <th class="text-end">Subtotal</th>
                    <th class="text-end">PPN (11%)</th>
                    <th class="text-end">Total Bayar</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @if(count($penjualan) > 0)
                    @foreach($penjualan as $pj)
                    @php
                        $id = $pj->{'ID Penjualan'};
                        $badge = match($pj->Status) {
                            'Selesai'      => 'bg-success-lt',
                            'Batal (Void)' => 'bg-danger-lt',
                            default        => 'bg-warning-lt',
                        };
                        $labelStatus = $pj->Status === 'Selesai' ? 'Selesai (Terkunci)' : $pj->Status;
                    @endphp
                    <tr>
                        <td class="fw-bold">{{ $id }}</td>
                        <td>{{ $pj->Tanggal }}</td>
                        <td>{{ $pj->Kasir }}</td>
                        <td><span class="badge {{ $badge }}">{{ $labelStatus }}</span></td>
                        <td class="text-center"><span class="badge bg-info-lt">{{ $pj->{'Persentase Margin'} }}%</span></td>
                        <td class="text-end">Rp{{ number_format($pj->Subtotal, 0, ',', '.') }}</td>
                        <td class="text-end">Rp{{ number_format($pj->PPN, 0, ',', '.') }}</td>
                        <td class="text-end fw-bold {{ $pj->Status === 'Batal (Void)' ? 'text-decoration-line-through text-secondary' : 'text-primary' }}">
                            Rp{{ number_format($pj->Total, 0, ',', '.') }}
                        </td>
                        <td class="text-end">
                            @if($pj->Status === 'Proses')
                                <a href="{{ route('penjualan.show', $id) }}" class="btn btn-sm btn-primary">Lanjutkan</a>
                                <form action="{{ route('penjualan.destroy', $id) }}" method="POST" class="d-inline" onsubmit="return confirm('Hapus draft nota {{ $id }}? (Hanya berhasil jika keranjang kosong)')">
                                    @csrf
                                    @method('DELETE')
                                    <button type="submit" class="btn btn-sm btn-outline-danger">Hapus</button>
                                </form>
                            @else
                                <a href="{{ route('penjualan.show', $id) }}" class="btn btn-sm btn-outline-secondary">Lihat Struk</a>
                                @if($pj->Status === 'Selesai' && strtolower(session('user.nama_role')) === 'admin')
                                    <form action="{{ route('penjualan.void', $id) }}" method="POST" class="d-inline" onsubmit="return confirm('Void nota {{ $id }}? Nomor nota tetap tersimpan dengan status Batal dan stok dikembalikan otomatis.')">
                                        @csrf
                                        <button type="submit" class="btn btn-sm btn-outline-danger">Void</button>
                                    </form>
                                @endif
                            @endif
                        </td>
                    </tr>
                    @endforeach
                @else
                    <tr><td colspan="9" class="text-center text-secondary">Belum ada transaksi penjualan.</td></tr>
                @endif
            </tbody>
        </table>
    </div>
</div>
@endsection
