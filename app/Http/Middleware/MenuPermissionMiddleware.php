<?php

namespace App\Http\Middleware;

use App\Models\Menu;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class MenuPermissionMiddleware
{
    /**
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $user = $request->user();

        if (! $user) {
            return $next($request);
        }

        $levelSlug = optional($user->level)->slug;

        if ($levelSlug === 'superadmin') {
            return $next($request);
        }

        $route = $request->route();
        $routeName = $route?->getName();

        if (! $routeName) {
            return $next($request);
        }

        if (in_array($routeName, ['dashboard', 'logout'], true)) {
            return $next($request);
        }

        $base = str_contains($routeName, '.') ? explode('.', $routeName, 2)[0] : $routeName;

        $candidates = array_values(array_unique([
            $routeName,
            $base.'.index',
            $base.'.edit',
        ]));

        $menu = Menu::query()
            ->whereNotNull('route_name')
            ->whereIn('route_name', $candidates)
            ->first();

        if (! $menu) {
            return $next($request);
        }

        $required = $this->requiredPermission($request, $routeName);

        $pivot = $menu->levels()
            ->where('levels.id', $user->level_id)
            ->first()?->pivot;

        if (! $pivot) {
            abort(403);
        }

        if (! (bool) ($pivot->{$required} ?? false)) {
            abort(403);
        }

        return $next($request);
    }

    private function requiredPermission(Request $request, string $routeName): string
    {
        $method = strtoupper($request->method());

        if (str_ends_with($routeName, '.store')) {
            return 'can_create';
        }

        if (str_ends_with($routeName, '.update')) {
            return 'can_update';
        }

        if (str_ends_with($routeName, '.destroy')) {
            return 'can_delete';
        }

        if ($method === 'GET' || $method === 'HEAD') {
            if (str_ends_with($routeName, '.create')) {
                return 'can_create';
            }

            if (str_ends_with($routeName, '.edit')) {
                return 'can_update';
            }

            return 'can_view';
        }

        if ($method === 'POST') {
            return 'can_create';
        }

        if ($method === 'PUT' || $method === 'PATCH') {
            return 'can_update';
        }

        if ($method === 'DELETE') {
            return 'can_delete';
        }

        return 'can_view';
    }
}
