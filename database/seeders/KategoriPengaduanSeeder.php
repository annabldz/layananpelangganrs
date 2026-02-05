<?php

namespace Database\Seeders;

use App\Models\KategoriPengaduan;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class KategoriPengaduanSeeder extends Seeder
{
    public function run(): void
    {
        $items = [
            'Dokter',
            'Perawat',
            'Fasilitas',
            'Kebersihan',
            'Administrasi',
        ];

        foreach ($items as $name) {
            $model = KategoriPengaduan::query()->updateOrCreate(
                ['slug' => Str::slug($name)],
                ['name' => $name]
            );
        }
    }
}
