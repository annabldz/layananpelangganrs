<?php

namespace App\Http\Controllers;

use App\Models\ActivityLog;
use Illuminate\Http\Request;

class ActivityLogController extends Controller
{
    public function index(Request $request)
    {
        $user = $request->user();
        $levelSlug = optional($user->level)->slug;
        $isAdmin = in_array($levelSlug, ['superadmin', 'admin'], true);
        $isOnlyAdmin = ($levelSlug === 'admin');

        $method = $request->query('method');
        $q = $request->query('q');
        $userQ = $request->query('user');

        $logs = ActivityLog::query()
            ->with('user')
            ->when(! $isAdmin, function ($query) use ($user) {
                $query->where('user_id', $user->id);
            })
            ->when($isOnlyAdmin, function ($query) {
                $query->where(function ($q) {
                    $q->whereNull('user_id')
                        ->orWhereHas('user.level', function ($lq) {
                            $lq->where('slug', '!=', 'superadmin');
                        });
                });
            })
            ->when($method, function ($query) use ($method) {
                $query->where('method', strtoupper($method));
            })
            ->when($q, function ($query) use ($q) {
                $query->where(function ($sub) use ($q) {
                    $sub->where('action', 'like', '%'.$q.'%')
                        ->orWhere('url', 'like', '%'.$q.'%')
                        ->orWhere('ip_address', 'like', '%'.$q.'%');
                });
            })
            ->when($userQ, function ($query) use ($userQ) {
                $query->whereHas('user', function ($uq) use ($userQ) {
                    $uq->where('name', 'like', '%'.$userQ.'%')
                        ->orWhere('email', 'like', '%'.$userQ.'%');
                });
            })
            ->latest()
            ->paginate(20);

        $logs->appends($request->query());

        return view('activity-logs.index', compact('logs'));
    }

    public function show(ActivityLog $activity_log)
    {
        $user = request()->user();
        $levelSlug = optional($user->level)->slug;
        $isAdmin = in_array($levelSlug, ['superadmin', 'admin'], true);
        $isOnlyAdmin = ($levelSlug === 'admin');

        if ($isOnlyAdmin && $activity_log->user && optional($activity_log->user->level)->slug === 'superadmin') {
            abort(404);
        }

        if (! $isAdmin && $activity_log->user_id !== $user->id) {
            abort(403);
        }

        $log = $activity_log->load('user');

        return view('activity-logs.show', compact('log'));
    }
}
