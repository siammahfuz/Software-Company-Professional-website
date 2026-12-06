@extends('layouts.admin')

@section('pageTitle', 'Pages')
@section('pageSubtitle', 'Manage static and legal pages')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Pages</span></div>
            <h1>Pages</h1>
            <p>{{ $pages->total() }} page{{ $pages->total() === 1 ? '' : 's' }}, including legal policies.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-brand" href="{{ route('admin.pages.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New page</a>
        </div>
    </div>

    <div class="panel">
        @if ($pages->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Page</th>
                            <th>Slug</th>
                            <th>Status</th>
                            <th>Footer</th>
                            <th>Updated</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($pages as $page)
                            <tr>
                                <td>
                                    <span class="cell-title">{{ $page->title }}</span>
                                    @if ($page->meta_description)<span class="cell-sub">{{ Str::limit($page->meta_description, 90) }}</span>@endif
                                </td>
                                <td class="small-muted">/{{ $page->slug }}</td>
                                <td>
                                    @if ($page->is_published)
                                        <span class="badge-soft badge-success">Published</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Draft</span>
                                    @endif
                                </td>
                                <td>
                                    @if ($page->show_in_footer)
                                        <span class="badge-soft badge-info">In footer</span>
                                    @else
                                        <span class="small-muted">—</span>
                                    @endif
                                </td>
                                <td class="small-muted">{{ $page->updated_at?->format('M j, Y') }}</td>
                                <td>
                                    <div class="cell-actions">
                                        @if ($page->is_published)
                                            <a class="btn btn-icon" href="{{ url($page->slug) }}" target="_blank" rel="noopener" aria-label="View {{ $page->title }}"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i></a>
                                        @endif
                                        <a class="btn btn-icon" href="{{ route('admin.pages.edit', $page) }}" aria-label="Edit {{ $page->title }}"><i class="bi bi-pencil" aria-hidden="true"></i></a>
                                        <form action="{{ route('admin.pages.destroy', $page) }}" method="POST" data-confirm="Move &quot;{{ $page->title }}&quot; to trash?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Delete {{ $page->title }}"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $pages->firstItem() }}–{{ $pages->lastItem() }} of {{ $pages->total() }}</span>
                {{ $pages->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-file-earmark-text" aria-hidden="true"></i>
                <h3>No pages yet</h3>
                <p>Create a legal or informational page.</p>
                <a class="btn btn-brand mt-2" href="{{ route('admin.pages.create') }}">New page</a>
            </div>
        @endif
    </div>
@endsection
