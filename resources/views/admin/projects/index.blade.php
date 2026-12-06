@extends('layouts.admin')

@section('pageTitle', 'Portfolio')
@section('pageSubtitle', 'Manage case studies and portfolio projects')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Portfolio</span></div>
            <h1>Portfolio</h1>
            <p>{{ $projects->total() }} project {{ Str::plural('case study', $projects->total()) }}.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-outline-brand" href="{{ route('admin.project-categories.index') }}"><i class="bi bi-tags" aria-hidden="true"></i> Categories</a>
            <a class="btn btn-brand" href="{{ route('admin.projects.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New project</a>
        </div>
    </div>

    <div class="panel">
        <form class="toolbar" action="{{ route('admin.projects.index') }}" method="GET">
            <div class="search-field">
                <i class="bi bi-search" aria-hidden="true"></i>
                <label class="visually-hidden" for="projectSearch">Search projects</label>
                <input class="form-control" id="projectSearch" type="search" name="q" value="{{ request('q') }}" placeholder="Search by project title">
            </div>
            <select class="form-select" name="category" style="max-width:220px;" aria-label="Filter by category">
                <option value="">All categories</option>
                @foreach ($categories as $category)
                    <option value="{{ $category->id }}" @selected((string) request('category') === (string) $category->id)>{{ $category->name }}</option>
                @endforeach
            </select>
            <button class="btn btn-outline-brand" type="submit">Filter</button>
            @if (request('q') || request('category'))
                <a class="btn btn-icon" href="{{ route('admin.projects.index') }}" aria-label="Clear filters"><i class="bi bi-x-lg" aria-hidden="true"></i></a>
            @endif
        </form>

        @if ($projects->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Project</th>
                            <th>Category</th>
                            <th>Status</th>
                            <th>Completed</th>
                            <th>Order</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($projects as $project)
                            <tr>
                                <td>
                                    <div class="d-flex align-items-center gap-2">
                                        <img class="table-thumb" src="{{ $project->cover_image ? media_url($project->cover_image) : asset('assets/images/placeholder.svg') }}" alt="{{ $project->title }}" loading="lazy">
                                        <div>
                                            <span class="cell-title">{{ $project->title }}</span>
                                            <span class="cell-sub">{{ Str::limit($project->short_description, 70) }}</span>
                                        </div>
                                    </div>
                                </td>
                                <td>{{ $project->category?->name ?? 'Uncategorised' }}</td>
                                <td>
                                    @if ($project->is_published)
                                        <span class="badge-soft badge-success">Published</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Draft</span>
                                    @endif
                                    @if ($project->is_featured)<span class="badge-soft badge-primary ms-1"><i class="bi bi-star-fill" aria-hidden="true"></i></span>@endif
                                </td>
                                <td class="small-muted">{{ $project->completed_at?->format('M Y') ?? '—' }}</td>
                                <td>{{ $project->sort_order }}</td>
                                <td>
                                    <div class="cell-actions">
                                        <a class="btn btn-icon" href="{{ route('projects.show', $project) }}" target="_blank" rel="noopener" aria-label="View {{ $project->title }}"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i></a>
                                        <a class="btn btn-icon" href="{{ route('admin.projects.edit', $project) }}" aria-label="Edit {{ $project->title }}"><i class="bi bi-pencil" aria-hidden="true"></i></a>
                                        <form action="{{ route('admin.projects.destroy', $project) }}" method="POST" data-confirm="Move &quot;{{ $project->title }}&quot; to trash?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Delete {{ $project->title }}"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $projects->firstItem() }}–{{ $projects->lastItem() }} of {{ $projects->total() }}</span>
                {{ $projects->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-collection-play" aria-hidden="true"></i>
                <h3>No projects found</h3>
                <p>{{ request('q') || request('category') ? 'No projects match these filters.' : 'Add your first portfolio project.' }}</p>
                <a class="btn btn-brand mt-2" href="{{ route('admin.projects.create') }}">New project</a>
            </div>
        @endif
    </div>
@endsection
