@extends('layouts.admin')

@section('pageTitle', 'My profile')
@section('pageSubtitle', 'Update your account details')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>My profile</span></div>
            <h1>My profile</h1>
            <p>Manage your name, contact details, avatar and password.</p>
        </div>
    </div>

    <form action="{{ route('admin.profile.update') }}" method="POST" enctype="multipart/form-data">
        @csrf
        @method('PUT')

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

                        <div class="form-section-title">Change password</div>
                        <div class="span-2">
                            <p class="form-hint mt-0 mb-2">Leave all three password fields blank to keep your current password.</p>
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="current_password">Current password</label>
                            <input class="form-control @error('current_password') is-invalid @enderror" id="current_password" type="password" name="current_password" autocomplete="current-password">
                            @error('current_password')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="password">New password</label>
                            <input class="form-control @error('password') is-invalid @enderror" id="password" type="password" name="password" autocomplete="new-password">
                            @error('password')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="password_confirmation">Confirm new password</label>
                            <input class="form-control" id="password_confirmation" type="password" name="password_confirmation" autocomplete="new-password">
                        </div>
                    </div>
                </div>
                <div class="panel-foot">
                    <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> Save profile</button>
                </div>
            </div>

            <div>
                <div class="panel">
                    <div class="panel-head"><h2>Avatar</h2></div>
                    <div class="panel-body text-center">
                        <div class="image-preview mx-auto mb-3" id="avatarPreview" style="width:110px;height:110px;border-radius:50%;">
                            @if ($user->avatar)
                                <img src="{{ media_url($user->avatar) }}" alt="{{ $user->name }}">
                            @else
                                <span style="font-family:var(--cb-display);font-size:1.5rem;font-weight:700;color:#0756d8;">{{ $user->initials }}</span>
                            @endif
                        </div>
                        <label class="form-label" for="avatar">Upload new avatar</label>
                        <input class="form-control @error('avatar') is-invalid @enderror" id="avatar" type="file" name="avatar" accept="image/*" data-image-input="avatarPreview">
                        @error('avatar')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        <div class="form-text">Square image, up to 4 MB.</div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>Account</h2></div>
                    <div class="panel-body">
                        <dl class="detail-list mb-0">
                            <div class="detail-row"><dt>Roles</dt><dd>{{ $user->roles->pluck('name')->implode(', ') ?: 'No role assigned' }}</dd></div>
                            <div class="detail-row"><dt>Last login</dt><dd>{{ $user->last_login_at?->format('M j, Y H:i') ?? '—' }}</dd></div>
                            <div class="detail-row"><dt>Member since</dt><dd>{{ $user->created_at?->format('M j, Y') }}</dd></div>
                        </dl>
                        <hr class="divider">
                        <form action="{{ route('admin.logout') }}" method="POST">
                            @csrf
                            <button class="btn btn-outline-brand w-100" type="submit"><i class="bi bi-box-arrow-right" aria-hidden="true"></i> Sign out</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </form>
@endsection
