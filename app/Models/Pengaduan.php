<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Pengaduan extends Model
{
    use HasFactory;

    protected $table = 'pengaduan';

    public const STATUS_MENUNGGU = 'Menunggu diproses';
    public const STATUS_DITERIMA = 'Laporan diterima';
    public const STATUS_DIPROSES = 'Laporan sedang diproses';
    public const STATUS_SELESAI = 'Laporan selesai';
    public const STATUS_DITOLAK = 'Laporan ditolak';

    protected $fillable = [
        'kode',
        'user_id',
        'kategori_pengaduan_id',
        'dokter_id',
        'handled_by',
        'judul',
        'deskripsi',
        'status',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }

    public function kategori(): BelongsTo
    {
        return $this->belongsTo(KategoriPengaduan::class, 'kategori_pengaduan_id');
    }

    public function dokter(): BelongsTo
    {
        return $this->belongsTo(Dokter::class, 'dokter_id');
    }

    public function handler(): BelongsTo
    {
        return $this->belongsTo(User::class, 'handled_by');
    }

    public function logs(): HasMany
    {
        return $this->hasMany(PengaduanLog::class, 'pengaduan_id');
    }

    public function apresiasi(): HasMany
    {
        return $this->hasMany(ApresiasiDokter::class, 'pengaduan_id');
    }
}
