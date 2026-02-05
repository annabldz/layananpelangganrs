<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Dokter extends Model
{
    use HasFactory;

    protected $table = 'dokter';

    protected $fillable = [
        'spesialis_id',
        'name',
        'sip',
        'phone',
        'photo_path',
    ];

    public function spesialis(): BelongsTo
    {
        return $this->belongsTo(Spesialis::class, 'spesialis_id');
    }

    public function jadwalDokter(): HasMany
    {
        return $this->hasMany(JadwalDokter::class, 'dokter_id');
    }

    public function pengaduan(): HasMany
    {
        return $this->hasMany(Pengaduan::class, 'dokter_id');
    }

    public function apresiasi(): HasMany
    {
        return $this->hasMany(ApresiasiDokter::class, 'dokter_id');
    }
}
