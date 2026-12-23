<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    public function showLogin()
    {
        if (session()->has('user')) {
            return redirect()->route('dashboard');
        }

        return view('auth.login');
    }

    public function login(Request $request)
    {
        $request->validate([
            'username' => 'required|string',
            'password' => 'required|string',
        ]);

        $users = DB::select(
            'SELECT u.iduser, u.username, u.password, u.idrole, r.nama_role
             FROM `user` u
             JOIN role r ON r.idrole = u.idrole
             WHERE u.username = ?
             LIMIT 1',
            [$request->username]
        );

        if (empty($users) || !Hash::check($request->password, $users[0]->password)) {
            return back()->withInput()->with('error', 'Username atau password salah.');
        }

        session([
            'user' => [
                'iduser'    => $users[0]->iduser,
                'username'  => $users[0]->username,
                'idrole'    => $users[0]->idrole,
                'nama_role' => $users[0]->nama_role,
            ]
        ]);

        return redirect()->route('dashboard')->with('success', 'Selamat datang, ' . $users[0]->username . '!');
    }

    public function logout()
    {
        session()->forget('user');
        session()->invalidate();
        session()->regenerateToken();

        return redirect()->route('login')->with('success', 'Berhasil keluar dari sistem.');
    }
}
