@extends('layouts.admin')

@section('pageTitle', 'Newsletter')
@section('pageSubtitle', 'Manage email subscribers')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Newsletter</span></div>
            <h1>Newsletter subscribers</h1>
            <p>{{ $counts['active'] }} active · {{ $counts['unsubscribed'] }} unsubscribed · {{ $counts['all'] }} total.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-outline-brand" href="{{ route('admin.newsletter.export') }}"><i class="bi bi-download" aria-hidden="true"></i> Export CSV</a>
        </div>
    </div>

    <div class="panel">
        <div class="toolbar">
            <div class="filter-tabs">
                <a class="filter-tab {{ ! request('status') ? 'active' : '' }}" href="{{ route('admin.newsletter.index', array_filter(['q' => request('q')])) }}">All <span class="count">{{ $counts['all'] }}</span></a>
                <a class="filter-tab {{ request('status') === 'active' ? 'active' : '' }}" href="{{ route('admin.newsletter.index', array_filter(['status' => 'active', 'q' => request('q')])) }}">Active <span class="count">{{ $counts['active'] }}</span></a>
                <a class="filter-tab {{ request('status') === 'unsubscribed' ? 'active' : '' }}" href="{{ route('admin.newsletter.index', array_filter(['status' => 'unsubscribed', 'q' => request('q')])) }}">Unsubscribed <span class="count">{{ $counts['unsubscribed'] }}</span></a>
            </div>
            <form class="search-field ms-auto" action="{{ route('admin.newsletter.index') }}" method="GET" role="search">
                @if (request('status'))<input type="hidden" name="status" value="{{ request('status') }}">@endif
                <i class="bi bi-search" aria-hidden="true"></i>
                <label class="visually-hidden" for="subscriberSearch">Search subscribers</label>
                <input class="form-control" id="subscriberSearch" type="search" name="q" value="{{ request('q') }}" placeholder="Search by email">
            </form>
        </div>

        @if ($subscribers->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Email</th>
                            <th>Status</th>
                            <th>Subscribed</th>
                            <th>Unsubscribed</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($subscribers as $subscriber)
                            <tr>
                                <td>
                                    <span class="cell-title">{{ $subscriber->email }}</span>
                                    @if ($subscriber->name)<span class="cell-sub">{{ $subscriber->name }}</span>@endif
                                </td>
                                <td>
                                    @if ($subscriber->status === 'active')
                                        <span class="badge-soft badge-success">Active</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Unsubscribed</span>
                                    @endif
                                </td>
                                <td class="small-muted">{{ $subscriber->subscribed_at?->format('M j, Y') ?? '—' }}</td>
                                <td class="small-muted">{{ $subscriber->unsubscribed_at?->format('M j, Y') ?? '—' }}</td>
                                <td>
                                    <div class="cell-actions">
                                        <form action="{{ route('admin.newsletter.destroy', $subscriber) }}" method="POST" data-confirm="Remove {{ $subscriber->email }} from the list?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Remove subscriber"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $subscribers->firstItem() }}–{{ $subscribers->lastItem() }} of {{ $subscribers->total() }}</span>
                {{ $subscribers->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-envelope-paper" aria-hidden="true"></i>
                <h3>No subscribers found</h3>
                <p>{{ request('q') || request('status') ? 'No subscribers match these filters.' : 'Newsletter sign-ups from the website will appear here.' }}</p>
            </div>
        @endif
    </div>
@endsection
