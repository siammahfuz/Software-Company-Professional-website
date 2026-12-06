@extends('layouts.admin')

@section('pageTitle', 'Testimonials')
@section('pageSubtitle', 'Manage client feedback and quotes')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Testimonials</span></div>
            <h1>Testimonials</h1>
            <p>{{ $testimonials->total() }} testimonial{{ $testimonials->total() === 1 ? '' : 's' }}.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-brand" href="{{ route('admin.testimonials.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New testimonial</a>
        </div>
    </div>

    <div class="notice-box mb-3">
        <i class="bi bi-info-circle" aria-hidden="true"></i>
        Confirm each testimonial with the named client before publishing. Quotes imported from the previous website should be verified by the company.
    </div>

    <div class="panel">
        @if ($testimonials->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Client</th>
                            <th>Quote</th>
                            <th>Rating</th>
                            <th>Status</th>
                            <th>Order</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($testimonials as $testimonial)
                            <tr>
                                <td>
                                    <span class="cell-title">{{ $testimonial->client_name }}</span>
                                    <span class="cell-sub">{{ collect([$testimonial->client_title, $testimonial->company])->filter()->implode(', ') ?: 'No company provided' }}</span>
                                </td>
                                <td style="max-width:420px;"><span class="small-muted">{{ Str::limit($testimonial->quote, 120) }}</span></td>
                                <td>
                                    <span class="badge-soft badge-warning"><i class="bi bi-star-fill" aria-hidden="true"></i> {{ $testimonial->rating }}</span>
                                </td>
                                <td>
                                    @if ($testimonial->is_published)
                                        <span class="badge-soft badge-success">Published</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Hidden</span>
                                    @endif
                                </td>
                                <td>{{ $testimonial->sort_order }}</td>
                                <td>
                                    <div class="cell-actions">
                                        <a class="btn btn-icon" href="{{ route('admin.testimonials.edit', $testimonial) }}" aria-label="Edit testimonial from {{ $testimonial->client_name }}"><i class="bi bi-pencil" aria-hidden="true"></i></a>
                                        <form action="{{ route('admin.testimonials.destroy', $testimonial) }}" method="POST" data-confirm="Delete this testimonial?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Delete testimonial"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $testimonials->firstItem() }}–{{ $testimonials->lastItem() }} of {{ $testimonials->total() }}</span>
                {{ $testimonials->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-star" aria-hidden="true"></i>
                <h3>No testimonials yet</h3>
                <p>Add verified client feedback to display on the website.</p>
                <a class="btn btn-brand mt-2" href="{{ route('admin.testimonials.create') }}">New testimonial</a>
            </div>
        @endif
    </div>
@endsection
