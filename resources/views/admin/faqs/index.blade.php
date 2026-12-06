@extends('layouts.admin')

@section('pageTitle', 'FAQs')
@section('pageSubtitle', 'Manage frequently asked questions')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>FAQs</span></div>
            <h1>Frequently asked questions</h1>
            <p>{{ $faqs->total() }} question{{ $faqs->total() === 1 ? '' : 's' }} across all categories.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-brand" href="{{ route('admin.faqs.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New FAQ</a>
        </div>
    </div>

    <div class="panel">
        @if ($faqs->isNotEmpty())
            <div class="table-wrap">
                <table class="admin-table">
                    <thead>
                        <tr>
                            <th>Question</th>
                            <th>Category</th>
                            <th>Status</th>
                            <th>Order</th>
                            <th class="text-end">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($faqs as $faq)
                            <tr>
                                <td>
                                    <span class="cell-title">{{ Str::limit($faq->question, 90) }}</span>
                                    <span class="cell-sub">{{ Str::limit($faq->answer, 110) }}</span>
                                </td>
                                <td><span class="badge-soft badge-secondary">{{ $faq->category }}</span></td>
                                <td>
                                    @if ($faq->is_published)
                                        <span class="badge-soft badge-success">Published</span>
                                    @else
                                        <span class="badge-soft badge-secondary">Hidden</span>
                                    @endif
                                </td>
                                <td>{{ $faq->sort_order }}</td>
                                <td>
                                    <div class="cell-actions">
                                        <a class="btn btn-icon" href="{{ route('admin.faqs.edit', $faq) }}" aria-label="Edit FAQ"><i class="bi bi-pencil" aria-hidden="true"></i></a>
                                        <form action="{{ route('admin.faqs.destroy', $faq) }}" method="POST" data-confirm="Delete this FAQ?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Delete FAQ"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $faqs->firstItem() }}–{{ $faqs->lastItem() }} of {{ $faqs->total() }}</span>
                {{ $faqs->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-question-circle" aria-hidden="true"></i>
                <h3>No FAQs yet</h3>
                <p>Add answers to the questions clients ask most.</p>
                <a class="btn btn-brand mt-2" href="{{ route('admin.faqs.create') }}">New FAQ</a>
            </div>
        @endif
    </div>
@endsection
