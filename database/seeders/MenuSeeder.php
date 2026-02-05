<?php

namespace Database\Seeders;

use App\Models\Menu;
use Illuminate\Database\Seeder;

class MenuSeeder extends Seeder
{
    public function run(): void
    {
        $dashboard = Menu::query()->updateOrCreate(
            ['slug' => 'dashboard'],
            [
                'parent_id' => null,
                'name' => 'Dashboard',
                'route_name' => 'dashboard',
                'icon' => null,
                'sort_order' => 0,
                'is_active' => true,
            ]
        );

        $pengaduan = Menu::query()->updateOrCreate(
            ['slug' => 'pengaduan'],
            [
                'parent_id' => null,
                'name' => 'Pengaduan',
                'route_name' => 'pengaduan.index',
                'icon' => null,
                'sort_order' => 10,
                'is_active' => true,
            ]
        );

        $apresiasi = Menu::query()->updateOrCreate(
            ['slug' => 'apresiasi-dokter'],
            [
                'parent_id' => null,
                'name' => 'Apresiasi Dokter',
                'route_name' => 'apresiasi-dokter.index',
                'icon' => null,
                'sort_order' => 20,
                'is_active' => true,
            ]
        );

        $master = Menu::query()->updateOrCreate(
            ['slug' => 'master-data'],
            [
                'parent_id' => null,
                'name' => 'Master Data',
                'route_name' => null,
                'icon' => null,
                'sort_order' => 30,
                'is_active' => true,
            ]
        );

        $kategori = Menu::query()->updateOrCreate(
            ['slug' => 'kategori-pengaduan'],
            [
                'parent_id' => $master->id,
                'name' => 'Kategori Pengaduan',
                'route_name' => 'kategori-pengaduan.index',
                'icon' => null,
                'sort_order' => 31,
                'is_active' => true,
            ]
        );

        $spesialis = Menu::query()->updateOrCreate(
            ['slug' => 'spesialis'],
            [
                'parent_id' => $master->id,
                'name' => 'Spesialis',
                'route_name' => 'spesialis.index',
                'icon' => null,
                'sort_order' => 32,
                'is_active' => true,
            ]
        );

        $dokter = Menu::query()->updateOrCreate(
            ['slug' => 'dokter'],
            [
                'parent_id' => $master->id,
                'name' => 'Dokter',
                'route_name' => 'dokter.index',
                'icon' => null,
                'sort_order' => 33,
                'is_active' => true,
            ]
        );

        $jadwalDokter = Menu::query()->updateOrCreate(
            ['slug' => 'jadwal-dokter'],
            [
                'parent_id' => $master->id,
                'name' => 'Jadwal Dokter',
                'route_name' => 'jadwal-dokter.index',
                'icon' => null,
                'sort_order' => 34,
                'is_active' => true,
            ]
        );

        $jadwalRs = Menu::query()->updateOrCreate(
            ['slug' => 'jadwal-rs'],
            [
                'parent_id' => $master->id,
                'name' => 'Jadwal RS',
                'route_name' => 'jadwal-rs.index',
                'icon' => null,
                'sort_order' => 35,
                'is_active' => true,
            ]
        );

        $logs = Menu::query()->updateOrCreate(
            ['slug' => 'activity-logs'],
            [
                'parent_id' => null,
                'name' => 'Log Activity',
                'route_name' => 'activity-logs.index',
                'icon' => null,
                'sort_order' => 40,
                'is_active' => true,
            ]
        );

        $security = Menu::query()->updateOrCreate(
            ['slug' => 'security'],
            [
                'parent_id' => null,
                'name' => 'Security',
                'route_name' => null,
                'icon' => null,
                'sort_order' => 50,
                'is_active' => true,
            ]
        );

        $users = Menu::query()->updateOrCreate(
            ['slug' => 'users'],
            [
                'parent_id' => $security->id,
                'name' => 'Users',
                'route_name' => 'users.index',
                'icon' => null,
                'sort_order' => 51,
                'is_active' => true,
            ]
        );

        $levels = Menu::query()->updateOrCreate(
            ['slug' => 'levels'],
            [
                'parent_id' => $security->id,
                'name' => 'Levels',
                'route_name' => 'levels.index',
                'icon' => null,
                'sort_order' => 52,
                'is_active' => true,
            ]
        );

        $menus = Menu::query()->updateOrCreate(
            ['slug' => 'menus'],
            [
                'parent_id' => $security->id,
                'name' => 'Menus',
                'route_name' => 'menus.index',
                'icon' => null,
                'sort_order' => 53,
                'is_active' => true,
            ]
        );

        $access = Menu::query()->updateOrCreate(
            ['slug' => 'menu-access'],
            [
                'parent_id' => $security->id,
                'name' => 'Hak Akses Menu',
                'route_name' => 'menu-access.edit',
                'icon' => null,
                'sort_order' => 54,
                'is_active' => true,
            ]
        );
    }
}
