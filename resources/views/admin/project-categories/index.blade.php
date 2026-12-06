@extends('layouts.admin')

@section('pageTitle', 'Portfolio categories')
@section('pageSubtitle', 'Organise your portfolio projects')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.projects.index') }}">Portfolio</a> <i class="bi bi-chevron-right"></i> <span>Categories</span></div>
            <h1>Portfolio categories</h1>
            <p>Categories are used for the portfolio filter bar.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-outline-brand" href="{{ route('admin.projects.index') }}"><i class="bi bi-arrow-left" aria-hidden="true"></i> Back to projects</a>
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
                                <th>Projects</th>
                                <th>Order</th>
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
                                    <td><span class="badge-soft badge-secondary">{{ $category->projects_count }}</span></td>
                                    <td>{{ $category->sort_order }}</td>
                                    <td>
                                        <div class="cell-actions">
                                            <button class="btn btn-icon" type="button" data-bs-toggle="modal" data-bs-target="#editCategory{{ $category->id }}" aria-label="Edit {{ $category->name }}"><i class="bi bi-pencil" aria-hidden="true"></i></button>
                                            <form action="{{ route('admin.project-categories.destroy', $category) }}" method="POST" data-confirm="Delete &quot;{{ $category->name }}&quot;? Projects will become uncategorised.">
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
                    <p>Add a category using the form.</p>
                </div>
            @endif
        </div>

        <div class="panel">
            <div class="panel-head"><h2>Add category</h2></div>
            <div class="panel-body">
                <form action="{{ route('admin.project-categories.store') }}" method="POST">
                    @csrf
                    <div class="mb-3">
                        <label class="form-label" for="newName">Name <span class="req">*</span></label>
                        <input class="form-control @error('name') is-invalid @enderror" id="newName" type="text" name="name" value="{{ old('name') }}" required>
                        @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="newSlug">Slug</label>
                        <input class="form-control" id="newSlug" type="text" name="slug" value="{{ old('slug') }}" placeholder="auto">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="newDescription">Description</label>
                        <input class="form-control" id="newDescription" type="text" name="description" value="{{ old('description') }}" maxlength="255">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="newColor">Colour</label>
                        <input class="form-control form-control-color" id="newColor" type="color" name="color" value="{{ old('color', '#0756D8') }}">
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="newOrder">Sort order</label>
                        <input class="form-control" id="newOrder" type="number" name="sort_order" value="{{ old('sort_order', 0) }}" min="0">
                    </div>
                    <button class="btn btn-brand" type="submit"><i class="bi bi-plus-lg" aria-hidden="true"></i> Add category</button>
                </form>
            </div>
        </div>
    </div>

    @foreach ($categories as $category)
        <div class="modal fade" id="editCategory{{ $category->id }}" tabindex="-1" aria-labelledby="editCategoryLabel{{ $category->id }}" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius:14px;border:1px solid #dfe8f3;">
                    <form action="{{ route('admin.project-categories.update', $category) }}" method="POST">
                        @csrf
                        @method('PUT')
                        <div class="modal-header"><h2 class="modal-title h5" id="editCategoryLabel{{ $category->id }}">Edit category</h2><button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>
                        <div class="modal-body">
                            <div class="mb-3">
                                <label class="form-label" for="name{{ $category->id }}">Name <span class="req">*</span></label>
                                <input class="form-control" id="name{{ $category->id }}" type="text" name="name" value="{{ $category->name }}" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label" for="slug{{ $category->id }}">Slug</label>
                                <input class="form-control" id="slug{{ $category->id }}" type="text" name="slug" value="{{ $category->slug }}">
                            </div>
                            <div class="mb-3">
                                <label class="form-label" for="description{{ $category->id }}">Description</label>
                                <input class="form-control" id="description{{ $category->id }}" type="text" name="description" value="{{ $category->description }}">
                            </div>
                            <div class="row g-3">
                                <div class="col-6">
                                    <label class="form-label" for="color{{ $category->id }}">Colour</label>
                                    <input class="form-control form-control-color" id="color{{ $category->id }}" type="color" name="color" value="{{ $category->color }}">
                                </div>
                                <div class="col-6">
                                    <label class="form-label" for="order{{ $category->id }}">Sort order</label>
                                    <input class="form-control" id="order{{ $category->id }}" type="number" name="sort_order" value="{{ $category->sort_order }}" min="0">
                                </div>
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
