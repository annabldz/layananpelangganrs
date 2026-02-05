@extends('layouts.app')

@section('title', 'Log Activity')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12">
            <h3>Log Activity</h3>
        </div>

        <div class="col-12 mt-3">
            <form method="GET" action="{{ route('activity-logs.index') }}" class="row g-2">
                <div class="col-md-4">
                    <input type="text" name="q" value="{{ request('q') }}" class="form-control" placeholder="Cari action/url/ip">
                </div>
                <div class="col-md-4">
                    <input type="text" name="user" value="{{ request('user') }}" class="form-control" placeholder="Cari user (nama/email)">
                </div>
                <div class="col-md-2">
                    <select name="method" class="form-control">
                        <option value="">Method</option>
                        @foreach(['POST','PUT','PATCH','DELETE'] as $m)
                            <option value="{{ $m }}" {{ request('method') === $m ? 'selected' : '' }}>{{ $m }}</option>
                        @endforeach
                    </select>
                </div>
                <div class="col-md-2 d-flex gap-2">
                    <button type="submit" class="btn btn-primary">Filter</button>
                    <a href="{{ route('activity-logs.index') }}" class="btn btn-secondary">Reset</a>
                </div>
            </form>
        </div>

        <div class="col-12 mt-3">
            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>Waktu</th>
                            <th>User</th>
                            <th>Aksi</th>
                            <th>Method</th>
                            <th>URL</th>
                            <th>IP</th>
                            <th>Detail</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach($logs as $log)
                            <tr>
                                <td>{{ $log->created_at }}</td>
                                <td>{{ $log->user?->name ?? '-' }}</td>
                                <td>{{ $log->action }}</td>
                                <td>{{ $log->method }}</td>
                                <td style="max-width: 280px; word-break: break-word">{{ $log->url }}</td>
                                <td>{{ $log->ip_address }}</td>
                                <td>
                                    <a href="{{ route('activity-logs.show', $log) }}" class="btn btn-sm btn-primary">Detail</a>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>

            {{ $logs->appends(request()->query())->links() }}
        </div>
    </div>
</div>
@endsection
