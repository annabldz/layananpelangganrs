@extends('layouts.app')

@section('title', 'Levels - Trash')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Levels - Trash</h3>
            <a href="{{ route('levels.index') }}" class="btn btn-secondary">Kembali</a>
        </div>

        <div class="col-12 mt-3">
            @if($errors->has('level'))
                <div class="alert alert-danger">{{ $errors->first('level') }}</div>
            @endif

            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Nama</th>
                            <th>Slug</th>
                            <th>Deskripsi</th>
                            <th>Dihapus Pada</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($items as $item)
                            <tr>
                                <td>{{ $item->name }}</td>
                                <td>{{ $item->slug }}</td>
                                <td>{{ $item->description ?? '-' }}</td>
                                <td>{{ $item->deleted_at }}</td>
                                <td>
                                    <form action="{{ route('levels.restore', $item->id) }}" method="POST" class="d-inline">
                                        @csrf
                                        <button type="submit" class="btn btn-sm btn-success" onclick="return confirm('Restore level?')">Restore</button>
                                    </form>
                                    <form action="{{ route('levels.force-delete', $item->id) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Hapus permanen level?')">Hapus Permanen</button>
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
