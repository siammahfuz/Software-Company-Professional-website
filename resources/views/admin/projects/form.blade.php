@extends('layouts.admin')

@php
    $isEdit = $project->exists;
@endphp

@section('pageTitle', $isEdit ? 'Edit project' : 'New project')
@section('pageSubtitle', $isEdit ? $project->title : 'Add a portfolio case study')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.projects.index') }}">Portfolio</a> <i class="bi bi-chevron-right"></i> <span>{{ $isEdit ? 'Edit' : 'New' }}</span></div>
            <h1>{{ $isEdit ? 'Edit project' : 'New project' }}</h1>
            <p>{{ $isEdit ? 'Update the case study, gallery and metadata.' : 'Create a new portfolio case study.' }}</p>
        </div>
        @if ($isEdit)
            <div class="page-head-actions">
                <a class="btn btn-outline-brand" href="{{ route('projects.show', $project) }}" target="_blank" rel="noopener"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i> View page</a>
            </div>
        @endif
    </div>

    <form action="{{ $isEdit ? route('admin.projects.update', $project) : route('admin.projects.store') }}" method="POST" enctype="multipart/form-data">
        @csrf
        @if ($isEdit)
            @method('PUT')
        @endif

        <div class="grid-main-side">
            <div class="panel">
                <div class="panel-head"><div><h2>Project details</h2><p>Content used on the portfolio listing and case study page.</p></div></div>
                <div class="panel-body">
                    <div class="form-grid">
                        <div class="span-2">
                            <label class="form-label" for="title">Project title <span class="req">*</span></label>
                            <input class="form-control @error('title') is-invalid @enderror" id="title" type="text" name="title" value="{{ old('title', $project->title) }}" required data-slug-source="slug">
                            @error('title')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div>
                            <label class="form-label" for="slug">Slug</label>
                            <input class="form-control @error('slug') is-invalid @enderror" id="slug" type="text" name="slug" value="{{ old('slug', $project->slug) }}" placeholder="auto-generated-from-title">
                            @error('slug')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            <div class="form-text">Public URL: {{ url('/projects') }}/<span id="slugPreview">{{ $project->slug ?: 'project-slug' }}</span></div>
                        </div>

                        <div>
                            <label class="form-label" for="project_category_id">Category</label>
                            <select class="form-select @error('project_category_id') is-invalid @enderror" id="project_category_id" name="project_category_id">
                                <option value="">Uncategorised</option>
                                @foreach ($categories as $category)
                                    <option value="{{ $category->id }}" @selected((string) old('project_category_id', $project->project_category_id) === (string) $category->id)>{{ $category->name }}</option>
                                @endforeach
                            </select>
                            @error('project_category_id')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div>
                            <label class="form-label" for="client_name">Client name</label>
                            <input class="form-control @error('client_name') is-invalid @enderror" id="client_name" type="text" name="client_name" value="{{ old('client_name', $project->client_name) }}">
                            @error('client_name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div>
                            <label class="form-label" for="completed_at">Completion date</label>
                            <input class="form-control @error('completed_at') is-invalid @enderror" id="completed_at" type="date" name="completed_at" value="{{ old('completed_at', $project->completed_at?->format('Y-m-d')) }}">
                            @error('completed_at')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="span-2">
                            <label class="form-label" for="short_description">Short description <span class="req">*</span></label>
                            <textarea class="form-control @error('short_description') is-invalid @enderror" id="short_description" name="short_description" rows="3" required maxlength="500">{{ old('short_description', $project->short_description) }}</textarea>
                            @error('short_description')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="span-2">
                            <label class="form-label" for="description">Full case study <span class="req">*</span></label>
                            <textarea class="form-control @error('description') is-invalid @enderror" id="description" name="description" rows="10" required data-rich-editor>{{ old('description', $project->description) }}</textarea>
                            @error('description')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>

                        <div class="form-section-title">Project attributes</div>
                        <div>
                            <label class="form-label" for="technologies_text">Technologies</label>
                            <textarea class="form-control" id="technologies_text" name="technologies_text" rows="5" placeholder="One technology per line">{{ old('technologies_text', implode("\n", $project->technologies ?? [])) }}</textarea>
                        </div>
                        <div>
                            <label class="form-label" for="features_text">Key features</label>
                            <textarea class="form-control" id="features_text" name="features_text" rows="5" placeholder="One feature per line">{{ old('features_text', implode("\n", $project->features ?? [])) }}</textarea>
                        </div>
                        <div>
                            <label class="form-label" for="github_url">Repository URL</label>
                            <input class="form-control @error('github_url') is-invalid @enderror" id="github_url" type="url" name="github_url" value="{{ old('github_url', $project->github_url) }}" placeholder="https://github.com/...">
                            @error('github_url')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                        <div>
                            <label class="form-label" for="live_url">Live URL</label>
                            <input class="form-control @error('live_url') is-invalid @enderror" id="live_url" type="url" name="live_url" value="{{ old('live_url', $project->live_url) }}" placeholder="https://...">
                            @error('live_url')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            <div class="form-text">Leave blank if no public live site exists.</div>
                        </div>
                    </div>
                </div>
            </div>

            <div>
                <div class="panel">
                    <div class="panel-head"><h2>Publishing</h2></div>
                    <div class="panel-body">
                        <div class="switch-row">
                            <input class="form-check-input" id="is_published" type="checkbox" name="is_published" value="1" @checked(old('is_published', $project->is_published ?? true))>
                            <label for="is_published"><strong>Published</strong><small>Visible on the public portfolio.</small></label>
                        </div>
                        <div class="switch-row">
                            <input class="form-check-input" id="is_featured" type="checkbox" name="is_featured" value="1" @checked(old('is_featured', $project->is_featured))>
                            <label for="is_featured"><strong>Featured</strong><small>Highlighted on the home page.</small></label>
                        </div>
                        <div class="mt-2">
                            <label class="form-label" for="sort_order">Sort order</label>
                            <input class="form-control" id="sort_order" type="number" name="sort_order" value="{{ old('sort_order', $project->sort_order ?? 0) }}" min="0">
                        </div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>Cover image</h2></div>
                    <div class="panel-body">
                        <div class="image-field">
                            <div class="image-preview" id="coverPreview">
                                @if ($project->cover_image)
                                    <img src="{{ media_url($project->cover_image) }}" alt="Current cover image">
                                @else
                                    <i class="bi bi-image" aria-hidden="true"></i>
                                @endif
                            </div>
                            <div class="image-field-body">
                                <label class="form-label" for="cover_image">Upload image</label>
                                <input class="form-control @error('cover_image') is-invalid @enderror" id="cover_image" type="file" name="cover_image" accept="image/*" data-image-input="coverPreview">
                                @error('cover_image')<div class="invalid-feedback">{{ $message }}</div>@enderror
                                <div class="form-text">JPG, PNG, WebP or GIF up to 4 MB.</div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>Gallery</h2><p class="mb-0 small-muted">Additional project screenshots.</p></div>
                    <div class="panel-body">
                        <label class="form-label" for="gallery">Add images</label>
                        <input class="form-control" id="gallery" type="file" name="gallery[]" accept="image/*" multiple>
                        <div class="form-text">You can select multiple files at once.</div>
                    </div>
                    @if ($isEdit && $project->images->isNotEmpty())
                        <div class="panel-body" style="border-top:1px solid #dfe8f3;">
                            <div class="gallery-admin">
                                @foreach ($project->images as $image)
                                    <div class="g-item">
                                        <img src="{{ media_url($image->image_path) }}" alt="Gallery image {{ $loop->iteration }}" loading="lazy">
                                        <form class="g-remove" action="{{ route('admin.projects.images.destroy', [$project, $image]) }}" method="POST" data-confirm="Remove this gallery image?">
                                            @csrf
                                            @method('DELETE')
                                            <button class="btn btn-icon danger" type="submit" aria-label="Remove gallery image"><i class="bi bi-x-lg" aria-hidden="true"></i></button>
                                        </form>
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    @endif
                </div>

                <div class="panel">
                    <div class="panel-head"><h2>SEO</h2></div>
                    <div class="panel-body">
                        <div class="mb-3">
                            <label class="form-label" for="meta_title">Meta title</label>
                            <input class="form-control" id="meta_title" type="text" name="meta_title" value="{{ old('meta_title', $project->meta_title) }}" maxlength="190">
                        </div>
                        <div>
                            <label class="form-label" for="meta_description">Meta description</label>
                            <textarea class="form-control" id="meta_description" name="meta_description" rows="4" maxlength="300">{{ old('meta_description', $project->meta_description) }}</textarea>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="form-actions">
            <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> {{ $isEdit ? 'Save changes' : 'Create project' }}</button>
            <a class="btn btn-outline-brand" href="{{ route('admin.projects.index') }}">Cancel</a>
            <span class="spacer"></span>
        </div>
    </form>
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
