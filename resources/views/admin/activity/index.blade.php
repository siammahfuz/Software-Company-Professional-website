@extends('layouts.admin')

@section('pageTitle', 'Activity log')
@section('pageSubtitle', 'Audit trail of administration actions')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Activity</span></div>
            <h1>Activity log</h1>
            <p>Recent actions recorded across the administration area.</p>
        </div>
    </div>

    <div class="panel">
        <form class="toolbar" action="{{ route('admin.activity.index') }}" method="GET" role="search">
            <div class="search-field">
                <i class="bi bi-search" aria-hidden="true"></i>
                <label class="visually-hidden" for="activitySearch">Search activity</label>
                <input class="form-control" id="activitySearch" type="search" name="q" value="{{ request('q') }}" placeholder="Search action or description">
            </div>
            <button class="btn btn-outline-brand" type="submit">Search</button>
            @if (request('q'))
                <a class="btn btn-icon" href="{{ route('admin.activity.index') }}" aria-label="Clear search"><i class="bi bi-x-lg" aria-hidden="true"></i></a>
            @endif
        </form>

        @if ($logs->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>User</th>
                            <th>Action</th>
                            <th>Description</th>
                            <th>IP</th>
                            <th>When</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($logs as $log)
                            <tr>
                                <td>
                                    @if ($log->user)
                                        <span class="cell-title">{{ $log->user->name }}</span>
                                        <span class="cell-sub">{{ $log->user->email }}</span>
                                    @else
                                        <span class="small-muted">System / deleted user</span>
                                    @endif
                                </td>
                                <td><span class="badge-soft badge-secondary">{{ $log->action }}</span></td>
                                <td>{{ $log->description ?: '—' }}</td>
                                <td class="small-muted">{{ $log->ip_address ?: '—' }}</td>
                                <td class="small-muted" title="{{ $log->created_at }}">{{ $log->created_at?->diffForHumans() }}</td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $logs->firstItem() }}–{{ $logs->lastItem() }} of {{ $logs->total() }}</span>
                {{ $logs->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-clock-history" aria-hidden="true"></i>
                <h3>No activity found</h3>
                <p>{{ request('q') ? 'No activity matches that search.' : 'Administration actions will be recorded here.' }}</p>
            </div>
        @endif
    </div>
@endsection
