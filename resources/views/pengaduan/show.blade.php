@extends('layouts.app')

@section('title', 'Detail Pengaduan')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Detail Pengaduan</h3>
            <a href="{{ route('pengaduan.index') }}" class="btn btn-secondary">Kembali</a>
        </div>

        <div class="col-12 mt-3">
            <div class="card">
                <div class="card-body">
                    <div class="row">
                        <div class="col-md-6">
                            <p><strong>Kode:</strong> {{ $pengaduan->kode }}</p>
                            <p><strong>Pasien:</strong> {{ $pengaduan->user?->name }}</p>
                            <p><strong>Kategori:</strong> {{ $pengaduan->kategori?->name }}</p>
                            <p><strong>Dokter:</strong> {{ $pengaduan->dokter?->name ?? '-' }}</p>
                        </div>
                        <div class="col-md-6">
                            <p><strong>Status:</strong>
                                @php
                                    $badge = match($pengaduan->status) {
                                        'Menunggu diproses' => 'bg-secondary',
                                        'Laporan diterima' => 'bg-info',
                                        'Laporan sedang diproses' => 'bg-warning',
                                        'Laporan selesai' => 'bg-success',
                                        'Laporan ditolak' => 'bg-danger',
                                        default => 'bg-secondary',
                                    };
                                @endphp
                                <span class="badge {{ $badge }}">{{ $pengaduan->status }}</span>
                            </p>
                            <p><strong>Ditangani oleh:</strong> {{ $pengaduan->handler?->name ?? '-' }}</p>
                            <p><strong>Waktu:</strong> {{ $pengaduan->created_at }}</p>
                        </div>
                    </div>

                    <hr>
                    <p><strong>Judul:</strong> {{ $pengaduan->judul }}</p>
                    <p><strong>Deskripsi:</strong><br>{{ $pengaduan->deskripsi }}</p>

                    @can('admin')
                        <hr>
                        <div id="aksi-admin">
                            <h5>Aksi Admin</h5>

                            @if ($errors->has('bukti'))
                                <div class="alert alert-danger">{{ $errors->first('bukti') }}</div>
                            @endif

                            @if($pengaduan->status === \App\Models\Pengaduan::STATUS_MENUNGGU)
                                <div class="d-flex flex-wrap gap-2">
                                    <form action="{{ route('pengaduan.update-status', $pengaduan) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('PATCH')
                                        <input type="hidden" name="status" value="{{ \App\Models\Pengaduan::STATUS_DITERIMA }}">
                                        <button type="submit" class="btn btn-success" onclick="return confirm('Terima pengaduan ini?')">Terima</button>
                                    </form>
                                    <form action="{{ route('pengaduan.update-status', $pengaduan) }}" method="POST" class="d-inline">
                                        @csrf
                                        @method('PATCH')
                                        <input type="hidden" name="status" value="{{ \App\Models\Pengaduan::STATUS_DITOLAK }}">
                                        <button type="submit" class="btn btn-danger" onclick="return confirm('Tolak pengaduan ini?')">Tolak</button>
                                    </form>
                                </div>
                            @elseif($pengaduan->status === \App\Models\Pengaduan::STATUS_DITERIMA)
                                <form action="{{ route('pengaduan.update-status', $pengaduan) }}" method="POST" class="d-inline">
                                    @csrf
                                    @method('PATCH')
                                    <input type="hidden" name="status" value="{{ \App\Models\Pengaduan::STATUS_DIPROSES }}">
                                    <button type="submit" class="btn btn-primary" onclick="return confirm('Mulai proses pengaduan ini?')">Proses</button>
                                </form>
                            @elseif($pengaduan->status === \App\Models\Pengaduan::STATUS_DIPROSES)
                                <form action="{{ route('pengaduan.update-status', $pengaduan) }}" method="POST" enctype="multipart/form-data" class="mt-2">
                                    @csrf
                                    @method('PATCH')
                                    <input type="hidden" name="status" value="{{ \App\Models\Pengaduan::STATUS_SELESAI }}">

                                    <div class="mb-2">
                                        <label class="form-label">Catatan</label>
                                        <textarea name="note" class="form-control" rows="2">{{ old('note') }}</textarea>
                                    </div>

                                    <div class="mb-2">
                                        <label class="form-label">Bukti (wajib)</label>
                                        <input type="file" name="bukti" class="form-control" required>
                                    </div>

                                    <button type="submit" class="btn btn-success" onclick="return confirm('Tandai pengaduan sebagai selesai?')">Selesai</button>
                                </form>
                            @else
                                <div class="text-muted">Tidak ada aksi lanjutan.</div>
                            @endif
                        </div>
                    @endcan

                    @can('update', $pengaduan)
                        <a href="{{ route('pengaduan.edit', $pengaduan) }}" class="btn btn-warning">Edit</a>
                    @endcan
                </div>
            </div>
        </div>

        <div class="col-12 mt-4">
            <h5>Log Status Pengaduan</h5>
            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Waktu</th>
                            <th>User</th>
                            <th>Dari</th>
                            <th>Ke</th>
                            <th>Catatan</th>
                            <th>Bukti</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($pengaduan->logs as $log)
                            <tr>
                                <td>{{ $log->created_at }}</td>
                                <td>{{ $log->user?->name ?? '-' }}</td>
                                <td>{{ $log->from_status ?? '-' }}</td>
                                <td>{{ $log->to_status }}</td>
                                <td>{{ $log->note }}</td>
                                <td>
                                    @if($log->bukti_path)
                                        <a href="{{ asset('storage/'.$log->bukti_path) }}" target="_blank">Lihat</a>
                                    @else
                                        -
                                    @endif
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
@endsection
