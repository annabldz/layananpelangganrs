<?php

namespace App\Policies;

use App\Models\Pengaduan;
use App\Models\User;

class PengaduanPolicy
{
    public function viewAny(User $user): bool
    {
        return in_array(optional($user->level)->slug, ['superadmin', 'admin', 'pasien'], true);
    }

    public function view(User $user, Pengaduan $pengaduan): bool
    {
        if (in_array(optional($user->level)->slug, ['superadmin', 'admin'], true)) {
            return true;
        }

        return $pengaduan->user_id === $user->id;
    }

    public function create(User $user): bool
    {
        return in_array(optional($user->level)->slug, ['superadmin', 'admin', 'pasien'], true);
    }

    public function update(User $user, Pengaduan $pengaduan): bool
    {
        if (in_array(optional($user->level)->slug, ['superadmin', 'admin'], true)) {
            return true;
        }

        return $pengaduan->user_id === $user->id && $pengaduan->status === Pengaduan::STATUS_MENUNGGU;
    }

    public function delete(User $user, Pengaduan $pengaduan): bool
    {
        return in_array(optional($user->level)->slug, ['superadmin', 'admin'], true);
    }
}
