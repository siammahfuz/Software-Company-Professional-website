@extends('layouts.admin')

@php
    $isEdit = $user->exists;
    $selectedRoles = collect(old('roles', $isEdit ? $user->roles->pluck('id')->all() : []))->map(fn ($id) => (int) $id)->all();
@endphp

@section('pageTitle', $isEdit ? 'Edit user' : 'New user')
@section('pageSubtitle', $isEdit ? $user->name : 'Create an administrator account')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.users.index') }}">Users</a> <i class="bi bi-chevron-right"></i> <span>{{ $isEdit ? 'Edit' : 'New' }}</span></div>
            <h1>{{ $isEdit ? 'Edit user' : 'New user' }}</h1>
            <p>Accounts are limited to authorised staff.</p>
        </div>
    </div>

    <form action="{{ $isEdit ? route('admin.users.update', $user) : route('admin.users.store') }}" method="POST">
        @csrf
        @if ($isEdit)
            @method('PUT')
        @endif

        <div class="grid-main-side">
            <div class="panel">
                <div class="panel-head"><h2>Account details</h2></div>
                <div class="panel-body">
                    <div class="form-grid">
                        <div>
                            <label class="form-label" for="name">Full name <span class="req">*</span></label>
                            <input class="form-control @error('name') is-invalid @enderror" id="name" type="text" name="name" value="{{ old('name', $user->name) }}" required>
                            @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="email">Email address <span class="req">*</span></label>
                            <input class="form-control @error('email') is-invalid @enderror" id="email" type="email" name="email" value="{{ old('email', $user->email) }}" required>
                            @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="job_title">Job title</label>
                            <input class="form-control" id="job_title" type="text" name="job_title" value="{{ old('job_title', $user->job_title) }}">
                        </div>
                        <div>
                            <label class="form-label" for="phone">Phone</label>
                            <input class="form-control" id="phone" type="tel" name="phone" value="{{ old('phone', $user->phone) }}">
                        </div>

                        <div class="form-section-title">Password</div>
                        <div>
                            <label class="form-label" for="password">Password {{ $isEdit ? '' : '*' }}</label>
                            <input class="form-control @error('password') is-invalid @enderror" id="password" type="password" name="password" autocomplete="new-password" @required(! $isEdit)>
                            @error('password')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            <div class="form-text">{{ $isEdit ? 'Leave blank to keep the current password. Minimum 10 characters.' : 'Minimum 10 characters.' }}</div>
                        </div>
                        <div>
                            <label class="form-label" for="password_confirmation">Confirm password {{ $isEdit ? '' : '*' }}</label>
                            <input class="form-control" id="password_confirmation" type="password" name="password_confirmation" autocomplete="new-password" @required(! $isEdit)>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="panel">
                    <div class="panel-head"><h2>Roles</h2></div>
                    <div class="panel-body">
                        @error('roles')<div class="alert alert-danger">{{ $message }}</div>@enderror
                        @foreach ($roles as $role)
                            <div class="form-check mb-2">
                                <input class="form-check-input" id="role{{ $role->id }}" type="checkbox" name="roles[]" value="{{ $role->id }}" @checked(in_array($role->id, $selectedRoles, true))>
                                <label class="form-check-label" for="role{{ $role->id }}">
                                    <strong>{{ $role->name }}</strong>
                                    @if ($role->description)<span class="d-block small-muted">{{ $role->description }}</span>@endif
                                </label>
                            </div>
                        @endforeach
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>Status</h2></div>
                    <div class="panel-body">
                        <div class="switch-row">
                            <input class="form-check-input" id="is_active" type="checkbox" name="is_active" value="1" @checked(old('is_active', $user->is_active ?? true)) @disabled($isEdit && $user->id === auth()->id())>
                            <label for="is_active"><strong>Account active</strong><small>Disabled accounts cannot sign in.</small></label>
                        </div>
                        @if ($isEdit && $user->id === auth()->id())
                            <p class="form-hint mb-0">You cannot disable your own account.</p>
                        @endif
                    </div>
                </div>
            </div>
        </div>

        <div class="form-actions">
            <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> {{ $isEdit ? 'Save user' : 'Create user' }}</button>
            <a class="btn btn-outline-brand" href="{{ route('admin.users.index') }}">Cancel</a>
            <span class="spacer"></span>
            @if ($isEdit && $user->id !== auth()->id())
                <form action="{{ route('admin.users.destroy', $user) }}" method="POST" data-confirm="Delete the account for {{ $user->email }}?">
                    @csrf
                    @method('DELETE')
                    <button class="btn btn-danger-soft" type="submit"><i class="bi bi-trash3" aria-hidden="true"></i> Delete user</button>
                </form>
            @endif
        </div>
    </form>
@endsection
