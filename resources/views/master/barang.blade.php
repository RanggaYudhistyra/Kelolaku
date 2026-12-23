@extends('layouts.app')

@section('pretitle', 'Data Master')
@section('title', 'Kelola Barang')

@section('actions')
<button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambahBarang">
    <i class="ti ti-plus me-1"></i> Tambah Barang
</button>
@endsection

@section('content')
<div class="card">
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Jenis</th>
                    <th>Nama Barang</th>
                    <th>Satuan</th>
                    <th class="text-end">Harga Pokok</th>
                    <th>Status</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @if(count($barang) > 0)
                    @foreach($barang as $b)
                    @php $id = $b->{'ID Barang'}; @endphp
                    <tr>
                        <td class="text-secondary">{{ $id }}</td>
                        <td><span class="badge bg-azure-lt">{{ $b->{'Jenis Barang'} }}</span></td>
                        <td class="fw-medium">{{ $b->{'Nama Barang'} }}</td>
                        <td>{{ $b->{'Satuan Barang'} }}</td>
                        <td class="text-end">Rp{{ number_format($b->{'Harga Pokok'}, 0, ',', '.') }}</td>
                        <td>
                            <span class="badge {{ $b->{'Status Barang'} === 'Aktif' ? 'bg-success-lt' : 'bg-secondary-lt' }}">
                                {{ $b->{'Status Barang'} }}
                            </span>
                        </td>
                        <td class="text-end">
                            <button type="button" class="btn btn-sm btn-outline-warning" data-bs-toggle="modal" data-bs-target="#modalEditBarang{{ $id }}">
                                Edit
                            </button>
                            <form action="{{ route('master.barang.destroy', $id) }}" method="POST" class="d-inline" onsubmit="return confirm('Hapus barang ini?')">
                                @csrf
                                @method('DELETE')
                                <button type="submit" class="btn btn-sm btn-outline-danger">Hapus</button>
                            </form>
                        </td>
                    </tr>
                    @endforeach
                @else
                    <tr>
                        <td colspan="7" class="text-center text-secondary">Belum ada data barang.</td>
                    </tr>
                @endif
            </tbody>
        </table>
    </div>
</div>

<!-- Modal Edit (di luar tabel agar tidak tertutup backdrop) -->
@foreach($barang as $b)
@php
    $id = $b->{'ID Barang'};
    $raw = $barangRaw[$id] ?? null;
@endphp
<div class="modal fade" id="modalEditBarang{{ $id }}" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('master.barang.update', $id) }}" method="POST">
                @csrf
                @method('PUT')
                <div class="modal-header">
                    <h5 class="modal-title">Edit Barang ID {{ $id }}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Kode Jenis (1 Huruf, misal: M/N/K)</label>
                        <input type="text" name="jenis" maxlength="1" class="form-control" value="{{ $b->{'Jenis Barang'} }}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Nama Barang</label>
                        <input type="text" name="nama" class="form-control" value="{{ $b->{'Nama Barang'} }}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Satuan</label>
                        <select name="idsatuan" class="form-select" required>
                            @foreach($satuanAktif as $s)
                                <option value="{{ $s->{'ID Satuan'} }}" {{ ($raw->idsatuan ?? '') == $s->{'ID Satuan'} ? 'selected' : '' }}>
                                    {{ $s->{'Nama Satuan'} }}
                                </option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Harga Pokok (Rp)</label>
                        <input type="number" name="harga" min="0" class="form-control" value="{{ $b->{'Harga Pokok'} }}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-select" required>
                            <option value="1" {{ ($raw->status ?? 1) == 1 ? 'selected' : '' }}>Aktif</option>
                            <option value="0" {{ ($raw->status ?? 1) == 0 ? 'selected' : '' }}>Nonaktif</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-link link-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-primary">Simpan Perubahan</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endforeach

<!-- Modal Tambah -->
<div class="modal fade" id="modalTambahBarang" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('master.barang.store') }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Tambah Barang Baru</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Kode Jenis (1 Huruf, misal: M = Makanan, N = Minuman, K = Kebersihan)</label>
                        <input type="text" name="jenis" maxlength="1" class="form-control" placeholder="M" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Nama Barang</label>
                        <input type="text" name="nama" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Satuan</label>
                        <select name="idsatuan" class="form-select" required>
                            @foreach($satuanAktif as $s)
                                <option value="{{ $s->{'ID Satuan'} }}">{{ $s->{'Nama Satuan'} }}</option>
                            @endforeach
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Harga Pokok (Rp)</label>
                        <input type="number" name="harga" min="0" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-select" required>
                            <option value="1" selected>Aktif</option>
                            <option value="0">Nonaktif</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-link link-secondary" data-bs-dismiss="modal">Batal</button>
                    <button type="submit" class="btn btn-primary">Simpan</button>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
