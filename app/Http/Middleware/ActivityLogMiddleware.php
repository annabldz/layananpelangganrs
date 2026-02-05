<?php

namespace App\Http\Middleware;

use App\Models\ActivityLog;
use App\Models\Menu;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class ActivityLogMiddleware
{
    /**
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $response = $next($request);

        if (! $request->user()) {
            return $response;
        }

        $route = $request->route();
        $routeName = $route?->getName();

        if ($routeName !== null && in_array($routeName, [
            'login', 'login.post',
            'register', 'register.post',
            'logout',
        ], true)) {
            return $response;
        }

        if ($routeName !== null && str_starts_with($routeName, 'activity-logs.')) {
            return $response;
        }

        if (strtoupper($request->method()) === 'GET') {
            if (! $this->isMenuRoute($routeName)) {
                return $response;
            }
        }

        $payload = strtoupper($request->method()) === 'GET'
            ? $request->query()
            : $request->except(['password', 'password_confirmation']);

        if ($request->files->count() > 0) {
            $payload = [
                'inputs' => $payload,
                'files' => array_keys($request->allFiles()),
            ];
        }

        ActivityLog::query()->create([
            'user_id' => $request->user()->id,
            'action' => $routeName ?? ($request->method().' '.$request->path()),
            'description' => null,
            'method' => $request->method(),
            'url' => $request->fullUrl(),
            'ip_address' => $request->ip(),
            'user_agent' => $request->userAgent(),
            'payload' => $payload,
        ]);

        return $response;
    }

    private function isMenuRoute(?string $routeName): bool
    {
        if (! $routeName) {
            return false;
        }

        static $cache = [];

        if (array_key_exists($routeName, $cache)) {
            return $cache[$routeName];
        }

        $base = str_contains($routeName, '.') ? explode('.', $routeName, 2)[0] : $routeName;
        $candidates = array_values(array_unique([
            $routeName,
            $base.'.index',
            $base.'.edit',
        ]));

        $exists = Menu::query()
            ->whereNotNull('route_name')
            ->whereIn('route_name', $candidates)
            ->exists();

        $cache[$routeName] = $exists;

        return $exists;
    }
}
