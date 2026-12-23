@extends('layouts.app')

@section('pretitle', 'Data Master')
@section('title', 'Kelola Satuan')

@section('actions')
<button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambahSatuan">
    <i class="ti ti-plus me-1"></i> Tambah Satuan
</button>
@endsection

@section('content')
<div class="card">
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nama Satuan</th>
                    <th>Status</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($satuan as $s)
                @php $id = $s->{'ID Satuan'}; @endphp
                <tr>
                    <td class="text-secondary">{{ $id }}</td>
                    <td class="fw-medium">{{ $s->{'Nama Satuan'} }}</td>
                    <td>
                        <span class="badge {{ $s->{'Status Satuan'} === 'Aktif' ? 'bg-success-lt' : 'bg-secondary-lt' }}">
                            {{ $s->{'Status Satuan'} }}
                        </span>
                    </td>
                    <td class="text-end">
                        <button type="button" class="btn btn-sm btn-outline-warning" data-bs-toggle="modal" data-bs-target="#modalEditSatuan{{ $id }}">Edit</button>
                        <form action="{{ route('master.satuan.destroy', $id) }}" method="POST" class="d-inline" onsubmit="return confirm('Hapus satuan ini?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-sm btn-outline-danger">Hapus</button>
                        </form>
                    </td>
                </tr>
                @empty
                <tr><td colspan="4" class="text-center text-secondary">Belum ada data satuan.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

@foreach($satuan as $s)
@php $id = $s->{'ID Satuan'}; @endphp
<div class="modal fade" id="modalEditSatuan{{ $id }}" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('master.satuan.update', $id) }}" method="POST">
                @csrf
                @method('PUT')
                <div class="modal-header">
                    <h5 class="modal-title">Edit Satuan ID {{ $id }}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Nama Satuan</label>
                        <input type="text" name="nama_satuan" class="form-control" value="{{ $s->{'Nama Satuan'} }}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-select">
                            <option value="1" {{ $s->{'Status Satuan'} === 'Aktif' ? 'selected' : '' }}>Aktif</option>
                            <option value="0" {{ $s->{'Status Satuan'} !== 'Aktif' ? 'selected' : '' }}>Nonaktif</option>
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

<div class="modal fade" id="modalTambahSatuan" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('master.satuan.store') }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Tambah Satuan Baru</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Nama Satuan</label>
                        <input type="text" name="nama_satuan" class="form-control" placeholder="Misal: Lusin, Karton" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-select">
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
