<?php

namespace Database\Seeders;

use App\Models\Level;
use Illuminate\Database\Seeder;

class LevelSeeder extends Seeder
{
    public function run(): void
    {
        $superadmin = Level::query()->updateOrCreate(
            ['slug' => 'superadmin'],
            ['name' => 'Superadmin', 'description' => 'Akses penuh']
        );

        $admin = Level::query()->updateOrCreate(
            ['slug' => 'admin'],
            ['name' => 'Admin', 'description' => 'Mengelola master data dan pengaduan']
        );

        $pasien = Level::query()->updateOrCreate(
            ['slug' => 'pasien'],
            ['name' => 'Pasien', 'description' => 'Membuat dan melihat pengaduan sendiri serta apresiasi dokter']
        );
    }
}
