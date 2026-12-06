@extends('layouts.admin')

@section('pageTitle', 'Blog')
@section('pageSubtitle', 'Manage articles and insights')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Blog</span></div>
            <h1>Blog articles</h1>
            <p>{{ $posts->total() }} article{{ $posts->total() === 1 ? '' : 's' }}.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-outline-brand" href="{{ route('admin.blog-categories.index') }}"><i class="bi bi-tags" aria-hidden="true"></i> Categories</a>
            <a class="btn btn-brand" href="{{ route('admin.blog.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New article</a>
        </div>
    </div>

    <div class="panel">
        <form class="toolbar" action="{{ route('admin.blog.index') }}" method="GET">
            <div class="search-field">
                <i class="bi bi-search" aria-hidden="true"></i>
                <label class="visually-hidden" for="blogSearch">Search articles</label>
                <input class="form-control" id="blogSearch" type="search" name="q" value="{{ request('q') }}" placeholder="Search by title">
            </div>
            <div class="segmented">
                <a class="{{ ! request('status') ? 'active' : '' }}" href="{{ route('admin.blog.index', array_filter(['q' => request('q')])) }}">All</a>
                <a class="{{ request('status') === 'published' ? 'active' : '' }}" href="{{ route('admin.blog.index', array_filter(['q' => request('q'), 'status' => 'published'])) }}">Published</a>
                <a class="{{ request('status') === 'draft' ? 'active' : '' }}" href="{{ route('admin.blog.index', array_filter(['q' => request('q'), 'status' => 'draft'])) }}">Drafts</a>
            </div>
            <button class="btn btn-outline-brand" type="submit">Search</button>
        </form>

        @if ($posts->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Article</th>
                            <th>Category</th>
                            <th>Author</th>
                            <th>Status</th>
                            <th>Published</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($posts as $post)
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <img class="table-thumb" src="{{ $post->featured_image ? media_url($post->featured_image) : asset('assets/images/placeholder.svg') }}" alt="{{ $post->title }}" loading="lazy">
                                        <div>
                                            <span class="cell-title">{{ Str::limit($post->title, 70) }}</span>
                                            <span class="cell-sub">{{ $post->reading_time }} min read · {{ number_format($post->views) }} views</span>
                                        </div>
                                    </div>
                                </td>
                                <td>{{ $post->category?->name ?? 'Uncategorised' }}</td>
                                <td class="small-muted">{{ $post->author?->name ?? '—' }}</td>
                                <td>
                                    @if ($post->status === 'published' && $post->published_at && $post->published_at->isPast())
                                        <span class="badge-soft badge-success">Published</span>
                                    @elseif ($post->status === 'published')
                                        <span class="badge-soft badge-warning">Scheduled</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Draft</span>
                                    @endif
                                    @if ($post->is_featured)<span class="badge-soft badge-primary ms-1"><i class="bi bi-star-fill" aria-hidden="true"></i></span>@endif
                                </td>
                                <td class="small-muted">{{ $post->published_at?->format('M j, Y') ?? '—' }}</td>
                                <td>
                                    <div class="cell-actions">
                                        <a class="btn btn-icon" href="{{ route('blog.show', $post) }}" target="_blank" rel="noopener" aria-label="View article"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i></a>
                                        <a class="btn btn-icon" href="{{ route('admin.blog.edit', $post) }}" aria-label="Edit article"><i class="bi bi-pencil" aria-hidden="true"></i></a>
                                        <form action="{{ route('admin.blog.destroy', $post) }}" method="POST" data-confirm="Move &quot;{{ Str::limit($post->title, 40) }}&quot; to trash?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Delete article"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $posts->firstItem() }}–{{ $posts->lastItem() }} of {{ $posts->total() }}</span>
                {{ $posts->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-journal-text" aria-hidden="true"></i>
                <h3>No articles found</h3>
                <p>{{ request('q') || request('status') ? 'No articles match these filters.' : 'Write your first insight article.' }}</p>
                <a class="btn btn-brand mt-2" href="{{ route('admin.blog.create') }}">New article</a>
            </div>
        @endif
    </div>
@endsection
