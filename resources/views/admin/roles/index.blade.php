@extends('layouts.admin')

@section('pageTitle', 'Roles')
@section('pageSubtitle', 'Role-based access control')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.users.index') }}">Users</a> <i class="bi bi-chevron-right"></i> <span>Roles</span></div>
            <h1>Roles &amp; permissions</h1>
            <p>Control what each type of administrator can access.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-brand" href="{{ route('admin.roles.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New role</a>
        </div>
    </div>

    <div class="panel">
        @if ($roles->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Role</th>
                            <th>Slug</th>
                            <th>Users</th>
                            <th>Permissions</th>
                            <th>Type</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($roles as $role)
                            <tr>
                                <td>
                                    <span class="cell-title">{{ $role->name }}</span>
                                    @if ($role->description)<span class="cell-sub">{{ $role->description }}</span>@endif
                                </td>
                                <td class="small-muted">{{ $role->slug }}</td>
                                <td><span class="badge-soft badge-secondary">{{ $role->users_count }}</span></td>
                                <td><span class="badge-soft badge-info">{{ $role->slug === 'super-admin' ? 'All' : $role->permissions->count() }}</span></td>
                                <td>
                                    @if ($role->is_system)
                                        <span class="badge-soft badge-dark">System</span>
                                    @else
                                        <span class="badge-soft badge-primary">Custom</span>
                                    @endif
                                </td>
                                <td>
                                    <div class="cell-actions">
                                        <a class="btn btn-icon" href="{{ route('admin.roles.edit', $role) }}" aria-label="Edit {{ $role->name }}"><i class="bi bi-pencil" aria-hidden="true"></i></a>
                                        @if (! $role->is_system)
                                            <form action="{{ route('admin.roles.destroy', $role) }}" method="POST" data-confirm="Delete the {{ $role->name }} role?">
                                                @csrf
                                                @method('DELETE')
                                                <button class="btn btn-icon danger" type="submit" aria-label="Delete {{ $role->name }}"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                            </form>
                                        @endif
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-shield-lock" aria-hidden="true"></i>
                <h3>No roles defined</h3>
                <p>Create a role to assign permissions.</p>
            </div>
        @endif
    </div>
@endsection
