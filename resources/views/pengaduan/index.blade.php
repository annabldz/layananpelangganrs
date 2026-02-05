@extends('layouts.app')

@section('title', 'Pengaduan')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Pengaduan</h3>
            <a href="{{ route('pengaduan.create') }}" class="btn btn-primary">Buat Pengaduan</a>
        </div>

        <div class="col-12 mt-3">
            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Kode</th>
                            <th>Judul</th>
                            <th>Kategori</th>
                            <th>Status</th>
                            <th>Waktu</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($pengaduan as $item)
                            <tr>
                                <td>{{ $item->kode }}</td>
                                <td>{{ $item->judul }}</td>
                                <td>{{ $item->kategori?->name }}</td>
                                <td>
                                    @php
                                        $badge = match($item->status) {
                                            'Menunggu diproses' => 'bg-secondary',
                                            'Laporan diterima' => 'bg-info',
                                            'Laporan sedang diproses' => 'bg-warning',
                                            'Laporan selesai' => 'bg-success',
                                            'Laporan ditolak' => 'bg-danger',
                                            default => 'bg-secondary',
                                        };
                                    @endphp
                                    <span class="badge {{ $badge }}">{{ $item->status }}</span>
                                </td>
                                <td>{{ $item->created_at }}</td>
                                <td>
                                    <a href="{{ route('pengaduan.show', $item) }}" class="btn btn-sm btn-info">Detail</a>
                                    @can('update', $item)
                                        <a href="{{ route('pengaduan.edit', $item) }}" class="btn btn-sm btn-warning">Edit</a>
                                    @endcan

                                    @can('admin')
                                        @if($item->status === \App\Models\Pengaduan::STATUS_MENUNGGU)
                                            <form action="{{ route('pengaduan.update-status', $item) }}" method="POST" class="d-inline">
                                                @csrf
                                                @method('PATCH')
                                                <input type="hidden" name="status" value="{{ \App\Models\Pengaduan::STATUS_DITERIMA }}">
                                                <button type="submit" class="btn btn-sm btn-success" onclick="return confirm('Terima pengaduan ini?')">Terima</button>
                                            </form>
                                            <form action="{{ route('pengaduan.update-status', $item) }}" method="POST" class="d-inline">
                                                @csrf
                                                @method('PATCH')
                                                <input type="hidden" name="status" value="{{ \App\Models\Pengaduan::STATUS_DITOLAK }}">
                                                <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Tolak pengaduan ini?')">Tolak</button>
                                            </form>
                                        @elseif($item->status === \App\Models\Pengaduan::STATUS_DITERIMA)
                                            <form action="{{ route('pengaduan.update-status', $item) }}" method="POST" class="d-inline">
                                                @csrf
                                                @method('PATCH')
                                                <input type="hidden" name="status" value="{{ \App\Models\Pengaduan::STATUS_DIPROSES }}">
                                                <button type="submit" class="btn btn-sm btn-primary" onclick="return confirm('Mulai proses pengaduan ini?')">Proses</button>
                                            </form>
                                        @elseif($item->status === \App\Models\Pengaduan::STATUS_DIPROSES)
                                            <a href="{{ route('pengaduan.show', $item) }}#aksi-admin" class="btn btn-sm btn-success">Selesai</a>
                                        @endif
                                    @endcan

                                    @can('delete', $item)
                                        <form action="{{ route('pengaduan.destroy', $item) }}" method="POST" class="d-inline">
                                            @csrf
                                            @method('DELETE')
                                            <button type="submit" class="btn btn-sm btn-danger" onclick="return confirm('Hapus pengaduan?')">Hapus</button>
                                        </form>
                                    @endcan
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
