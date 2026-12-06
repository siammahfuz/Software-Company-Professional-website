@extends('layouts.admin')

@section('pageTitle', 'Team')
@section('pageSubtitle', 'Manage team members and leadership profiles')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Team</span></div>
            <h1>Team</h1>
            <p>{{ $members->total() }} team {{ Str::plural('member', $members->total()) }}.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-brand" href="{{ route('admin.team.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> Add team member</a>
        </div>
    </div>

    <div class="panel">
        <form class="toolbar" action="{{ route('admin.team.index') }}" method="GET" role="search">
            <div class="search-field">
                <i class="bi bi-search" aria-hidden="true"></i>
                <label class="visually-hidden" for="teamSearch">Search team</label>
                <input class="form-control" id="teamSearch" type="search" name="q" value="{{ request('q') }}" placeholder="Search by name">
            </div>
            <button class="btn btn-outline-brand" type="submit">Search</button>
            @if (request('q'))
                <a class="btn btn-icon" href="{{ route('admin.team.index') }}" aria-label="Clear search"><i class="bi bi-x-lg" aria-hidden="true"></i></a>
            @endif
        </form>

        @if ($members->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Member</th>
                            <th>Position</th>
                            <th>Group</th>
                            <th>Status</th>
                            <th>Order</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($members as $member)
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <span class="table-avatar">
                                            @if ($member->photo)
                                                <img src="{{ media_url($member->photo) }}" alt="{{ $member->name }}" loading="lazy">
                                            @else
                                                {{ $member->initials }}
                                            @endif
                                        </span>
                                        <div>
                                            <span class="cell-title">{{ $member->name }}</span>
                                            @if ($member->email)<span class="cell-sub">{{ $member->email }}</span>@endif
                                        </div>
                                    </div>
                                </td>
                                <td>{{ $member->position }}</td>
                                <td>
                                    @if ($member->is_leadership)
                                        <span class="badge-soft badge-primary">Leadership</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Team</span>
                                    @endif
                                </td>
                                <td>
                                    @if ($member->is_published)
                                        <span class="badge-soft badge-success">Published</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Hidden</span>
                                    @endif
                                </td>
                                <td>{{ $member->sort_order }}</td>
                                <td>
                                    <div class="cell-actions">
                                        <a class="btn btn-icon" href="{{ route('admin.team.edit', $member) }}" aria-label="Edit {{ $member->name }}"><i class="bi bi-pencil" aria-hidden="true"></i></a>
                                        <form action="{{ route('admin.team.destroy', $member) }}" method="POST" data-confirm="Remove {{ $member->name }} from the team?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Delete {{ $member->name }}"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $members->firstItem() }}–{{ $members->lastItem() }} of {{ $members->total() }}</span>
                {{ $members->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-people" aria-hidden="true"></i>
                <h3>No team members found</h3>
                <p>{{ request('q') ? 'No team members match that search.' : 'Add your first team member.' }}</p>
                <a class="btn btn-brand mt-2" href="{{ route('admin.team.create') }}">Add team member</a>
            </div>
        @endif
    </div>
@endsection
