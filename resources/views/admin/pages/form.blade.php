@extends('layouts.admin')

@php
    $isEdit = $page->exists;
@endphp

@section('pageTitle', $isEdit ? 'Edit page' : 'New page')
@section('pageSubtitle', $isEdit ? $page->title : 'Create a static page')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.pages.index') }}">Pages</a> <i class="bi bi-chevron-right"></i> <span>{{ $isEdit ? 'Edit' : 'New' }}</span></div>
            <h1>{{ $isEdit ? 'Edit page' : 'New page' }}</h1>
            <p>Content is rendered as HTML on the public page.</p>
        </div>
        @if ($isEdit && $page->is_published)
            <div class="page-head-actions">
                <a class="btn btn-outline-brand" href="{{ url($page->slug) }}" target="_blank" rel="noopener"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i> View page</a>
            </div>
        @endif
    </div>

    <form action="{{ $isEdit ? route('admin.pages.update', $page) : route('admin.pages.store') }}" method="POST">
        @csrf
        @if ($isEdit)
            @method('PUT')
        @endif

        <div class="grid-main-side">
            <div class="panel">
                <div class="panel-head"><h2>Page content</h2></div>
                <div class="panel-body">
                    <div class="form-grid">
                        <div>
                            <label class="form-label" for="title">Title <span class="req">*</span></label>
                            <input class="form-control @error('title') is-invalid @enderror" id="title" type="text" name="title" value="{{ old('title', $page->title) }}" required data-slug-source="slug">
                            @error('title')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="slug">Slug</label>
                            <input class="form-control @error('slug') is-invalid @enderror" id="slug" type="text" name="slug" value="{{ old('slug', $page->slug) }}" placeholder="privacy-policy">
                            @error('slug')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            <div class="form-text">Public URL: {{ url('/') }}/{{ $page->slug ?: 'page-slug' }}</div>
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="content">Content <span class="req">*</span></label>
                            <textarea class="form-control @error('content') is-invalid @enderror" id="content" name="content" rows="20" required data-rich-editor>{{ old('content', $page->content) }}</textarea>
                            @error('content')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            <div class="form-text">Use HTML headings, paragraphs and lists. The output is inserted directly into the page.</div>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="panel">
                    <div class="panel-head"><h2>Settings</h2></div>
                    <div class="panel-body">
                        <div class="switch-row">
                            <input class="form-check-input" id="is_published" type="checkbox" name="is_published" value="1" @checked(old('is_published', $page->is_published ?? true))>
                            <label for="is_published"><strong>Published</strong><small>The page is reachable at its public URL.</small></label>
                        </div>
                        <div class="switch-row">
                            <input class="form-check-input" id="show_in_footer" type="checkbox" name="show_in_footer" value="1" @checked(old('show_in_footer', $page->show_in_footer ?? true))>
                            <label for="show_in_footer"><strong>Show in footer</strong><small>Link this page from the footer navigation.</small></label>
                        </div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>SEO</h2></div>
                    <div class="panel-body">
                        <div class="mb-3">
                            <label class="form-label" for="meta_title">Meta title</label>
                            <input class="form-control" id="meta_title" type="text" name="meta_title" value="{{ old('meta_title', $page->meta_title) }}" maxlength="190">
                        </div>
                        <div>
                            <label class="form-label" for="meta_description">Meta description</label>
                            <textarea class="form-control" id="meta_description" name="meta_description" rows="4" maxlength="300">{{ old('meta_description', $page->meta_description) }}</textarea>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="form-actions">
            <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> {{ $isEdit ? 'Save page' : 'Create page' }}</button>
            <a class="btn btn-outline-brand" href="{{ route('admin.pages.index') }}">Cancel</a>
            <span class="spacer"></span>
            @if ($isEdit)
                <form action="{{ route('admin.pages.destroy', $page) }}" method="POST" data-confirm="Move this page to trash?">
                    @csrf
                    @method('DELETE')
                    <button class="btn btn-danger-soft" type="submit"><i class="bi bi-trash3" aria-hidden="true"></i> Delete</button>
                </form>
            @endif
        </div>
    </form>
@endsection
