<?php

namespace Database\Seeders;

use App\Models\Level;
use App\Models\Menu;
use Illuminate\Database\Seeder;

class MenuLevelSeeder extends Seeder
{
    public function run(): void
    {
        $superadmin = Level::query()->where('slug', 'superadmin')->first();
        $admin = Level::query()->where('slug', 'admin')->first();
        $pasien = Level::query()->where('slug', 'pasien')->first();

        if (! $superadmin || ! $admin || ! $pasien) {
            return;
        }

        $menus = Menu::query()->get();

        $superSync = [];
        $adminSync = [];
        $pasienSync = [];

        foreach ($menus as $menu) {
            $superSync[$menu->id] = [
                'can_view' => true,
                'can_create' => true,
                'can_update' => true,
                'can_delete' => true,
            ];

            $adminAllowed = in_array($menu->slug, [
                'dashboard',
                'pengaduan',
                'apresiasi-dokter',
                'master-data',
                'kategori-pengaduan',
                'spesialis',
                'dokter',
                'jadwal-dokter',
                'jadwal-rs',
                'activity-logs',
                'menu-access',
            ], true);

            if ($adminAllowed) {
                $adminSync[$menu->id] = [
                    'can_view' => true,
                    'can_create' => true,
                    'can_update' => true,
                    'can_delete' => $menu->slug !== 'activity-logs',
                ];
            }

            $pasienAllowed = in_array($menu->slug, [
                'dashboard',
                'pengaduan',
                'apresiasi-dokter',
                'activity-logs',
            ], true);

            if ($pasienAllowed) {
                $pasienSync[$menu->id] = [
                    'can_view' => true,
                    'can_create' => $menu->slug !== 'activity-logs',
                    'can_update' => $menu->slug !== 'activity-logs',
                    'can_delete' => $menu->slug !== 'activity-logs',
                ];
            }
        }

        $superadmin->menus()->syncWithoutDetaching($superSync);
        $admin->menus()->syncWithoutDetaching($adminSync);
        $pasien->menus()->syncWithoutDetaching($pasienSync);
    }
}
