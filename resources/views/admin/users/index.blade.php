@extends('layouts.admin')

@section('pageTitle', 'Users')
@section('pageSubtitle', 'Manage administration accounts')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Users</span></div>
            <h1>Administrators</h1>
            <p>{{ $users->total() }} account{{ $users->total() === 1 ? '' : 's' }} with access to the administration area.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-outline-brand" href="{{ route('admin.roles.index') }}"><i class="bi bi-shield-lock" aria-hidden="true"></i> Roles</a>
            <a class="btn btn-brand" href="{{ route('admin.users.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New user</a>
        </div>
    </div>

    <div class="panel">
        <form class="toolbar" action="{{ route('admin.users.index') }}" method="GET" role="search">
            <div class="search-field">
                <i class="bi bi-search" aria-hidden="true"></i>
                <label class="visually-hidden" for="userSearch">Search users</label>
                <input class="form-control" id="userSearch" type="search" name="q" value="{{ request('q') }}" placeholder="Search by name or email">
            </div>
            <button class="btn btn-outline-brand" type="submit">Search</button>
            @if (request('q'))
                <a class="btn btn-icon" href="{{ route('admin.users.index') }}" aria-label="Clear search"><i class="bi bi-x-lg" aria-hidden="true"></i></a>
            @endif
        </form>

        @if ($users->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>User</th>
                            <th>Roles</th>
                            <th>Status</th>
                            <th>Last login</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($users as $user)
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <span class="table-avatar">
                                            @if ($user->avatar)
                                                <img src="{{ media_url($user->avatar) }}" alt="{{ $user->name }}">
                                            @else
                                                {{ $user->initials }}
                                            @endif
                                        </span>
                                        <div>
                                            <span class="cell-title">{{ $user->name }}@if ($user->id === auth()->id()) <span class="badge-soft badge-info ms-1">You</span>@endif</span>
                                            <span class="cell-sub">{{ $user->email }}</span>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    @forelse ($user->roles as $role)
                                        <span class="badge-soft badge-primary">{{ $role->name }}</span>
                                    @empty
                                        <span class="small-muted">No role</span>
                                    @endforelse
                                </td>
                                <td>
                                    @if ($user->is_active)
                                        <span class="badge-soft badge-success">Active</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Disabled</span>
                                    @endif
                                </td>
                                <td class="small-muted">{{ $user->last_login_at?->diffForHumans() ?? 'Never' }}</td>
                                <td>
                                    <div class="cell-actions">
                                        <a class="btn btn-icon" href="{{ route('admin.users.edit', $user) }}" aria-label="Edit {{ $user->name }}"><i class="bi bi-pencil" aria-hidden="true"></i></a>
                                        @if ($user->id !== auth()->id())
                                            <form action="{{ route('admin.users.destroy', $user) }}" method="POST" data-confirm="Delete the account for {{ $user->email }}?">
                                                @csrf
                                                @method('DELETE')
                                                <button class="btn btn-icon danger" type="submit" aria-label="Delete {{ $user->name }}"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                            </form>
                                        @endif
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $users->firstItem() }}–{{ $users->lastItem() }} of {{ $users->total() }}</span>
                {{ $users->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-person-gear" aria-hidden="true"></i>
                <h3>No users found</h3>
                <p>{{ request('q') ? 'No users match that search.' : 'Create an administrator account.' }}</p>
                <a class="btn btn-brand mt-2" href="{{ route('admin.users.create') }}">New user</a>
            </div>
        @endif
    </div>
@endsection
