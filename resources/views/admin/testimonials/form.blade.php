@extends('layouts.admin')

@php
    $isEdit = $testimonial->exists;
@endphp

@section('pageTitle', $isEdit ? 'Edit testimonial' : 'New testimonial')
@section('pageSubtitle', $isEdit ? $testimonial->client_name : 'Add client feedback')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.testimonials.index') }}">Testimonials</a> <i class="bi bi-chevron-right"></i> <span>{{ $isEdit ? 'Edit' : 'New' }}</span></div>
            <h1>{{ $isEdit ? 'Edit testimonial' : 'New testimonial' }}</h1>
            <p>Only publish feedback you have permission to use.</p>
        </div>
    </div>

    <form action="{{ $isEdit ? route('admin.testimonials.update', $testimonial) : route('admin.testimonials.store') }}" method="POST" enctype="multipart/form-data">
        @csrf
        @if ($isEdit)
            @method('PUT')
        @endif

        <div class="grid-main-side">
            <div class="panel">
                <div class="panel-head"><h2>Testimonial</h2></div>
                <div class="panel-body">
                    <div class="form-grid">
                        <div>
                            <label class="form-label" for="client_name">Client name <span class="req">*</span></label>
                            <input class="form-control @error('client_name') is-invalid @enderror" id="client_name" type="text" name="client_name" value="{{ old('client_name', $testimonial->client_name) }}" required>
                            @error('client_name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="rating">Rating <span class="req">*</span></label>
                            <select class="form-select @error('rating') is-invalid @enderror" id="rating" name="rating" required>
                                @for ($star = 5; $star >= 1; $star--)
                                    <option value="{{ $star }}" @selected((int) old('rating', $testimonial->rating ?? 5) === $star)>{{ $star }} star{{ $star === 1 ? '' : 's' }}</option>
                                @endfor
                            </select>
                            @error('rating')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="client_title">Client title</label>
                            <input class="form-control" id="client_title" type="text" name="client_title" value="{{ old('client_title', $testimonial->client_title) }}" placeholder="e.g. Operations Director">
                        </div>
                        <div>
                            <label class="form-label" for="company">Company</label>
                            <input class="form-control" id="company" type="text" name="company" value="{{ old('company', $testimonial->company) }}">
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="quote">Quote <span class="req">*</span></label>
                            <textarea class="form-control @error('quote') is-invalid @enderror" id="quote" name="quote" rows="6" required maxlength="1200">{{ old('quote', $testimonial->quote) }}</textarea>
                            @error('quote')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="panel">
                    <div class="panel-head"><h2>Publishing</h2></div>
                    <div class="panel-body">
                        <div class="switch-row">
                            <input class="form-check-input" id="is_published" type="checkbox" name="is_published" value="1" @checked(old('is_published', $testimonial->is_published ?? true))>
                            <label for="is_published"><strong>Published</strong><small>Displayed on the public website.</small></label>
                        </div>
                        <div class="switch-row">
                            <input class="form-check-input" id="is_featured" type="checkbox" name="is_featured" value="1" @checked(old('is_featured', $testimonial->is_featured))>
                            <label for="is_featured"><strong>Featured</strong><small>Prefer this quote where space is limited.</small></label>
                        </div>
                        <div class="mt-2">
                            <label class="form-label" for="sort_order">Sort order</label>
                            <input class="form-control" id="sort_order" type="number" name="sort_order" value="{{ old('sort_order', $testimonial->sort_order ?? 0) }}" min="0">
                        </div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>Photo (optional)</h2></div>
                    <div class="panel-body">
                        <div class="image-field">
                            <div class="image-preview" id="testimonialPhoto" style="width:88px;height:88px;border-radius:50%;">
                                @if ($testimonial->photo)
                                    <img src="{{ media_url($testimonial->photo) }}" alt="{{ $testimonial->client_name }}">
                                @else
                                    <i class="bi bi-person" aria-hidden="true"></i>
                                @endif
                            </div>
                            <div class="image-field-body">
                                <input class="form-control" id="photo" type="file" name="photo" accept="image/*" data-image-input="testimonialPhoto">
                                <div class="form-text">Only upload with the client's permission.</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="form-actions">
            <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> {{ $isEdit ? 'Save changes' : 'Create testimonial' }}</button>
            <a class="btn btn-outline-brand" href="{{ route('admin.testimonials.index') }}">Cancel</a>
            <span class="spacer"></span>
            @if ($isEdit)
                <form action="{{ route('admin.testimonials.destroy', $testimonial) }}" method="POST" data-confirm="Delete this testimonial?">
                    @csrf
                    @method('DELETE')
                    <button class="btn btn-danger-soft" type="submit"><i class="bi bi-trash3" aria-hidden="true"></i> Delete</button>
                </form>
            @endif
        </div>
    </form>
@endsection
