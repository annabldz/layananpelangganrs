@extends('layouts.app')

@section('title', 'Edit Jadwal RS')

@section('content')
@php
    $days = [
        0 => 'Minggu',
        1 => 'Senin',
        2 => 'Selasa',
        3 => 'Rabu',
        4 => 'Kamis',
        5 => 'Jumat',
        6 => 'Sabtu',
    ];
@endphp
<div class="container">
    <div class="row">
        <div class="col-12">
            <h3>Edit Jadwal Rumah Sakit</h3>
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

            <form method="POST" action="{{ route('jadwal-rs.update', $item) }}">
                @csrf
                @method('PUT')

                <div class="mb-3">
                    <label class="form-label">Hari</label>
                    <select name="day_of_week" class="form-control" required>
                        @foreach($days as $k => $v)
                            <option value="{{ $k }}" {{ (string)old('day_of_week', $item->day_of_week) === (string)$k ? 'selected' : '' }}>{{ $v }}</option>
                        @endforeach
                    </select>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Jam Buka</label>
                        <input type="time" name="open_time" class="form-control" value="{{ old('open_time', $item->open_time) }}" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Jam Tutup</label>
                        <input type="time" name="close_time" class="form-control" value="{{ old('close_time', $item->close_time) }}" required>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">Catatan</label>
                    <input type="text" name="note" class="form-control" value="{{ old('note', $item->note) }}">
                </div>

                <div class="form-check mb-3">
                    <input class="form-check-input" type="checkbox" value="1" id="is_active" name="is_active" {{ old('is_active', $item->is_active) ? 'checked' : '' }}>
                    <label class="form-check-label" for="is_active">Aktif</label>
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary">Update</button>
                    <a href="{{ route('jadwal-rs.index') }}" class="btn btn-secondary">Kembali</a>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
