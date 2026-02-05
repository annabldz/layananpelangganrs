@extends('layouts.app')

@section('title', 'Menus - Trash')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Menus - Trash</h3>
            <a href="{{ route('menus.index') }}" class="btn btn-secondary">Kembali</a>
        </div>

        <div class="col-12 mt-3">
            @if($errors->has('menu'))
                <div class="alert alert-danger">{{ $errors->first('menu') }}</div>
            @endif

            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Nama</th>
                            <th>Slug</th>
                            <th>Parent</th>
                            <th>Route</th>
                            <th>Icon</th>
                            <th>Urutan</th>
                            <th>Aktif</th>
                            <th>Dihapus Pada</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($items as $item)
                            <tr>
                                <td>{{ $item->name }}</td>
                                <td>{{ $item->slug }}</td>
                                <td>{{ $item->parent?->name ?? '-' }}</td>
                                <td>{{ $item->route_name ?? '-' }}</td>
                                <td>{{ $item->icon ?? '-' }}</td>
                                <td>{{ $item->sort_order }}</td>
                                <td>{{ $item->is_active ? 'Ya' : 'Tidak' }}</td>
                                <td>{{ $item->deleted_at }}</td>
                                <td>
                                    <form action="{{ route('menus.restore', $item->id) }}" method="POST" class="d-inline">
                                        @csrf
                                        <button type="submit" class="btn btn-sm btn-success" onclick="return confirm('Restore menu?')">Restore</button>
                                    </form>
                                    <form action="{{ route('menus.force-delete', $item->id) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Hapus permanen menu?')">Hapus Permanen</button>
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
