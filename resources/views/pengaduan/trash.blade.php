@extends('layouts.app')

@section('title', 'Pengaduan - Trash')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Pengaduan - Trash</h3>
            <a href="{{ route('pengaduan.index') }}" class="btn btn-secondary">Kembali</a>
        </div>

        <div class="col-12 mt-3">
            @if($errors->has('pengaduan'))
                <div class="alert alert-danger">{{ $errors->first('pengaduan') }}</div>
            @endif

            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Kode</th>
                            <th>Judul</th>
                            <th>Kategori</th>
                            <th>Status</th>
                            <th>Pasien</th>
                            <th>Dihapus Pada</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($pengaduan as $item)
                            <tr>
                                <td>{{ $item->kode }}</td>
                                <td>{{ $item->judul }}</td>
                                <td>{{ $item->kategori?->name }}</td>
                                <td>{{ $item->status }}</td>
                                <td>{{ $item->user?->name }}</td>
                                <td>{{ $item->deleted_at }}</td>
                                <td>
                                    <form action="{{ route('pengaduan.restore', $item->id) }}" method="POST" class="d-inline">
                                        @csrf
                                        <button type="submit" class="btn btn-sm btn-success" onclick="return confirm('Restore pengaduan?')">Restore</button>
                                    </form>
                                    <form action="{{ route('pengaduan.force-delete', $item->id) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Hapus permanen pengaduan?')">Hapus Permanen</button>
                                    </form>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>

            {{ $pengaduan->links() }}
        </div>
    </div>
</div>
@endsection
