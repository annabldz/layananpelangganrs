@extends('layouts.app')

@section('title', 'Dashboard')

@section('content')
<div class="container mt-4">

    <!-- HEADER -->
    <div class="mb-4">
        <h2>Dashboard Galeri Foto</h2>
        <p>Selamat datang, <strong>{{ auth()->user()->NamaLengkap }}</strong></p>
    </div>

    <!-- STATISTIK -->
    <div class="row">

        <div class="col-md-3">
            <div class="card text-center">
                <div class="card-body">
                    <h5>Total Album</h5>
                    <h3>{{ $totalAlbum ?? 0 }}</h3>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-center">
                <div class="card-body">
                    <h5>Total Foto</h5>
                    <h3>{{ $totalFoto ?? 0 }}</h3>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-center">
                <div class="card-body">
                    <h5>Total Like</h5>
                    <h3>{{ $totalLike ?? 0 }}</h3>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-center">
                <div class="card-body">
                    <h5>Total Komentar</h5>
                    <h3>{{ $totalKomentar ?? 0 }}</h3>
                </div>
            </div>
        </div>

    </div>

    <!-- MENU UTAMA -->
    <div class="row mt-4">

        <div class="col-md-3">
            <div class="card">
                <div class="card-body">
                    <h5>Album</h5>
                    <p>Kelola album foto</p>
                    <a href="{{ route('album.index') }}" class="btn btn-primary btn-sm">Lihat Album</a>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card">
                <div class="card-body">
                    <h5>Tambah Foto</h5>
                    <p>Upload foto ke album</p>
                    <a href="{{ route('foto.create') }}" class="btn btn-success btn-sm">Tambah Foto</a>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card">
                <div class="card-body">
                    <h5>Galeri Saya</h5>
                    <p>Foto yang anda upload</p>
                    <a href="{{ route('foto.index') }}" class="btn btn-info btn-sm">Buka Galeri</a>
                </div>
            </div>
        </div>

        <!-- MENU BARU -->
        <div class="col-md-3">
            <div class="card border-success">
                <div class="card-body">
                    <h5>Galeri Publik</h5>
                    <p>Foto dari pengguna lain</p>
                    <a href="{{ route('foto.public') }}" class="btn btn-outline-success btn-sm">
                        Lihat Foto Publik
                    </a>
                </div>
            </div>
        </div>

    </div>

    <!-- BARIS KEDUA -->
    <div class="row mt-3">
        <div class="col-md-3">
            <div class="card">
                <div class="card-body">
                    <h5>Profil</h5>
                    <p>Data akun anda</p>
                    <a href="{{ route('profile') }}" class="btn btn-secondary btn-sm">Profil</a>
                </div>
            </div>
        </div>
    </div>

    <!-- LOGOUT -->
    <form method="POST" action="{{ route('logout') }}" class="mt-4">
        @csrf
        <button type="submit" class="btn btn-danger">Logout</button>
    </form>

</div>
@endsection
    