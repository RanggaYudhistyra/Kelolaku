<!doctype html>
<html lang="id">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover"/>
    <title>@yield('title', 'Dashboard') / Kelolaku</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/core@1.0.0-beta20/dist/css/tabler.min.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@tabler/icons-webfont@latest/dist/tabler-icons.min.css">
    <style>
        body { font-feature-settings: "cv03", "cv04", "cv11"; }
    </style>
</head>
<body>
<div class="page">
    <!-- Sidebar -->
    <aside class="navbar navbar-vertical navbar-expand-lg" data-bs-theme="dark">
        <div class="container-fluid">
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#sidebar-menu">
                <span class="navbar-toggler-icon"></span>
            </button>
            <h1 class="navbar-brand navbar-brand-autodark">
                <a href="{{ route('dashboard') }}" class="text-decoration-none">
                    <i class="ti ti-building-store me-2"></i>Kelolaku
                </a>
            </h1>
            <div class="collapse navbar-collapse" id="sidebar-menu">
                @php
                    $role = strtolower(trim(session('user.nama_role', '')));
                    $pendingApprovalCount = 0;
                    if ($role === 'admin') {
                        $pendingApprovalCount = (int) (\Illuminate\Support\Facades\DB::select(
                        "SELECT (SELECT COUNT(*) FROM detail_penerimaan WHERE status_harga = 'P')
                            + (SELECT COUNT(*) FROM retur r
                                WHERE r.status = 'A'
                                AND EXISTS (SELECT 1 FROM detail_retur dr WHERE dr.idretur = r.idretur)) AS total"
                    )[0]->total ?? 0);
                    }
                @endphp
                <ul class="navbar-nav pt-lg-3">
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('dashboard') ? 'active' : '' }}" href="{{ route('dashboard') }}">
                            <span class="nav-link-icon"><i class="ti ti-home"></i></span>
                            <span class="nav-link-title">Dashboard</span>
                        </a>
                    </li>

                    @if($role === 'admin')
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('approval.*') ? 'active' : '' }}" href="{{ route('approval.index') }}">
                            <span class="nav-link-icon"><i class="ti ti-checklist"></i></span>
                            <span class="nav-link-title">Persetujuan</span>
                            @if($pendingApprovalCount > 0)
                                <span class="badge badge-sm bg-danger text-white ms-auto">{{ $pendingApprovalCount }}</span>
                            @endif
                        </a>
                    </li>

                    <li class="nav-item mt-3">
                        <span class="nav-link text-uppercase text-muted small fw-bold">Data Master</span>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('master.barang') ? 'active' : '' }}" href="{{ route('master.barang') }}">
                            <span class="nav-link-icon"><i class="ti ti-package"></i></span>
                            <span class="nav-link-title">Barang</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('master.satuan') ? 'active' : '' }}" href="{{ route('master.satuan') }}">
                            <span class="nav-link-icon"><i class="ti ti-ruler-measure"></i></span>
                            <span class="nav-link-title">Satuan</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('master.vendor') ? 'active' : '' }}" href="{{ route('master.vendor') }}">
                            <span class="nav-link-icon"><i class="ti ti-truck"></i></span>
                            <span class="nav-link-title">Vendor</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('master.margin') ? 'active' : '' }}" href="{{ route('master.margin') }}">
                            <span class="nav-link-icon"><i class="ti ti-percentage"></i></span>
                            <span class="nav-link-title">Margin Penjualan</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('master.user') ? 'active' : '' }}" href="{{ route('master.user') }}">
                            <span class="nav-link-icon"><i class="ti ti-users"></i></span>
                            <span class="nav-link-title">Pengguna (User)</span>
                        </a>
                    </li>
                    @endif

                    <li class="nav-item mt-3">
                        <span class="nav-link text-uppercase text-muted small fw-bold">Transaksi & Stok</span>
                    </li>

                    @if($role === 'admin' || $role === 'gudang')
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('pengadaan.*') ? 'active' : '' }}" href="{{ route('pengadaan.index') }}">
                            <span class="nav-link-icon"><i class="ti ti-file-invoice"></i></span>
                            <span class="nav-link-title">{{ $role === 'gudang' ? 'Rekap Pengadaan' : 'Pengadaan (PO)' }}</span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('penerimaan.*') ? 'active' : '' }}" href="{{ route('penerimaan.index') }}">
                            <span class="nav-link-icon"><i class="ti ti-package-import"></i></span>
                            <span class="nav-link-title">Penerimaan Barang</span>
                        </a>
                    </li>
                    @endif

                    @if($role === 'admin' || $role === 'kasir')
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('penjualan.*') ? 'active' : '' }}" href="{{ route('penjualan.index') }}">
                            <span class="nav-link-icon"><i class="ti ti-shopping-cart"></i></span>
                            <span class="nav-link-title">Penjualan (Kasir)</span>
                        </a>
                    </li>
                    @endif

                    @if($role === 'admin' || $role === 'gudang')
                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('retur.*') ? 'active' : '' }}" href="{{ route('retur.index') }}">
                            <span class="nav-link-icon"><i class="ti ti-arrow-back-up"></i></span>
                            <span class="nav-link-title">{{ $role === 'gudang' ? 'Pengajuan Retur' : 'Retur Barang' }}</span>
                        </a>
                    </li>
                    @endif

                    <li class="nav-item">
                        <a class="nav-link {{ request()->routeIs('kartu-stok') ? 'active' : '' }}" href="{{ route('kartu-stok') }}">
                            <span class="nav-link-icon"><i class="ti ti-clipboard-list"></i></span>
                            <span class="nav-link-title">Kartu Stok</span>
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </aside>

    <!-- Main Wrapper -->
    <div class="page-wrapper">
        <!-- Top Header -->
        <header class="navbar navbar-expand-md d-print-none">
            <div class="container-xl">
                <div class="navbar-nav flex-row order-md-last ms-auto">
                    <div class="nav-item d-flex align-items-center me-3">
                        <span class="badge bg-primary-lt me-2 text-uppercase">{{ session('user.nama_role') }}</span>
                        <span class="fw-medium">{{ session('user.username') }}</span>
                    </div>
                    <div class="nav-item">
                        <form action="{{ route('logout') }}" method="POST">
                            @csrf
                            <button type="submit" class="btn btn-outline-danger btn-sm">
                                <i class="ti ti-logout me-1"></i> Keluar
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </header>

        <!-- Page Header -->
        <div class="page-header d-print-none">
            <div class="container-xl">
                <div class="row g-2 align-items-center">
                    <div class="col">
                        <div class="page-pretitle">@yield('pretitle', 'Sistem Basis Data')</div>
                        <h2 class="page-title">@yield('title')</h2>
                    </div>
                    <div class="col-auto ms-auto d-print-none">
                        @yield('actions')
                    </div>
                </div>
            </div>
        </div>

        <!-- Page Body -->
        <div class="page-body">
            <div class="container-xl">
                @if(session('success'))
                    <div class="alert alert-success alert-dismissible" role="alert">
                        <div class="d-flex">
                            <div><i class="ti ti-check me-2"></i>{{ session('success') }}</div>
                        </div>
                        <a class="btn-close" data-bs-dismiss="alert" aria-label="close"></a>
                    </div>
                @endif

                @if(session('error'))
                    <div class="alert alert-danger alert-dismissible" role="alert">
                        <div class="d-flex">
                            <div><i class="ti ti-alert-circle me-2"></i>{{ session('error') }}</div>
                        </div>
                        <a class="btn-close" data-bs-dismiss="alert" aria-label="close"></a>
                    </div>
                @endif

                @if($errors->any())
                    <div class="alert alert-danger alert-dismissible" role="alert">
                        <ul class="mb-0">
                            @foreach($errors->all() as $err)
                                <li>{{ $err }}</li>
                            @endforeach
                        </ul>
                        <a class="btn-close" data-bs-dismiss="alert" aria-label="close"></a>
                    </div>
                @endif

                @yield('content')
            </div>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/@tabler/core@1.0.0-beta20/dist/js/tabler.min.js"></script>
</body>
</html>
