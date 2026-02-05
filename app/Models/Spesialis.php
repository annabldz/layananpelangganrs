<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Spesialis extends Model
{
    use HasFactory;

    protected $table = 'spesialis';

    protected $fillable = [
        'name',
        'slug',
    ];

    public function dokter(): HasMany
    {
        return $this->hasMany(Dokter::class, 'spesialis_id');
    }
}
