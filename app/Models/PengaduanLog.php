<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class PengaduanLog extends Model
{
    use HasFactory;

    protected $table = 'pengaduan_logs';

    protected $fillable = [
        'pengaduan_id',
        'user_id',
        'from_status',
        'to_status',
        'note',
        'bukti_path',
    ];

    public function pengaduan(): BelongsTo
    {
        return $this->belongsTo(Pengaduan::class, 'pengaduan_id');
    }

    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class, 'user_id');
    }
}
