@extends('layouts.app')

@section('title', 'Apresiasi Dokter - Trash')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Apresiasi Dokter - Trash</h3>
            <a href="{{ route('apresiasi-dokter.index') }}" class="btn btn-secondary">Kembali</a>
        </div>

        <div class="col-12 mt-3">
            @if($errors->has('apresiasi'))
                <div class="alert alert-danger">{{ $errors->first('apresiasi') }}</div>
            @endif

            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Waktu</th>
                            <th>Dokter</th>
                            <th>Rating</th>
                            <th>Komentar</th>
                            <th>Pasien</th>
                            <th>Dihapus Pada</th>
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
                                <td>{{ $item->user?->name ?? '-' }}</td>
                                <td>{{ $item->deleted_at }}</td>
                                <td>
                                    <form action="{{ route('apresiasi-dokter.restore', $item->id) }}" method="POST" class="d-inline">
                                        @csrf
                                        <button type="submit" class="btn btn-sm btn-success" onclick="return confirm('Restore apresiasi?')">Restore</button>
                                    </form>
                                    <form action="{{ route('apresiasi-dokter.force-delete', $item->id) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Hapus permanen apresiasi?')">Hapus Permanen</button>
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
