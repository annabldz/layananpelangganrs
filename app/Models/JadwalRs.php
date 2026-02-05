<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class JadwalRs extends Model
{
    use HasFactory;

    protected $table = 'jadwal_rs';

    protected $fillable = [
        'day_of_week',
        'open_time',
        'close_time',
        'note',
        'is_active',
    ];

    protected $casts = [
        'is_active' => 'boolean',
    ];
}
