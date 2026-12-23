@extends('layouts.app')

@section('pretitle', 'Data Master')
@section('title', 'Kelola Vendor / Supplier')

@section('actions')
<button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambahVendor">
    <i class="ti ti-plus me-1"></i> Tambah Vendor
</button>
@endsection

@section('content')
<div class="card">
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nama Vendor</th>
                    <th>Badan Hukum</th>
                    <th>Status</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($vendor as $v)
                @php $id = $v->{'ID Vendor'}; @endphp
                <tr>
                    <td class="text-secondary">{{ $id }}</td>
                    <td class="fw-medium">{{ $v->{'Nama Vendor'} }}</td>
                    <td>{{ $v->{'Status Badan Hukum'} }}</td>
                    <td>
                        <span class="badge {{ $v->{'Status Vendor'} === 'Aktif' ? 'bg-success-lt' : 'bg-secondary-lt' }}">
                            {{ $v->{'Status Vendor'} }}
                        </span>
                    </td>
                    <td class="text-end">
                        <button type="button" class="btn btn-sm btn-outline-warning" data-bs-toggle="modal" data-bs-target="#modalEditVendor{{ $id }}">Edit</button>
                        <form action="{{ route('master.vendor.destroy', $id) }}" method="POST" class="d-inline" onsubmit="return confirm('Hapus vendor ini?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-sm btn-outline-danger">Hapus</button>
                        </form>
                    </td>
                </tr>
                @empty
                <tr><td colspan="5" class="text-center text-secondary">Belum ada data vendor.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

@foreach($vendor as $v)
@php $id = $v->{'ID Vendor'}; @endphp
<div class="modal fade" id="modalEditVendor{{ $id }}" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('master.vendor.update', $id) }}" method="POST">
                @csrf
                @method('PUT')
                <div class="modal-header">
                    <h5 class="modal-title">Edit Vendor ID {{ $id }}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Nama Vendor</label>
                        <input type="text" name="nama_vendor" class="form-control" value="{{ $v->{'Nama Vendor'} }}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Badan Hukum</label>
                        <select name="badan_hukum" class="form-select">
                            <option value="Y" {{ $v->{'Status Badan Hukum'} === 'Berbadan Hukum' ? 'selected' : '' }}>Berbadan Hukum (PT/CV)</option>
                            <option value="N" {{ $v->{'Status Badan Hukum'} !== 'Berbadan Hukum' ? 'selected' : '' }}>Perorangan (UD/Toko)</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-select">
                            <option value="1" {{ $v->{'Status Vendor'} === 'Aktif' ? 'selected' : '' }}>Aktif</option>
                            <option value="0" {{ $v->{'Status Vendor'} !== 'Aktif' ? 'selected' : '' }}>Nonaktif</option>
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

<div class="modal fade" id="modalTambahVendor" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('master.vendor.store') }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Tambah Vendor Baru</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Nama Vendor</label>
                        <input type="text" name="nama_vendor" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Badan Hukum</label>
                        <select name="badan_hukum" class="form-select">
                            <option value="Y" selected>Berbadan Hukum (PT/CV)</option>
                            <option value="N">Perorangan (UD/Toko)</option>
                        </select>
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
