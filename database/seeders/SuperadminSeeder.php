<?php

namespace Database\Seeders;

use App\Models\Level;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class SuperadminSeeder extends Seeder
{
    public function run(): void
    {
        $levelId = Level::query()->where('slug', 'superadmin')->value('id');

        if ($levelId === null) {
            $levelId = Level::query()->create([
                'name' => 'Superadmin',
                'slug' => 'superadmin',
                'description' => 'Akses penuh',
            ])->id;
        }

        User::query()->updateOrCreate(
            ['email' => 'superadmin@rs.test'],
            [
                'name' => 'Superadmin',
                'level_id' => $levelId,
                'password' => Hash::make('password'),
            ]
        );
    }
}
