@extends('layouts.admin')

@php
    $isEdit = $role->exists;
    $isSuperAdmin = $role->slug === 'super-admin';
    $selected = collect(old('permissions', $isEdit ? $role->permissions->pluck('id')->all() : []))->map(fn ($id) => (int) $id)->all();
@endphp

@section('pageTitle', $isEdit ? 'Edit role' : 'New role')
@section('pageSubtitle', $isEdit ? $role->name : 'Create a role')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.roles.index') }}">Roles</a> <i class="bi bi-chevron-right"></i> <span>{{ $isEdit ? 'Edit' : 'New' }}</span></div>
            <h1>{{ $isEdit ? 'Edit role' : 'New role' }}</h1>
            <p>{{ $isEdit ? 'Adjust the permissions granted to this role.' : 'Define a new set of permissions.' }}</p>
        </div>
    </div>

    <form action="{{ $isEdit ? route('admin.roles.update', $role) : route('admin.roles.store') }}" method="POST">
        @csrf
        @if ($isEdit)
            @method('PUT')
        @endif

        <div class="grid-main-side">
            <div class="panel">
                <div class="panel-head"><h2>Role details</h2></div>
                <div class="panel-body">
                    <div class="form-grid">
                        <div>
                            <label class="form-label" for="name">Role name <span class="req">*</span></label>
                            <input class="form-control @error('name') is-invalid @enderror" id="name" type="text" name="name" value="{{ old('name', $role->name) }}" required data-slug-source="slug">
                            @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="slug">Slug</label>
                            <input class="form-control @error('slug') is-invalid @enderror" id="slug" type="text" name="slug" value="{{ old('slug', $role->slug) }}" placeholder="auto" @disabled($role->is_system)>
                            @error('slug')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            @if ($role->is_system)<div class="form-text">System role slugs are fixed.</div>@endif
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="description">Description</label>
                            <input class="form-control" id="description" type="text" name="description" value="{{ old('description', $role->description) }}" maxlength="255">
                        </div>
                    </div>
                </div>
            </div>

            <div class="panel">
                <div class="panel-head"><h2>Role summary</h2></div>
                <div class="panel-body">
                    @if ($isEdit)
                        <dl class="detail-list mb-0">
                            <div class="detail-row"><dt>Users</dt><dd>{{ $role->users()->count() }}</dd></div>
                            <div class="detail-row"><dt>Type</dt><dd>{{ $role->is_system ? 'System role' : 'Custom role' }}</dd></div>
                            <div class="detail-row"><dt>Created</dt><dd>{{ $role->created_at?->format('M j, Y') }}</dd></div>
                        </dl>
                    @else
                        <p class="small-muted mb-0">New roles start with the permissions you select below. Changes apply to assigned users immediately.</p>
                    @endif
                </div>
            </div>
        </div>

        <div class="panel mt-4">
            <div class="panel-head">
                <div><h2>Permissions</h2><p>Select the areas this role can access.</p></div>
                @if ($isSuperAdmin)
                    <span class="badge-soft badge-primary">Always granted all permissions</span>
                @endif
            </div>
            <div class="panel-body">
                @error('permissions')<div class="alert alert-danger">{{ $message }}</div>@enderror
                @foreach ($permissions as $group => $groupPermissions)
                    <div class="permission-group">
                        <h4>{{ ucfirst($group) }}</h4>
                        <div class="role-permissions">
                            @foreach ($groupPermissions as $permission)
                                <label>
                                    <input class="form-check-input mt-1" type="checkbox" name="permissions[]" value="{{ $permission->id }}"
                                           @checked($isSuperAdmin || in_array($permission->id, $selected, true)) @disabled($isSuperAdmin)>
                                    <span>
                                        {{ $permission->name }}
                                        <span class="d-block small-muted">{{ $permission->slug }}</span>
                                    </span>
                                </label>
                            @endforeach
                        </div>
                    </div>
                @endforeach
            </div>
        </div>

        <div class="form-actions">
            <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> {{ $isEdit ? 'Save role' : 'Create role' }}</button>
            <a class="btn btn-outline-brand" href="{{ route('admin.roles.index') }}">Cancel</a>
            <span class="spacer"></span>
            @if ($isEdit && ! $role->is_system)
                <form action="{{ route('admin.roles.destroy', $role) }}" method="POST" data-confirm="Delete the {{ $role->name }} role?">
                    @csrf
                    @method('DELETE')
                    <button class="btn btn-danger-soft" type="submit"><i class="bi bi-trash3" aria-hidden="true"></i> Delete role</button>
                </form>
            @endif
        </div>
    </form>
@endsection
