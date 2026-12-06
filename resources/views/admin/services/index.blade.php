@extends('layouts.admin')

@section('pageTitle', 'Services')
@section('pageSubtitle', 'Manage the service pages shown on the website')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Services</span></div>
            <h1>Services</h1>
            <p>{{ $services->total() }} service {{ Str::plural('page', $services->total()) }} in the catalogue.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-brand" href="{{ route('admin.services.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New service</a>
        </div>
    </div>

    <div class="panel">
        <form class="toolbar" action="{{ route('admin.services.index') }}" method="GET" role="search">
            <div class="search-field">
                <i class="bi bi-search" aria-hidden="true"></i>
                <label class="visually-hidden" for="serviceSearch">Search services</label>
                <input class="form-control" id="serviceSearch" type="search" name="q" value="{{ request('q') }}" placeholder="Search by title or excerpt">
            </div>
            <button class="btn btn-outline-brand" type="submit">Search</button>
            @if (request('q'))
                <a class="btn btn-icon" href="{{ route('admin.services.index') }}" aria-label="Clear search"><i class="bi bi-x-lg" aria-hidden="true"></i></a>
            @endif
        </form>

        @if ($services->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Service</th>
                            <th>Icon</th>
                            <th>Status</th>
                            <th>Featured</th>
                            <th>Order</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($services as $service)
                            <tr>
                                <td>
                                    <span class="cell-title">{{ $service->title }}</span>
                                    <span class="cell-sub">{{ Str::limit($service->excerpt, 80) }}</span>
                                </td>
                                <td><i class="bi {{ $service->icon ?: 'bi-code-slash' }}" aria-hidden="true" style="font-size:1.1rem;color:#0756d8;"></i></td>
                                <td>
                                    @if ($service->is_published)
                                        <span class="badge-soft badge-success">Published</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Draft</span>
                                    @endif
                                </td>
                                <td>
                                    @if ($service->is_featured)
                                        <span class="badge-soft badge-primary"><i class="bi bi-star-fill" aria-hidden="true"></i> Featured</span>
                                    @else
                                        <span class="small-muted">—</span>
                                    @endif
                                </td>
                                <td>{{ $service->sort_order }}</td>
                                <td>
                                    <div class="cell-actions">
                                        <a class="btn btn-icon" href="{{ route('services.show', $service) }}" target="_blank" rel="noopener" aria-label="View {{ $service->title }}"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i></a>
                                        <a class="btn btn-icon" href="{{ route('admin.services.edit', $service) }}" aria-label="Edit {{ $service->title }}"><i class="bi bi-pencil" aria-hidden="true"></i></a>
                                        <form action="{{ route('admin.services.destroy', $service) }}" method="POST" data-confirm="Move &quot;{{ $service->title }}&quot; to trash?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Delete {{ $service->title }}"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $services->firstItem() }}–{{ $services->lastItem() }} of {{ $services->total() }}</span>
                {{ $services->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-layers" aria-hidden="true"></i>
                <h3>No services found</h3>
                <p>{{ request('q') ? 'No services match that search.' : 'Create your first service page to get started.' }}</p>
                <a class="btn btn-brand mt-2" href="{{ route('admin.services.create') }}">New service</a>
            </div>
        @endif
    </div>
@endsection
