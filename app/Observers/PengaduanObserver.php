<?php

namespace App\Observers;

use App\Models\Pengaduan;
use App\Models\PengaduanLog;
use Illuminate\Support\Str;

class PengaduanObserver
{
    public function creating(Pengaduan $pengaduan): void
    {
        if (empty($pengaduan->kode)) {
            $pengaduan->kode = 'PGD-'.now()->format('YmdHis').'-'.Str::upper(Str::random(4));
        }

        if (empty($pengaduan->status)) {
            $pengaduan->status = Pengaduan::STATUS_MENUNGGU;
        }
    }

    public function created(Pengaduan $pengaduan): void
    {
        PengaduanLog::query()->create([
            'pengaduan_id' => $pengaduan->id,
            'user_id' => auth()->id(),
            'from_status' => null,
            'to_status' => $pengaduan->status,
            'note' => 'Pengaduan dibuat',
        ]);
    }

    public function updated(Pengaduan $pengaduan): void
    {
        if (! $pengaduan->wasChanged('status')) {
            return;
        }

        PengaduanLog::query()->create([
            'pengaduan_id' => $pengaduan->id,
            'user_id' => auth()->id(),
            'from_status' => $pengaduan->getOriginal('status'),
            'to_status' => $pengaduan->status,
            'note' => 'Perubahan status',
        ]);
    }
}
