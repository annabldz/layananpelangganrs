@extends('layouts.app')

@section('title', 'Edit Jadwal Dokter')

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
            <h3>Edit Jadwal Dokter</h3>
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

            <form method="POST" action="{{ route('jadwal-dokter.update', $item) }}">
                @csrf
                @method('PUT')

                <div class="mb-3">
                    <label class="form-label">Dokter</label>
                    <select name="dokter_id" class="form-control" required>
                        @foreach($dokter as $d)
                            <option value="{{ $d->id }}" {{ old('dokter_id', $item->dokter_id) == $d->id ? 'selected' : '' }}>{{ $d->name }}</option>
                        @endforeach
                    </select>
                </div>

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
                        <label class="form-label">Jam Mulai</label>
                        <input type="time" name="start_time" class="form-control" value="{{ old('start_time', $item->start_time) }}" required>
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Jam Selesai</label>
                        <input type="time" name="end_time" class="form-control" value="{{ old('end_time', $item->end_time) }}" required>
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">Ruang</label>
                    <input type="text" name="room" class="form-control" value="{{ old('room', $item->room) }}">
                </div>

                <div class="form-check mb-3">
                    <input class="form-check-input" type="checkbox" value="1" id="is_active" name="is_active" {{ old('is_active', $item->is_active) ? 'checked' : '' }}>
                    <label class="form-check-label" for="is_active">Aktif</label>
                </div>

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary">Update</button>
                    <a href="{{ route('jadwal-dokter.index') }}" class="btn btn-secondary">Kembali</a>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection
