@extends('layouts.app')

@section('title', 'Detail Log Activity')

@section('content')
<div class="container">
    <div class="row">
        <div class="col-12 d-flex justify-content-between align-items-center">
            <h3>Detail Log Activity</h3>
            <a href="{{ route('activity-logs.index', request()->query()) }}" class="btn btn-secondary">Kembali</a>
        </div>

        <div class="col-12 mt-3">
            <table class="table table-bordered">
                <tr>
                    <th style="width: 220px">Waktu</th>
                    <td>{{ $log->created_at }}</td>
                </tr>
                <tr>
                    <th>User</th>
                    <td>{{ $log->user?->name ?? '-' }} ({{ $log->user?->email ?? '-' }})</td>
                </tr>
                <tr>
                    <th>Action</th>
                    <td>{{ $log->action }}</td>
                </tr>
                <tr>
                    <th>Method</th>
                    <td>{{ $log->method }}</td>
                </tr>
                <tr>
                    <th>URL</th>
                    <td style="word-break: break-word">{{ $log->url }}</td>
                </tr>
                <tr>
                    <th>IP</th>
                    <td>{{ $log->ip_address }}</td>
                </tr>
                <tr>
                    <th>User Agent</th>
                    <td style="word-break: break-word">{{ $log->user_agent }}</td>
                </tr>
            </table>

            <h5 class="mt-4">Payload</h5>
            <pre class="p-3 border bg-light" style="white-space: pre-wrap;">{{ json_encode($log->payload, JSON_PRETTY_PRINT|JSON_UNESCAPED_UNICODE) }}</pre>
        </div>
    </div>
</div>
@endsection
