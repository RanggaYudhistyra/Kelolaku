@extends('layouts.app')

@section('pretitle', 'Data Master')
@section('title', 'Kelola Pengguna (User)')

@section('actions')
<button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#modalTambahUser">
    <i class="ti ti-plus me-1"></i> Tambah Pengguna
</button>
@endsection

@section('content')
<div class="card">
    <div class="table-responsive">
        <table class="table table-vcenter card-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nama Pengguna</th>
                    <th>Peran (Role)</th>
                    <th class="text-end">Aksi</th>
                </tr>
            </thead>
            <tbody>
                @forelse($users as $u)
                @php $id = $u->{'ID Pengguna'}; @endphp
                <tr>
                    <td class="text-secondary">{{ $id }}</td>
                    <td class="fw-medium">{{ $u->{'Nama Pengguna'} }}</td>
                    <td><span class="badge bg-purple-lt text-uppercase">{{ $u->Peran }}</span></td>
                    <td class="text-end">
                        <button type="button" class="btn btn-sm btn-outline-warning" data-bs-toggle="modal" data-bs-target="#modalEditUser{{ $id }}">Edit</button>
                        <form action="{{ route('master.user.destroy', $id) }}" method="POST" class="d-inline" onsubmit="return confirm('Hapus pengguna ini?')">
                            @csrf
                            @method('DELETE')
                            <button type="submit" class="btn btn-sm btn-outline-danger">Hapus</button>
                        </form>
                    </td>
                </tr>
                @empty
                <tr><td colspan="4" class="text-center text-secondary">Belum ada data pengguna.</td></tr>
                @endforelse
            </tbody>
        </table>
    </div>
</div>

@foreach($users as $u)
@php
    $id = $u->{'ID Pengguna'};
    $raw = $userRaw[$id] ?? null;
@endphp
<div class="modal fade" id="modalEditUser{{ $id }}" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('master.user.update', $id) }}" method="POST">
                @csrf
                @method('PUT')
                <div class="modal-header">
                    <h5 class="modal-title">Edit Pengguna ID {{ $id }}</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Nama Pengguna</label>
                        <input type="text" name="username" class="form-control" value="{{ $u->{'Nama Pengguna'} }}" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Kata Sandi Baru (Kosongkan jika tidak diubah)</label>
                        <input type="password" name="password" class="form-control">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Peran (Role)</label>
                        <select name="idrole" class="form-select" required>
                            @foreach($roles as $r)
                                <option value="{{ $r->idrole }}" {{ ($raw->idrole ?? '') == $r->idrole ? 'selected' : '' }}>
                                    {{ $r->nama_role }}
                                </option>
                            @endforeach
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

<div class="modal fade" id="modalTambahUser" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="{{ route('master.user.store') }}" method="POST">
                @csrf
                <div class="modal-header">
                    <h5 class="modal-title">Tambah Pengguna Baru</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Nama Pengguna</label>
                        <input type="text" name="username" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Kata Sandi</label>
                        <input type="password" name="password" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Peran (Role)</label>
                        <select name="idrole" class="form-select" required>
                            @foreach($roles as $r)
                                <option value="{{ $r->idrole }}">{{ $r->nama_role }}</option>
                            @endforeach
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
