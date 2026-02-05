@extends('layouts.app')

@section('title', 'Dokter')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Dokter</h3>
            <a href="{{ route('dokter.create') }}" class="btn btn-primary">Tambah</a>
        </div>

        <div class="col-12 mt-3">
            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Nama</th>
                            <th>Spesialis</th>
                            <th>SIP</th>
                            <th>Telepon</th>
                            <th>Waktu</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($items as $item)
                            <tr>
                                <td>{{ $item->name }}</td>
                                <td>{{ $item->spesialis?->name }}</td>
                                <td>{{ $item->sip ?? '-' }}</td>
                                <td>{{ $item->phone ?? '-' }}</td>
                                <td>{{ $item->created_at }}</td>
                                <td>
                                    <a href="{{ route('dokter.edit', $item) }}" class="btn btn-sm btn-warning">Edit</a>
                                    <form action="{{ route('dokter.destroy', $item) }}" method="POST" class="d-inline">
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
