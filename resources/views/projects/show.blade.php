@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['Portfolio' => route('projects.index'), $project->title => null]])
            <span class="eyebrow">{{ $project->category?->name ?? 'Case study' }}</span>
            <h1>{{ $project->title }}</h1>
            <p>{{ $project->short_description }}</p>
            <div class="hero-actions mt-4">
                @if ($project->github_url)
                    <a class="btn btn-white" href="{{ $project->github_url }}" target="_blank" rel="noopener">
                        <i class="bi bi-github" aria-hidden="true"></i> View source on GitHub
                    </a>
                @endif
                @if ($project->live_url)
                    <a class="btn btn-ghost-light" href="{{ $project->live_url }}" target="_blank" rel="noopener">
                        Visit live site <i class="bi bi-box-arrow-up-right" aria-hidden="true"></i>
                    </a>
                @endif
                <a class="btn btn-ghost-light" href="{{ route('contact') }}#contact-form">Build something similar</a>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="project-cover reveal">
                <img src="{{ media_url($project->cover_image) }}" alt="{{ $project->title }} cover image" width="1200" height="750">
            </div>

            <div class="project-meta-bar">
                <div class="project-meta-item"><small>Category</small><strong>{{ $project->category?->name ?? 'Custom software' }}</strong></div>
                @if ($project->client_name)
                    <div class="project-meta-item"><small>Client</small><strong>{{ $project->client_name }}</strong></div>
                @endif
                @if ($project->completed_at)
                    <div class="project-meta-item"><small>Completed</small><strong>{{ $project->completed_at->format('F Y') }}</strong></div>
                @endif
                <div class="project-meta-item"><small>Stack</small><strong>{{ collect($project->technologies ?? [])->take(3)->implode(', ') }}</strong></div>
                @if ($project->github_url)
                    <div class="project-meta-item"><small>Source</small><strong><a href="{{ $project->github_url }}" target="_blank" rel="noopener">GitHub repository</a></strong></div>
                @endif
            </div>

            <div class="detail-layout mt-4">
                <div>
                    <div class="detail-block prose reveal">
                        {!! \App\Support\HtmlSanitizer::clean($project->description) !!}
                    </div>

                    @if (! empty($project->features))
                        <div class="detail-block reveal">
                            <h2>Key capabilities</h2>
                            <div class="feature-checks">
                                @foreach ($project->features as $feature)
                                    <div class="feature-check">
                                        <i class="bi bi-check2-circle" aria-hidden="true"></i>
                                        <span>{{ $feature }}</span>
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    @endif

                    @if ($project->images->isNotEmpty())
                        <div class="detail-block reveal">
                            <h2>Interface preview</h2>
                            <div class="gallery-grid">
                                @foreach ($project->images as $image)
                                    <div class="gallery-item" data-lightbox="{{ media_url($image->image_path) }}" role="button" tabindex="0"
                                         aria-label="View {{ $image->caption ?: 'project image' }}">
                                        <img src="{{ media_url($image->image_path) }}" alt="{{ $image->caption ?: $project->title.' interface preview' }}" loading="lazy" width="1200" height="800">
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    @endif
                </div>

                <aside class="page-sidebar">
                    <div class="sidebar-card">
                        <h3>Technology stack</h3>
                        <div class="tech-pills">
                            @foreach ($project->technologies ?? [] as $tech)
                                <span class="tech-pill">{{ $tech }}</span>
                            @endforeach
                        </div>
                    </div>

                    @if ($related->isNotEmpty())
                        <div class="sidebar-card">
                            <h3>Related projects</h3>
                            <div class="sidebar-links">
                                @foreach ($related as $item)
                                    <a href="{{ route('projects.show', $item) }}">
                                        {{ $item->title }} <i class="bi bi-arrow-right" aria-hidden="true"></i>
                                    </a>
                                @endforeach
                            </div>
                        </div>
                    @endif

                    <div class="sidebar-card sidebar-cta">
                        <h3>Need a system like this?</h3>
                        <p>We will help you define the right scope and a realistic delivery plan.</p>
                        <a class="btn btn-brand" href="{{ route('contact') }}">Talk to our team <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </aside>
            </div>
        </div>
    </section>

    <section class="cta-section">
        <div class="container">
            <div class="cta-panel reveal">
                <div class="cta-content">
                    <div>
                        <span class="eyebrow eyebrow-light">From idea to production</span>
                        <h2>Let's build the next one together.</h2>
                        <p>Share your requirements and we will respond with a practical route forward.</p>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Start a project <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <div class="lightbox" id="lightbox" role="dialog" aria-modal="true" aria-label="Image preview">
        <button class="lightbox-close" type="button" data-lightbox-close aria-label="Close preview"><i class="bi bi-x-lg" aria-hidden="true"></i></button>
        <img src="" alt="Project interface preview">
    </div>
@endsection

@push('scripts')
<script>
(function () {
    document.querySelectorAll('.gallery-item').forEach(function (item) {
        item.addEventListener('keydown', function (e) {
            if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); item.click(); }
        });
    });
})();
</script>
@endpush
