@extends('layouts.app')

@section('title', 'Apresiasi Dokter')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Apresiasi Dokter</h3>
            @can('pasien')
                <a href="{{ route('apresiasi-dokter.create') }}" class="btn btn-primary">Beri Apresiasi</a>
            @endcan
        </div>

        <div class="col-12 mt-3">
            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Waktu</th>
                            <th>Dokter</th>
                            <th>Rating</th>
                            <th>Komentar</th>
                            @can('admin')
                                <th>Pasien</th>
                            @endcan
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($items as $item)
                            <tr>
                                <td>{{ $item->created_at }}</td>
                                <td>{{ $item->dokter?->name }}</td>
                                <td>{{ $item->rating }}</td>
                                <td>{{ $item->comment ?? '-' }}</td>
                                @can('admin')
                                    <td>{{ $item->user?->name ?? '-' }}</td>
                                @endcan
                                <td>
                                    <form action="{{ route('apresiasi-dokter.destroy', $item) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Hapus apresiasi?')">Hapus</button>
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
