@extends('layouts.app')

@section('title', 'Beri Apresiasi Dokter')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12">
            <h3>Beri Apresiasi Dokter</h3>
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

            <form method="POST" action="{{ route('apresiasi-dokter.store') }}">
                @csrf

                <div class="mb-3">
                    <label class="form-label">Dokter</label>
                    <select name="dokter_id" class="form-control" required>
                        <option value="">Pilih Dokter</option>
                        @foreach($dokter as $d)
                            <option value="{{ $d->id }}" {{ old('dokter_id') == $d->id ? 'selected' : '' }}>{{ $d->name }}</option>
                        @endforeach
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Rating (1-5)</label>
                    <select name="rating" class="form-control" required>
                        @for($i=1; $i<=5; $i++)
                            <option value="{{ $i }}" {{ (int)old('rating', 5) === $i ? 'selected' : '' }}>{{ $i }}</option>
                        @endfor
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Komentar (opsional)</label>
                    <textarea name="comment" class="form-control" rows="4">{{ old('comment') }}</textarea>
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary">Simpan</button>
                    <a href="{{ route('apresiasi-dokter.index') }}" class="btn btn-secondary">Kembali</a>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
