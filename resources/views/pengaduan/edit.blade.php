@extends('layouts.app')

@section('title', 'Edit Pengaduan')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12">
            <h3>Edit Pengaduan</h3>
        </div>

        <div class="col-12">
            @if ($errors->any())
                <div class="alert alert-danger">
                    <ul class="mb-0">
                        @foreach ($errors->all() as $error)
                            <li>{{ $error }}</li>
                        @endforeach
                    </ul>
                </div>
            @endif

            <form method="POST" action="{{ route('pengaduan.update', $pengaduan) }}" enctype="multipart/form-data">
                @csrf
                @method('PUT')

                <div class="mb-3">
                    <label class="form-label">Kategori</label>
                    <select name="kategori_pengaduan_id" id="kategori_pengaduan_id" class="form-control" required>
                        @foreach($kategori as $k)
                            <option value="{{ $k->id }}" data-slug="{{ $k->slug }}" {{ old('kategori_pengaduan_id', $pengaduan->kategori_pengaduan_id) == $k->id ? 'selected' : '' }}>{{ $k->name }}</option>
                        @endforeach
                    </select>
                </div>

                <div class="mb-3" id="dokter_field" style="display:none">
                    <label class="form-label" id="dokter_label">Dokter</label>
                    <select name="dokter_id" id="dokter_id" class="form-control">
                        <option value="">-</option>
                        @foreach($dokter as $d)
                            <option value="{{ $d->id }}" {{ old('dokter_id', $pengaduan->dokter_id) == $d->id ? 'selected' : '' }}>{{ $d->name }}</option>
                        @endforeach
                    </select>
                </div>

                <div class="mb-3">
                    <label class="form-label">Judul</label>
                    <input type="text" name="judul" class="form-control" value="{{ old('judul', $pengaduan->judul) }}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Deskripsi</label>
                    <textarea name="deskripsi" class="form-control" rows="5" required>{{ old('deskripsi', $pengaduan->deskripsi) }}</textarea>
                </div>

                @can('admin')
                    <div class="mb-3">
                        <label class="form-label">Status</label>
                        <select name="status" class="form-control">
                            @foreach($statuses as $st)
                                <option value="{{ $st }}" {{ old('status', $pengaduan->status) === $st ? 'selected' : '' }}>{{ $st }}</option>
                            @endforeach
                        </select>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Catatan Proses</label>
                        <textarea name="note" class="form-control" rows="3">{{ old('note') }}</textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Bukti (jpg/png/pdf)</label>
                        <input type="file" name="bukti" class="form-control">
                    </div>
                @endcan

                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-primary">Update</button>
                    <a href="{{ route('pengaduan.show', $pengaduan) }}" class="btn btn-secondary">Kembali</a>
                </div>
            </form>
        </div>
    </div>
</div>
@endsection

@push('scripts')
<script>
    (function () {
        const kategoriSelect = document.getElementById('kategori_pengaduan_id');
        const dokterField = document.getElementById('dokter_field');
        const dokterSelect = document.getElementById('dokter_id');
        const dokterLabel = document.getElementById('dokter_label');

        function updateDokterField() {
            const opt = kategoriSelect.options[kategoriSelect.selectedIndex];
            const slug = opt ? opt.getAttribute('data-slug') : null;
            const isDokter = slug === 'dokter';

            dokterField.style.display = isDokter ? '' : 'none';
            dokterSelect.required = isDokter;
            dokterLabel.textContent = isDokter ? 'Dokter' : 'Dokter (opsional)';

            if (!isDokter) {
                dokterSelect.value = '';
            }
        }

        if (kategoriSelect) {
            kategoriSelect.addEventListener('change', updateDokterField);
            updateDokterField();
        }
    })();
</script>
@endpush
