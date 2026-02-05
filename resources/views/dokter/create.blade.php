@extends('layouts.app')

@section('title', 'Tambah Dokter')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12">
            <h3>Tambah Dokter</h3>
        </div>

        <div class="col-12">
            @if ($errors->any())
                <div class="alert alert-danger">
                    <ul class="mb-0">
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif

            <form method="POST" action="{{ route('dokter.store') }}">
                @csrf

                <div class="mb-3">
                    <label class="form-label">Spesialis</label>
                    <select name="spesialis_id" class="form-control" required>
                        <option value="">Pilih Spesialis</option>
                        @foreach($spesialis as $s)
                            <option value="{{ $s->id }}" {{ old('spesialis_id') == $s->id ? 'selected' : '' }}>{{ $s->name }}</option>
                        @endforeach
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Nama Dokter</label>
                    <input type="text" name="name" class="form-control" value="{{ old('name') }}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">SIP</label>
                    <input type="text" name="sip" class="form-control" value="{{ old('sip') }}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Telepon</label>
                    <input type="text" name="phone" class="form-control" value="{{ old('phone') }}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Photo Path (opsional)</label>
                    <input type="text" name="photo_path" class="form-control" value="{{ old('photo_path') }}">
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary">Simpan</button>
                    <a href="{{ route('dokter.index') }}" class="btn btn-secondary">Kembali</a>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
