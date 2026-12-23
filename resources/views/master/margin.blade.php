@extends('layouts.app')

@section('pretitle', 'Data Master')
@section('title', 'Kelola Margin Penjualan')

@section('actions')
<button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambahMargin">
    <i class="ti ti-plus me-1"></i> Tambah & Aktifkan Margin
</button>
@endsection

@section('content')
<div class="card">
    <div class="card-header">
        <h3 class="card-title">Daftar Margin Keuntungan (Otomatis Mempengaruhi Harga Jual via <code>fn_harga_jual</code>)</h3>
    </div>
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Persentase Margin</th>
                    <th>Status</th>
                    <th>Dibuat Oleh</th>
                    <th>Tanggal Dibuat</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($margin as $m)
                @php $id = $m->{'ID Margin'}; @endphp
                <tr>
                    <td class="text-secondary">{{ $id }}</td>
                    <td class="fw-bold">{{ $m->{'Persentase Margin'} }}%</td>
                    <td>
                        <span class="badge {{ $m->{'Status Margin'} === 'Aktif' ? 'bg-success-lt' : 'bg-secondary-lt' }}">
                            {{ $m->{'Status Margin'} }}
                        </span>
                    </td>
                    <td>{{ $m->{'Dibuat oleh'} }}</td>
                    <td>{{ $m->{'Tanggal Dibuat'} }}</td>
                    <td class="text-end">
                        @if($m->{'Status Margin'} !== 'Aktif')
                            <form action="{{ route('master.margin.aktifkan', $id) }}" method="POST" class="d-inline">
                                @csrf
                                <button type="submit" class="btn btn-sm btn-outline-success">Aktifkan</button>
                            </form>
                        @endif
                        <form action="{{ route('master.margin.destroy', $id) }}" method="POST" class="d-inline" onsubmit="return confirm('Hapus margin ini?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-sm btn-outline-danger">Hapus</button>
                        </form>
                    </td>
                </tr>
                @empty
                <tr><td colspan="6" class="text-center text-secondary">Belum ada data margin.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

<div class="modal modal-blur fade" id="modalTambahMargin" tabindex="-1">
    <div class="modal-dialog">
        <form action="{{ route('master.margin.store') }}" method="POST" class="modal-content">
            @csrf
            <div class="modal-header">
                <h5 class="modal-title">Tambah Margin Penjualan Baru</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <label class="form-label">Persentase Margin (%)</label>
                    <input type="number" step="0.1" name="persen" class="form-control" placeholder="Misal: 12.5" required>
                    <div class="form-hint">Menyimpan margin baru akan otomatis menonaktifkan margin lama melalui Stored Procedure <code>sp_set_margin_aktif</code>.</div>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-link link-secondary" data-bs-dismiss="modal">Batal</button>
                <button type="submit" class="btn btn-primary">Simpan & Aktifkan</button>
            </div>
        </form>
    </div>
</div>
@endsection
