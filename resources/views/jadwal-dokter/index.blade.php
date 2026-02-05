@extends('layouts.app')

@section('title', 'Jadwal Dokter')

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
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Jadwal Dokter</h3>
            <a href="{{ route('jadwal-dokter.create') }}" class="btn btn-primary">Tambah</a>
        </div>

        <div class="col-12 mt-3">
            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Dokter</th>
                            <th>Hari</th>
                            <th>Jam</th>
                            <th>Ruang</th>
                            <th>Aktif</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($items as $item)
                            <tr>
                                <td>{{ $item->dokter?->name }}</td>
                                <td>{{ $days[$item->day_of_week] ?? $item->day_of_week }}</td>
                                <td>{{ $item->start_time }} - {{ $item->end_time }}</td>
                                <td>{{ $item->room ?? '-' }}</td>
                                <td>{{ $item->is_active ? 'Ya' : 'Tidak' }}</td>
                                <td>
                                    <a href="{{ route('jadwal-dokter.edit', $item) }}" class="btn btn-sm btn-warning">Edit</a>
                                    <form action="{{ route('jadwal-dokter.destroy', $item) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Hapus data?')">Hapus</button>
                                    </form>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>

            {{ $items->links() }}
        </div>
    </div>
</div>
@endsection
