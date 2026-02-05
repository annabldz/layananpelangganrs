@extends('layouts.app')

@section('title', 'Menus')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Menus</h3>
            <a href="{{ route('menus.create') }}" class="btn btn-primary">Tambah</a>
        </div>

        <div class="col-12 mt-3">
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
                                <td>
                                    <a href="{{ route('menus.edit', $item) }}" class="btn btn-sm btn-warning">Edit</a>
                                    <form action="{{ route('menus.destroy', $item) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('DELETE')
                                        <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Hapus menu?')">Hapus</button>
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
