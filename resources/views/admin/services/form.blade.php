@extends('layouts.admin')

@php
    $isEdit = $service->exists;
    $faqText = collect($service->faqs ?? [])->map(fn ($faq) => ($faq['question'] ?? '') . ' | ' . ($faq['answer'] ?? ''))->implode("\n");
@endphp

@section('pageTitle', $isEdit ? 'Edit service' : 'New service')
@section('pageSubtitle', $isEdit ? $service->title : 'Create a service page')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.services.index') }}">Services</a> <i class="bi bi-chevron-right"></i> <span>{{ $isEdit ? 'Edit' : 'New' }}</span></div>
            <h1>{{ $isEdit ? 'Edit service' : 'New service' }}</h1>
            <p>{{ $isEdit ? 'Update the content, SEO and publication settings.' : 'Add a new service to the public catalogue.' }}</p>
        </div>
        @if ($isEdit)
            <div class="page-head-actions">
                <a class="btn btn-outline-brand" href="{{ route('services.show', $service) }}" target="_blank" rel="noopener"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i> View page</a>
            </div>
        @endif
    </div>

    <form action="{{ $isEdit ? route('admin.services.update', $service) : route('admin.services.store') }}" method="POST" enctype="multipart/form-data">
        @csrf
        @if ($isEdit)
            @method('PUT')
        @endif

        <div class="grid-main-side">
            <div class="panel">
                <div class="panel-head"><div><h2>Service content</h2><p>Core copy used on the service page and cards.</p></div></div>
                <div class="panel-body">
                    <div class="form-grid">
                        <div class="span-2">
                            <label class="form-label" for="title">Title <span class="req">*</span></label>
                            <input class="form-control @error('title') is-invalid @enderror" id="title" type="text" name="title" value="{{ old('title', $service->title) }}" required data-slug-source="slug">
                            @error('title')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div>
                            <label class="form-label" for="slug">Slug</label>
                            <input class="form-control @error('slug') is-invalid @enderror" id="slug" type="text" name="slug" value="{{ old('slug', $service->slug) }}" placeholder="auto-generated-from-title">
                            @error('slug')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            <div class="form-text">Public URL: {{ url('/') }}/<span id="slugPreview">{{ $service->slug ?: 'service-slug' }}</span></div>
                        </div>

                        <div>
                            <label class="form-label" for="icon">Bootstrap icon class</label>
                            <input class="form-control @error('icon') is-invalid @enderror" id="icon" type="text" name="icon" value="{{ old('icon', $service->icon ?: 'bi-code-slash') }}" placeholder="bi-code-slash">
                            @error('icon')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="span-2">
                            <label class="form-label" for="tagline">Tagline</label>
                            <input class="form-control @error('tagline') is-invalid @enderror" id="tagline" type="text" name="tagline" value="{{ old('tagline', $service->tagline) }}" placeholder="A short supporting line">
                            @error('tagline')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="span-2">
                            <label class="form-label" for="excerpt">Excerpt <span class="req">*</span></label>
                            <textarea class="form-control @error('excerpt') is-invalid @enderror" id="excerpt" name="excerpt" rows="3" required maxlength="600" placeholder="Summarise the service in two or three sentences.">{{ old('excerpt', $service->excerpt) }}</textarea>
                            @error('excerpt')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="span-2">
                            <label class="form-label" for="description">Full description <span class="req">*</span></label>
                            <textarea class="form-control @error('description') is-invalid @enderror" id="description" name="description" rows="9" required data-rich-editor placeholder="Detailed description displayed on the service page.">{{ old('description', $service->description) }}</textarea>
                            @error('description')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="form-section-title">Structured content</div>
                        <div class="span-2">
                            <p class="form-hint mt-0 mb-2">Enter one item per line. FAQs use the format <code>Question | Answer</code>.</p>
                        </div>

                        <div>
                            <label class="form-label" for="challenges_text">Challenges</label>
                            <textarea class="form-control" id="challenges_text" name="challenges_text" rows="5" placeholder="One challenge per line">{{ old('challenges_text', implode("\n", $service->challenges ?? [])) }}</textarea>
                        </div>
                        <div>
                            <label class="form-label" for="solutions_text">Solutions</label>
                            <textarea class="form-control" id="solutions_text" name="solutions_text" rows="5" placeholder="One solution per line">{{ old('solutions_text', implode("\n", $service->solutions ?? [])) }}</textarea>
                        </div>
                        <div>
                            <label class="form-label" for="features_text">Features</label>
                            <textarea class="form-control" id="features_text" name="features_text" rows="5" placeholder="One feature per line">{{ old('features_text', implode("\n", $service->features ?? [])) }}</textarea>
                        </div>
                        <div>
                            <label class="form-label" for="technologies_text">Technologies</label>
                            <textarea class="form-control" id="technologies_text" name="technologies_text" rows="5" placeholder="One technology per line">{{ old('technologies_text', implode("\n", $service->technologies ?? [])) }}</textarea>
                        </div>
                        <div class="span-2">
                            <label class="form-label" for="faqs_text">Service FAQs</label>
                            <textarea class="form-control" id="faqs_text" name="faqs_text" rows="5" placeholder="Question | Answer">{{ old('faqs_text', $faqText) }}</textarea>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="panel">
                    <div class="panel-head"><h2>Publishing</h2></div>
                    <div class="panel-body">
                        <div class="switch-row">
                            <input class="form-check-input" id="is_published" type="checkbox" name="is_published" value="1" @checked(old('is_published', $service->is_published ?? true))>
                            <label for="is_published"><strong>Published</strong><small>Visible on the public website.</small></label>
                        </div>
                        <div class="switch-row">
                            <input class="form-check-input" id="is_featured" type="checkbox" name="is_featured" value="1" @checked(old('is_featured', $service->is_featured))>
                            <label for="is_featured"><strong>Featured</strong><small>Highlighted on the home page.</small></label>
                        </div>
                        <div class="mt-2">
                            <label class="form-label" for="sort_order">Sort order</label>
                            <input class="form-control @error('sort_order') is-invalid @enderror" id="sort_order" type="number" name="sort_order" value="{{ old('sort_order', $service->sort_order ?? 0) }}" min="0">
                            @error('sort_order')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>Hero image</h2></div>
                    <div class="panel-body">
                        <div class="image-field">
                            <div class="image-preview" id="heroPreview">
                                @if ($service->hero_image)
                                    <img src="{{ media_url($service->hero_image) }}" alt="Current hero image">
                                @else
                                    <i class="bi bi-image" aria-hidden="true"></i>
                                @endif
                            </div>
                            <div class="image-field-body">
                                <label class="form-label" for="hero_image">Upload image</label>
                                <input class="form-control @error('hero_image') is-invalid @enderror" id="hero_image" type="file" name="hero_image" accept="image/*" data-image-input="heroPreview">
                                @error('hero_image')<div class="invalid-feedback">{{ $message }}</div>@enderror
                                <div class="form-text">JPG, PNG, WebP or GIF up to 4 MB. Uploading replaces the current image.</div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>SEO</h2></div>
                    <div class="panel-body">
                        <div class="mb-3">
                            <label class="form-label" for="meta_title">Meta title</label>
                            <input class="form-control" id="meta_title" type="text" name="meta_title" value="{{ old('meta_title', $service->meta_title) }}" maxlength="190">
                        </div>
                        <div>
                            <label class="form-label" for="meta_description">Meta description</label>
                            <textarea class="form-control" id="meta_description" name="meta_description" rows="4" maxlength="300">{{ old('meta_description', $service->meta_description) }}</textarea>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="form-actions">
            <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> {{ $isEdit ? 'Save changes' : 'Create service' }}</button>
            <a class="btn btn-outline-brand" href="{{ route('admin.services.index') }}">Cancel</a>
            <span class="spacer"></span>
            @if ($isEdit)
                <button class="btn btn-danger-soft" type="button" data-bs-toggle="modal" data-bs-target="#deleteServiceModal"><i class="bi bi-trash3" aria-hidden="true"></i> Delete</button>
            @endif
        </div>
    </form>

    @if ($isEdit)
        <div class="modal fade" id="deleteServiceModal" tabindex="-1" aria-labelledby="deleteServiceLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius:14px;border:1px solid #dfe8f3;">
                    <div class="modal-header"><h2 class="modal-title h5" id="deleteServiceLabel">Delete service</h2><button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>
                    <div class="modal-body"><p class="mb-0">Move <strong>{{ $service->title }}</strong> to trash? The public page will stop working immediately.</p></div>
                    <div class="modal-footer">
                        <button class="btn btn-outline-brand" type="button" data-bs-dismiss="modal">Cancel</button>
                        <form action="{{ route('admin.services.destroy', $service) }}" method="POST">
                            @csrf
                            @method('DELETE')
                            <button class="btn btn-danger-soft" type="submit">Delete service</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    @endif
@endsection

@push('scripts')
    <script>
        (function () {
            var source = document.getElementById('title');
            var preview = document.getElementById('slugPreview');
            var slug = document.getElementById('slug');
            if (source && preview) {
                source.addEventListener('input', function () {
                    var value = slug && slug.value.trim() ? slug.value : source.value;
                    preview.textContent = value.toLowerCase().replace(/[^a-z0-9\s-]/g, '').trim().replace(/[\s_-]+/g, '-');
                });
            }
        })();
    </script>
@endpush
