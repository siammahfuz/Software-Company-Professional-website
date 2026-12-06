@extends('layouts.admin')

@section('pageTitle', 'Blog categories')
@section('pageSubtitle', 'Organise insight articles')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.blog.index') }}">Blog</a> <i class="bi bi-chevron-right"></i> <span>Categories</span></div>
            <h1>Blog categories</h1>
            <p>Used by the category filter on the insights page.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-outline-brand" href="{{ route('admin.blog.index') }}"><i class="bi bi-arrow-left" aria-hidden="true"></i> Back to articles</a>
        </div>
    </div>

    <div class="grid-main-side">
        <div class="panel">
            <div class="panel-head"><h2>All categories</h2><p class="mb-0 small-muted">{{ $categories->count() }} total</p></div>
            @if ($categories->isNotEmpty())
                <div class="table-wrap">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Name</th>
                                <th>Slug</th>
                                <th>Articles</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($categories as $category)
                                <tr>
                                    <td>
                                        <span class="cell-title"><span style="display:inline-block;width:9px;height:9px;border-radius:50%;background:{{ $category->color }};margin-right:6px;"></span>{{ $category->name }}</span>
                                        @if ($category->description)<span class="cell-sub">{{ $category->description }}</span>@endif
                                    </td>
                                    <td class="small-muted">{{ $category->slug }}</td>
                                    <td><span class="badge-soft badge-secondary">{{ $category->posts_count }}</span></td>
                                    <td>
                                        <div class="cell-actions">
                                            <button class="btn btn-icon" type="button" data-bs-toggle="modal" data-bs-target="#editBlogCategory{{ $category->id }}" aria-label="Edit {{ $category->name }}"><i class="bi bi-pencil" aria-hidden="true"></i></button>
                                            <form action="{{ route('admin.blog-categories.destroy', $category) }}" method="POST" data-confirm="Delete &quot;{{ $category->name }}&quot;? Articles will become uncategorised.">
                                                @csrf
                                                @method('DELETE')
                                                <button class="btn btn-icon danger" type="submit" aria-label="Delete {{ $category->name }}"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                            </form>
                                        </div>
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            @else
                <div class="table-empty">
                    <i class="bi bi-tags" aria-hidden="true"></i>
                    <h3>No categories yet</h3>
                    <p>Add your first blog category.</p>
                </div>
            @endif
        </div>

        <div class="panel">
            <div class="panel-head"><h2>Add category</h2></div>
            <div class="panel-body">
                <form action="{{ route('admin.blog-categories.store') }}" method="POST">
                    @csrf
                    <div class="mb-3">
                        <label class="form-label" for="newBlogName">Name <span class="req">*</span></label>
                        <input class="form-control @error('name') is-invalid @enderror" id="newBlogName" type="text" name="name" value="{{ old('name') }}" required>
                        @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="newBlogSlug">Slug</label>
                        <input class="form-control" id="newBlogSlug" type="text" name="slug" value="{{ old('slug') }}" placeholder="auto">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="newBlogDescription">Description</label>
                        <input class="form-control" id="newBlogDescription" type="text" name="description" value="{{ old('description') }}" maxlength="255">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="newBlogColor">Colour</label>
                        <input class="form-control form-control-color" id="newBlogColor" type="color" name="color" value="{{ old('color', '#0756D8') }}">
                    </div>
                    <button class="btn btn-brand" type="submit"><i class="bi bi-plus-lg" aria-hidden="true"></i> Add category</button>
                </form>
            </div>
        </div>
    </div>

    @foreach ($categories as $category)
        <div class="modal fade" id="editBlogCategory{{ $category->id }}" tabindex="-1" aria-labelledby="editBlogCategoryLabel{{ $category->id }}" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius:14px;border:1px solid #dfe8f3;">
                    <form action="{{ route('admin.blog-categories.update', $category) }}" method="POST">
                        @csrf
                        @method('PUT')
                        <div class="modal-header"><h2 class="modal-title h5" id="editBlogCategoryLabel{{ $category->id }}">Edit category</h2><button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label" for="blogName{{ $category->id }}">Name <span class="req">*</span></label>
                                <input class="form-control" id="blogName{{ $category->id }}" type="text" name="name" value="{{ $category->name }}" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label" for="blogSlug{{ $category->id }}">Slug</label>
                                <input class="form-control" id="blogSlug{{ $category->id }}" type="text" name="slug" value="{{ $category->slug }}">
                            </div>
                            <div class="mb-3">
                                <label class="form-label" for="blogDescription{{ $category->id }}">Description</label>
                                <input class="form-control" id="blogDescription{{ $category->id }}" type="text" name="description" value="{{ $category->description }}">
                            </div>
                            <div>
                                <label class="form-label" for="blogColor{{ $category->id }}">Colour</label>
                                <input class="form-control form-control-color" id="blogColor{{ $category->id }}" type="color" name="color" value="{{ $category->color }}">
                            </div>
                        </div>
                        <div class="modal-footer">
                            <button class="btn btn-outline-brand" type="button" data-bs-dismiss="modal">Cancel</button>
                            <button class="btn btn-brand" type="submit">Save changes</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    @endforeach
@endsection
