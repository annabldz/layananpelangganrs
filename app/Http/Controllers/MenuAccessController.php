<?php

namespace App\Http\Controllers;

use App\Models\Level;
use App\Models\Menu;
use Illuminate\Http\Request;

class MenuAccessController extends Controller
{
    public function __construct()
    {
        $this->middleware(['auth', 'role:superadmin,admin']);
    }

    public function edit(Request $request)
    {
        $levelId = $request->query('level_id');

        $levels = Level::query()->orderBy('name')->get();
        $menus = Menu::query()->orderBy('sort_order')->orderBy('name')->get();

        $selectedLevel = null;
        $permissions = [];

        if ($levelId) {
            $selectedLevel = Level::query()->find($levelId);
            if ($selectedLevel) {
                $permissions = $selectedLevel->menus()
                    ->get()
                    ->mapWithKeys(function (Menu $menu) {
                        return [
                            $menu->id => [
                                'can_view' => (bool) $menu->pivot->can_view,
                                'can_create' => (bool) $menu->pivot->can_create,
                                'can_update' => (bool) $menu->pivot->can_update,
                                'can_delete' => (bool) $menu->pivot->can_delete,
                            ],
                        ];
                    })
                    ->toArray();
            }
        }

        return view('menu-access.edit', compact('levels', 'menus', 'selectedLevel', 'permissions'));
    }

    public function update(Request $request)
    {
        $validated = $request->validate([
            'level_id' => ['required', 'exists:levels,id'],
            'permissions' => ['array'],
        ]);

        $level = Level::query()->findOrFail($validated['level_id']);

        $sync = [];
        $input = $request->input('permissions', []);

        foreach ($input as $menuId => $perm) {
            $sync[$menuId] = [
                'can_view' => isset($perm['can_view']),
                'can_create' => isset($perm['can_create']),
                'can_update' => isset($perm['can_update']),
                'can_delete' => isset($perm['can_delete']),
            ];
        }

        $level->menus()->sync($sync);

        return redirect()->route('menu-access.edit', ['level_id' => $level->id]);
    }
}
