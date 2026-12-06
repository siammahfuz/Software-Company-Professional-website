@extends('layouts.admin')

@php
    $isEdit = $member->exists;
@endphp

@section('pageTitle', $isEdit ? 'Edit team member' : 'Add team member')
@section('pageSubtitle', $isEdit ? $member->name : 'Create a team profile')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.team.index') }}">Team</a> <i class="bi bi-chevron-right"></i> <span>{{ $isEdit ? 'Edit' : 'New' }}</span></div>
            <h1>{{ $isEdit ? 'Edit team member' : 'Add team member' }}</h1>
            <p>Profile details shown on the team and about pages.</p>
        </div>
    </div>

    <form action="{{ $isEdit ? route('admin.team.update', $member) : route('admin.team.store') }}" method="POST" enctype="multipart/form-data">
        @csrf
        @if ($isEdit)
            @method('PUT')
        @endif

        <div class="grid-main-side">
            <div class="panel">
                <div class="panel-head"><h2>Profile</h2></div>
                <div class="panel-body">
                    <div class="form-grid">
                        <div>
                            <label class="form-label" for="name">Full name <span class="req">*</span></label>
                            <input class="form-control @error('name') is-invalid @enderror" id="name" type="text" name="name" value="{{ old('name', $member->name) }}" required data-slug-source="slug">
                            @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="slug">Slug</label>
                            <input class="form-control @error('slug') is-invalid @enderror" id="slug" type="text" name="slug" value="{{ old('slug', $member->slug) }}" placeholder="auto">
                            @error('slug')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="position">Position / job title <span class="req">*</span></label>
                            <input class="form-control @error('position') is-invalid @enderror" id="position" type="text" name="position" value="{{ old('position', $member->position) }}" required>
                            @error('position')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="bio">Short biography</label>
                            <textarea class="form-control @error('bio') is-invalid @enderror" id="bio" name="bio" rows="5" maxlength="2000">{{ old('bio', $member->bio) }}</textarea>
                            @error('bio')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="email">Email</label>
                            <input class="form-control @error('email') is-invalid @enderror" id="email" type="email" name="email" value="{{ old('email', $member->email) }}">
                            @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="form-section-title">Social links</div>
                        <div>
                            <label class="form-label" for="linkedin_url">LinkedIn</label>
                            <input class="form-control" id="linkedin_url" type="url" name="linkedin_url" value="{{ old('linkedin_url', $member->linkedin_url) }}">
                        </div>
                        <div>
                            <label class="form-label" for="github_url">GitHub</label>
                            <input class="form-control" id="github_url" type="url" name="github_url" value="{{ old('github_url', $member->github_url) }}">
                        </div>
                        <div>
                            <label class="form-label" for="twitter_url">X / Twitter</label>
                            <input class="form-control" id="twitter_url" type="url" name="twitter_url" value="{{ old('twitter_url', $member->twitter_url) }}">
                        </div>
                        <div>
                            <label class="form-label" for="facebook_url">Facebook</label>
                            <input class="form-control" id="facebook_url" type="url" name="facebook_url" value="{{ old('facebook_url', $member->facebook_url) }}">
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="panel">
                    <div class="panel-head"><h2>Visibility</h2></div>
                    <div class="panel-body">
                        <div class="switch-row">
                            <input class="form-check-input" id="is_published" type="checkbox" name="is_published" value="1" @checked(old('is_published', $member->is_published ?? true))>
                            <label for="is_published"><strong>Published</strong><small>Visible on the public website.</small></label>
                        </div>
                        <div class="switch-row">
                            <input class="form-check-input" id="is_leadership" type="checkbox" name="is_leadership" value="1" @checked(old('is_leadership', $member->is_leadership))>
                            <label for="is_leadership"><strong>Leadership</strong><small>Shown in the leadership group.</small></label>
                        </div>
                        <div class="mt-2">
                            <label class="form-label" for="sort_order">Sort order</label>
                            <input class="form-control" id="sort_order" type="number" name="sort_order" value="{{ old('sort_order', $member->sort_order ?? 0) }}" min="0">
                        </div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>Photo</h2></div>
                    <div class="panel-body">
                        <div class="image-field">
                            <div class="image-preview" id="photoPreview" style="width:96px;height:96px;border-radius:50%;">
                                @if ($member->photo)
                                    <img src="{{ media_url($member->photo) }}" alt="{{ $member->name }}">
                                @else
                                    <i class="bi bi-person" aria-hidden="true"></i>
                                @endif
                            </div>
                            <div class="image-field-body">
                                <label class="form-label" for="photo">Upload photo</label>
                                <input class="form-control @error('photo') is-invalid @enderror" id="photo" type="file" name="photo" accept="image/*" data-image-input="photoPreview">
                                @error('photo')<div class="invalid-feedback">{{ $message }}</div>@enderror
                                <div class="form-text">Square images work best. Up to 4 MB.</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="form-actions">
            <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> {{ $isEdit ? 'Save changes' : 'Add member' }}</button>
            <a class="btn btn-outline-brand" href="{{ route('admin.team.index') }}">Cancel</a>
            <span class="spacer"></span>
            @if ($isEdit)
                <form action="{{ route('admin.team.destroy', $member) }}" method="POST" data-confirm="Remove {{ $member->name }} from the team?">
                    @csrf
                    @method('DELETE')
                    <button class="btn btn-danger-soft" type="submit"><i class="bi bi-trash3" aria-hidden="true"></i> Delete</button>
                </form>
            @endif
        </div>
    </form>
@endsection
