<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class CekRole
{
    public function handle(Request $request, Closure $next, string ...$roles): Response
    {
        $userRole = strtolower(session('user.nama_role', ''));

        if (!in_array($userRole, array_map('strtolower', $roles), true)) {
            return redirect()
                ->route('dashboard')
                ->with('error', 'Akses ditolak: Anda tidak memiliki hak akses ke halaman atau tindakan tersebut.');
        }

        return $next($request);
    }
}
