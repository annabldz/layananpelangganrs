<?php

namespace App\Http\Controllers;

use App\Models\ApresiasiDokter;
use App\Models\Level;
use App\Models\Menu;
use App\Models\Pengaduan;
use App\Models\User;
use Illuminate\Http\Request;

class DashboardController extends Controller
{
    public function index(Request $request)
    {
        $user = $request->user();
        $levelSlug = optional($user->level)->slug;

        $isAdmin = in_array($levelSlug, ['superadmin', 'admin'], true);
        $isSuperadmin = $levelSlug === 'superadmin';

        $pengaduanQuery = Pengaduan::query();
        $apresiasiQuery = ApresiasiDokter::query();

        if (! $isAdmin) {
            $pengaduanQuery->where('user_id', $user->id);
            $apresiasiQuery->where('user_id', $user->id);
        }

        $pengaduanStatusCounts = [
            Pengaduan::STATUS_MENUNGGU => (clone $pengaduanQuery)->where('status', Pengaduan::STATUS_MENUNGGU)->count(),
            Pengaduan::STATUS_DITERIMA => (clone $pengaduanQuery)->where('status', Pengaduan::STATUS_DITERIMA)->count(),
            Pengaduan::STATUS_DIPROSES => (clone $pengaduanQuery)->where('status', Pengaduan::STATUS_DIPROSES)->count(),
            Pengaduan::STATUS_SELESAI => (clone $pengaduanQuery)->where('status', Pengaduan::STATUS_SELESAI)->count(),
        ];

        $stats = [
            'pengaduan_total' => (clone $pengaduanQuery)->count(),
            'apresiasi_total' => (clone $apresiasiQuery)->count(),
        ];

        if ($isSuperadmin) {
            $stats['users_total'] = User::query()->count();
            $stats['levels_total'] = Level::query()->count();
            $stats['menus_total'] = Menu::query()->count();
        }

        return view('dashboard', compact('stats', 'pengaduanStatusCounts', 'levelSlug'));
    }
}
