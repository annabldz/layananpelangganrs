<?php

namespace App\Providers;

use App\Models\Pengaduan;
use App\Models\User;
use App\Observers\PengaduanObserver;
use App\Policies\PengaduanPolicy;
use App\Models\Menu;
use Illuminate\Support\ServiceProvider;
use Illuminate\Support\Facades\Gate;
use Illuminate\Pagination\Paginator;
use Illuminate\Support\Facades\View;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    /**
     * Bootstrap any application services.
     */
    public function boot(): void
    {
        Paginator::useBootstrapFive();

        View::composer('layouts.app', function ($view) {
            $user = auth()->user();

            if (! $user) {
                $view->with('navMenus', []);
                return;
            }

            $menusQuery = Menu::query()
                ->where('is_active', true)
                ->orderBy('sort_order')
                ->orderBy('name');

            $levelSlug = optional($user->level)->slug;

            if ($levelSlug !== 'superadmin') {
                $menusQuery
                    ->whereHas('levels', function ($q) use ($user) {
                        $q->where('levels.id', $user->level_id)
                            ->where('menu_level.can_view', true);
                    });
            }

            $allowed = $menusQuery->get();

            $allActive = Menu::query()
                ->where('is_active', true)
                ->orderBy('sort_order')
                ->orderBy('name')
                ->get();

            $allowedIds = $allowed->pluck('id')->all();
            $requiredIds = $allowedIds;

            foreach ($allowed as $menu) {
                $parentId = $menu->parent_id;
                while ($parentId) {
                    $requiredIds[] = $parentId;
                    $parentId = $allActive->firstWhere('id', $parentId)?->parent_id;
                }
            }

            $requiredIds = array_values(array_unique($requiredIds));
            $menus = $allActive->whereIn('id', $requiredIds)->values();

            $byParent = $menus->groupBy(function ($menu) {
                return $menu->parent_id ?? 0;
            });

            $buildTree = function ($parentId) use (&$buildTree, $byParent) {
                return $byParent->get($parentId, collect())
                    ->map(function ($menu) use (&$buildTree) {
                        return [
                            'menu' => $menu,
                            'children' => $buildTree($menu->id),
                        ];
                    })
                    ->values()
                    ->all();
            };

            $navMenus = $buildTree(0);

            $view->with('navMenus', $navMenus);
        });

        Gate::define('superadmin', function (User $user): bool {
            return optional($user->level)->slug === 'superadmin';
        });

        Gate::define('admin', function (User $user): bool {
            return in_array(optional($user->level)->slug, ['superadmin', 'admin'], true);
        });

        Gate::define('pasien', function (User $user): bool {
            return optional($user->level)->slug === 'pasien';
        });

        Gate::policy(Pengaduan::class, PengaduanPolicy::class);

        Pengaduan::observe(PengaduanObserver::class);
    }
}
