@extends('layouts.admin')

@section('pageTitle', 'Inquiries')
@section('pageSubtitle', 'Contact form submissions')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Inquiries</span></div>
            <h1>Inquiry inbox</h1>
            <p>{{ $counts['all'] }} total message{{ $counts['all'] === 1 ? '' : 's' }} · {{ $counts['new'] }} unread.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-outline-brand" href="{{ route('admin.messages.export', request()->only('status')) }}"><i class="bi bi-download" aria-hidden="true"></i> Export CSV</a>
        </div>
    </div>

    <div class="panel">
        <div class="toolbar">
            <div class="filter-tabs">
                <a class="filter-tab {{ ! request('status') ? 'active' : '' }}" href="{{ route('admin.messages.index', array_filter(['q' => request('q')])) }}">All <span class="count">{{ $counts['all'] }}</span></a>
                <a class="filter-tab {{ request('status') === 'new' ? 'active' : '' }}" href="{{ route('admin.messages.index', array_filter(['status' => 'new', 'q' => request('q')])) }}">New <span class="count">{{ $counts['new'] }}</span></a>
                <a class="filter-tab {{ request('status') === 'read' ? 'active' : '' }}" href="{{ route('admin.messages.index', array_filter(['status' => 'read', 'q' => request('q')])) }}">Read <span class="count">{{ $counts['read'] }}</span></a>
                <a class="filter-tab {{ request('status') === 'replied' ? 'active' : '' }}" href="{{ route('admin.messages.index', array_filter(['status' => 'replied', 'q' => request('q')])) }}">Replied <span class="count">{{ $counts['replied'] }}</span></a>
                <a class="filter-tab {{ request('status') === 'archived' ? 'active' : '' }}" href="{{ route('admin.messages.index', array_filter(['status' => 'archived', 'q' => request('q')])) }}">Archived <span class="count">{{ $counts['archived'] }}</span></a>
            </div>
            <form class="search-field ms-auto" action="{{ route('admin.messages.index') }}" method="GET" role="search">
                @if (request('status'))<input type="hidden" name="status" value="{{ request('status') }}">@endif
                <i class="bi bi-search" aria-hidden="true"></i>
                <label class="visually-hidden" for="messageSearch">Search inquiries</label>
                <input class="form-control" id="messageSearch" type="search" name="q" value="{{ request('q') }}" placeholder="Search name, email, company or message">
            </form>
        </div>

        @if ($messages->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Contact</th>
                            <th>Interest</th>
                            <th>Budget</th>
                            <th>Status</th>
                            <th>Received</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($messages as $message)
                            <tr>
                                <td>
                                    <span class="cell-title">
                                        @if ($message->status === 'new')<span class="status-dot" style="color:#0756d8;margin-right:5px;"></span>@endif
                                        {{ $message->name }}
                                    </span>
                                    <span class="cell-sub">{{ $message->email }}{{ $message->company ? ' · ' . $message->company : '' }}</span>
                                </td>
                                <td>{{ $message->service_interest ?: '—' }}</td>
                                <td class="small-muted">{{ $message->budget ?: '—' }}</td>
                                <td><span class="badge-soft badge-{{ $message->status_badge }}">{{ ucfirst($message->status) }}</span></td>
                                <td class="small-muted" title="{{ $message->created_at }}">{{ $message->created_at?->diffForHumans() }}</td>
                                <td>
                                    <div class="cell-actions">
                                        <a class="btn btn-icon" href="{{ route('admin.messages.show', $message) }}" aria-label="Open inquiry from {{ $message->name }}"><i class="bi bi-eye" aria-hidden="true"></i></a>
                                        <form action="{{ route('admin.messages.destroy', $message) }}" method="POST" data-confirm="Delete this inquiry?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Delete inquiry"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $messages->firstItem() }}–{{ $messages->lastItem() }} of {{ $messages->total() }}</span>
                {{ $messages->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-inbox" aria-hidden="true"></i>
                <h3>No inquiries found</h3>
                <p>{{ request('q') || request('status') ? 'No inquiries match these filters.' : 'New contact form submissions will appear here.' }}</p>
            </div>
        @endif
    </div>
@endsection
