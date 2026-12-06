@extends('layouts.admin')

@section('pageTitle', 'Media library')
@section('pageSubtitle', 'Upload and manage images')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Media</span></div>
            <h1>Media library</h1>
            <p>{{ $media->total() }} file{{ $media->total() === 1 ? '' : 's' }} uploaded.</p>
        </div>
    </div>

    <div class="panel">
        <div class="panel-head"><div><h2>Upload files</h2><p>JPG, PNG, WebP or GIF up to 4 MB each.</p></div></div>
        <div class="panel-body">
            <form action="{{ route('admin.media.store') }}" method="POST" enctype="multipart/form-data">
                @csrf
                <div class="upload-drop">
                    <i class="bi bi-cloud-arrow-up" aria-hidden="true"></i>
                    <p>Select one or more images to add to the library.</p>
                    <input class="form-control mx-auto @error('files') is-invalid @enderror" id="files" type="file" name="files[]" accept="image/*" multiple style="max-width:420px;" data-file-input="fileLabel" required>
                    @error('files')<div class="invalid-feedback d-block">{{ $message }}</div>@enderror
                    @error('files.*')<div class="invalid-feedback d-block">{{ $message }}</div>@enderror
                    <div class="small-muted mt-2" id="fileLabel">Choose files</div>
                </div>
                <div class="form-actions" style="margin-top:16px;">
                    <button class="btn btn-brand" type="submit"><i class="bi bi-upload" aria-hidden="true"></i> Upload</button>
                </div>
            </form>
        </div>
    </div>

    <div class="panel">
        <div class="panel-head"><h2>Library</h2></div>
        @if ($media->isNotEmpty())
            <div class="panel-body">
                <div class="media-grid">
                    @foreach ($media as $item)
                        <div class="media-card">
                            <a class="media-thumb" href="{{ $item->url }}" target="_blank" rel="noopener" aria-label="Open {{ $item->name }}">
                                <img src="{{ $item->url }}" alt="{{ $item->alt_text ?: $item->name }}" loading="lazy">
                            </a>
                            <div class="media-body">
                                <strong title="{{ $item->name }}">{{ $item->name }}</strong>
                                <small>{{ $item->human_size }} · {{ $item->created_at?->format('M j, Y') }}</small>
                                <div class="d-flex gap-1 mt-2">
                                    <button class="btn btn-icon" type="button" data-copy="{{ $item->url }}" aria-label="Copy URL"><i class="bi bi-link-45deg" aria-hidden="true"></i></button>
                                    <form action="{{ route('admin.media.destroy', $item) }}" method="POST" data-confirm="Delete {{ $item->name }} permanently?">
                                        @csrf
                                        @method('DELETE')
                                        <button class="btn btn-icon danger" type="submit" aria-label="Delete {{ $item->name }}"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    @endforeach
                </div>
            </div>
            <div class="pagination-wrap">
                <span class="result-count">Showing {{ $media->firstItem() }}–{{ $media->lastItem() }} of {{ $media->total() }}</span>
                {{ $media->links() }}
            </div>
        @else
            <div class="table-empty">
                <i class="bi bi-images" aria-hidden="true"></i>
                <h3>No media uploaded yet</h3>
                <p>Upload images to reuse across services, projects and articles.</p>
            </div>
        @endif
    </div>
@endsection
