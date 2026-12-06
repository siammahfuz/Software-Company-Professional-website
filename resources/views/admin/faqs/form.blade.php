@extends('layouts.admin')

@php
    $isEdit = $faq->exists;
@endphp

@section('pageTitle', $isEdit ? 'Edit FAQ' : 'New FAQ')
@section('pageSubtitle', $isEdit ? Str::limit($faq->question, 60) : 'Add a frequently asked question')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.faqs.index') }}">FAQs</a> <i class="bi bi-chevron-right"></i> <span>{{ $isEdit ? 'Edit' : 'New' }}</span></div>
            <h1>{{ $isEdit ? 'Edit FAQ' : 'New FAQ' }}</h1>
            <p>Questions are grouped by category on the public FAQ page.</p>
        </div>
    </div>

    <form action="{{ $isEdit ? route('admin.faqs.update', $faq) : route('admin.faqs.store') }}" method="POST">
        @csrf
        @if ($isEdit)
            @method('PUT')
        @endif

        <div class="grid-main-side">
            <div class="panel">
                <div class="panel-head"><h2>Question and answer</h2></div>
                <div class="panel-body">
                    <div class="mb-3">
                        <label class="form-label" for="category">Category <span class="req">*</span></label>
                        <input class="form-control @error('category') is-invalid @enderror" id="category" type="text" name="category" value="{{ old('category', $faq->category ?: 'General') }}" list="faqCategories" required>
                        <datalist id="faqCategories">
                            @foreach (['General', 'Services', 'Pricing', 'Process', 'Support', 'Security'] as $option)
                                <option value="{{ $option }}"></option>
                            @endforeach
                        </datalist>
                        @error('category')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>
                    <div class="mb-3">
                        <label class="form-label" for="question">Question <span class="req">*</span></label>
                        <input class="form-control @error('question') is-invalid @enderror" id="question" type="text" name="question" value="{{ old('question', $faq->question) }}" required maxlength="300">
                        @error('question')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>
                    <div>
                        <label class="form-label" for="answer">Answer <span class="req">*</span></label>
                        <textarea class="form-control @error('answer') is-invalid @enderror" id="answer" name="answer" rows="8" required maxlength="3000">{{ old('answer', $faq->answer) }}</textarea>
                        @error('answer')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>
                </div>
            </div>

            <div class="panel">
                <div class="panel-head"><h2>Settings</h2></div>
                <div class="panel-body">
                    <div class="switch-row">
                        <input class="form-check-input" id="is_published" type="checkbox" name="is_published" value="1" @checked(old('is_published', $faq->is_published ?? true))>
                        <label for="is_published"><strong>Published</strong><small>Visible on the public FAQ page.</small></label>
                    </div>
                    <div class="mt-2">
                        <label class="form-label" for="sort_order">Sort order</label>
                        <input class="form-control" id="sort_order" type="number" name="sort_order" value="{{ old('sort_order', $faq->sort_order ?? 0) }}" min="0">
                    </div>
                </div>
            </div>
        </div>

        <div class="form-actions">
            <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> {{ $isEdit ? 'Save changes' : 'Create FAQ' }}</button>
            <a class="btn btn-outline-brand" href="{{ route('admin.faqs.index') }}">Cancel</a>
            <span class="spacer"></span>
            @if ($isEdit)
                <form action="{{ route('admin.faqs.destroy', $faq) }}" method="POST" data-confirm="Delete this FAQ?">
                    @csrf
                    @method('DELETE')
                    <button class="btn btn-danger-soft" type="submit"><i class="bi bi-trash3" aria-hidden="true"></i> Delete</button>
                </form>
            @endif
        </div>
    </form>
@endsection
