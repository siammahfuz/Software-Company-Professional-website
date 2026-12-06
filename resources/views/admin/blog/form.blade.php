@extends('layouts.admin')

@php
    $isEdit = $post->exists;
@endphp

@section('pageTitle', $isEdit ? 'Edit article' : 'New article')
@section('pageSubtitle', $isEdit ? Str::limit($post->title, 70) : 'Write a new insight article')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.blog.index') }}">Blog</a> <i class="bi bi-chevron-right"></i> <span>{{ $isEdit ? 'Edit' : 'New' }}</span></div>
            <h1>{{ $isEdit ? 'Edit article' : 'New article' }}</h1>
            <p>Articles support basic HTML in the body field.</p>
        </div>
        @if ($isEdit && $post->status === 'published')
            <div class="page-head-actions">
                <a class="btn btn-outline-brand" href="{{ route('blog.show', $post) }}" target="_blank" rel="noopener"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i> View article</a>
            </div>
        @endif
    </div>

    <form action="{{ $isEdit ? route('admin.blog.update', $post) : route('admin.blog.store') }}" method="POST" enctype="multipart/form-data">
        @csrf
        @if ($isEdit)
            @method('PUT')
        @endif

        <div class="grid-main-side">
            <div class="panel">
                <div class="panel-head"><h2>Article content</h2></div>
                <div class="panel-body">
                    <div class="form-grid">
                        <div class="span-2">
                            <label class="form-label" for="title">Title <span class="req">*</span></label>
                            <input class="form-control @error('title') is-invalid @enderror" id="title" type="text" name="title" value="{{ old('title', $post->title) }}" required data-slug-source="slug">
                            @error('title')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="slug">Slug</label>
                            <input class="form-control @error('slug') is-invalid @enderror" id="slug" type="text" name="slug" value="{{ old('slug', $post->slug) }}" placeholder="auto">
                            @error('slug')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            <div class="form-text">Public URL: {{ url('/insights') }}/<span id="slugPreview">{{ $post->slug ?: 'article-slug' }}</span></div>
                        </div>
                        <div>
                            <label class="form-label" for="blog_category_id">Category</label>
                            <select class="form-select" id="blog_category_id" name="blog_category_id">
                                <option value="">Uncategorised</option>
                                @foreach ($categories as $category)
                                    <option value="{{ $category->id }}" @selected((string) old('blog_category_id', $post->blog_category_id) === (string) $category->id)>{{ $category->name }}</option>
                                @endforeach
                            </select>
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="excerpt">Excerpt <span class="req">*</span></label>
                            <textarea class="form-control @error('excerpt') is-invalid @enderror" id="excerpt" name="excerpt" rows="3" required maxlength="600">{{ old('excerpt', $post->excerpt) }}</textarea>
                            @error('excerpt')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="body">Body <span class="req">*</span></label>
                            <textarea class="form-control @error('body') is-invalid @enderror" id="body" name="body" rows="16" required data-rich-editor placeholder="<p>Article content…</p>">{{ old('body', $post->body) }}</textarea>
                            @error('body')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            <div class="form-text">Rendered as HTML in the article body. Use paragraphs, headings and lists.</div>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="panel">
                    <div class="panel-head"><h2>Publication</h2></div>
                    <div class="panel-body">
                        <div class="mb-3">
                            <label class="form-label" for="status">Status <span class="req">*</span></label>
                            <select class="form-select @error('status') is-invalid @enderror" id="status" name="status" required>
                                <option value="draft" @selected(old('status', $post->status ?? 'draft') === 'draft')>Draft</option>
                                <option value="published" @selected(old('status', $post->status) === 'published')>Published</option>
                            </select>
                            @error('status')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div class="mb-3">
                            <label class="form-label" for="published_at">Publish date &amp; time</label>
                            <input class="form-control" id="published_at" type="datetime-local" name="published_at" value="{{ old('published_at', $post->published_at?->format('Y-m-d\TH:i')) }}">
                            <div class="form-text">Leave blank to publish immediately when the status is published.</div>
                        </div>
                        <div class="switch-row">
                            <input class="form-check-input" id="is_featured" type="checkbox" name="is_featured" value="1" @checked(old('is_featured', $post->is_featured))>
                            <label for="is_featured"><strong>Featured</strong><small>Preferred for the featured article slot.</small></label>
                        </div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>Featured image</h2></div>
                    <div class="panel-body">
                        <div class="image-preview mb-2" id="blogImagePreview" style="width:100%;height:150px;">
                            @if ($post->featured_image)
                                <img src="{{ media_url($post->featured_image) }}" alt="Current featured image">
                            @else
                                <i class="bi bi-image" aria-hidden="true"></i>
                            @endif
                        </div>
                        <input class="form-control @error('featured_image') is-invalid @enderror" id="featured_image" type="file" name="featured_image" accept="image/*" data-image-input="blogImagePreview">
                        @error('featured_image')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        <div class="form-text">Recommended 1200 × 630 px, up to 4 MB.</div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>SEO</h2></div>
                    <div class="panel-body">
                        <div class="mb-3">
                            <label class="form-label" for="meta_title">Meta title</label>
                            <input class="form-control" id="meta_title" type="text" name="meta_title" value="{{ old('meta_title', $post->meta_title) }}" maxlength="190">
                        </div>
                        <div>
                            <label class="form-label" for="meta_description">Meta description</label>
                            <textarea class="form-control" id="meta_description" name="meta_description" rows="4" maxlength="300">{{ old('meta_description', $post->meta_description) }}</textarea>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="form-actions">
            <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> {{ $isEdit ? 'Save article' : 'Create article' }}</button>
            <a class="btn btn-outline-brand" href="{{ route('admin.blog.index') }}">Cancel</a>
            <span class="spacer"></span>
            @if ($isEdit)
                <button class="btn btn-danger-soft" type="button" data-bs-toggle="modal" data-bs-target="#deletePostModal"><i class="bi bi-trash3" aria-hidden="true"></i> Delete</button>
            @endif
        </div>
    </form>

    @if ($isEdit)
        <div class="modal fade" id="deletePostModal" tabindex="-1" aria-labelledby="deletePostLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius:14px;border:1px solid #dfe8f3;">
                    <div class="modal-header"><h2 class="modal-title h5" id="deletePostLabel">Delete article</h2><button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>
                    <div class="modal-body"><p class="mb-0">Move this article to trash? It will disappear from the public blog immediately.</p></div>
                    <div class="modal-footer">
                        <button class="btn btn-outline-brand" type="button" data-bs-dismiss="modal">Cancel</button>
                        <form action="{{ route('admin.blog.destroy', $post) }}" method="POST">
                            @csrf
                            @method('DELETE')
                            <button class="btn btn-danger-soft" type="submit">Delete article</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    @endif
@endsection

@push('scripts')
    <script>
        (function () {
            var source = document.getElementById('title');
            var preview = document.getElementById('slugPreview');
            var slug = document.getElementById('slug');
            if (source && preview) {
                source.addEventListener('input', function () {
                    var value = slug && slug.value.trim() ? slug.value : source.value;
                    preview.textContent = value.toLowerCase().replace(/[^a-z0-9\s-]/g, '').trim().replace(/[\s_-]+/g, '-');
                });
            }
        })();
    </script>
@endpush
