@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['Insights' => route('blog.index'), $post->title => null]])
            <div class="article-head">
                @if ($post->category)
                    <span class="eyebrow">{{ $post->category->name }}</span>
                @endif
                <h1>{{ $post->title }}</h1>
                <div class="article-meta">
                    <span><i class="bi bi-calendar3" aria-hidden="true"></i> {{ $post->published_at?->format('F j, Y') }}</span>
                    <span><i class="bi bi-clock" aria-hidden="true"></i> {{ $post->reading_time }} min read</span>
                    <span><i class="bi bi-person" aria-hidden="true"></i> {{ $post->author?->name ?? company_name() }}</span>
                </div>
            </div>
            <div class="article-hero">
                <img src="{{ $post->featured_image ? media_url($post->featured_image) : asset('assets/images/placeholder.svg') }}"
                     alt="{{ $post->title }}" width="1200" height="630">
            </div>
        </div>
    </section>

    <section class="section" style="padding-top: 0;">
        <div class="container">
            <div class="article-layout">
                <div class="article-body">
                    <div class="prose reveal">
                        {!! \App\Support\HtmlSanitizer::clean($post->body) !!}
                    </div>

                    <div class="article-share">
                        <span>Share this article</span>
                        <a href="https://www.linkedin.com/sharing/share-offsite/?url={{ urlencode(route('blog.show', $post)) }}" target="_blank" rel="noopener" aria-label="Share on LinkedIn"><i class="bi bi-linkedin" aria-hidden="true"></i></a>
                        <a href="https://x.com/intent/tweet?url={{ urlencode(route('blog.show', $post)) }}&text={{ urlencode($post->title) }}" target="_blank" rel="noopener" aria-label="Share on X"><i class="bi bi-twitter-x" aria-hidden="true"></i></a>
                        <a href="https://www.facebook.com/sharer/sharer.php?u={{ urlencode(route('blog.show', $post)) }}" target="_blank" rel="noopener" aria-label="Share on Facebook"><i class="bi bi-facebook" aria-hidden="true"></i></a>
                        <button type="button" data-copy-link aria-label="Copy link"><i class="bi bi-link-45deg" aria-hidden="true"></i></button>
                    </div>

                    <div class="d-flex flex-wrap gap-3 mt-4">
                        <a class="btn btn-brand" href="{{ route('contact') }}#contact-form">Discuss your project <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                        <a class="btn btn-outline-brand" href="{{ route('blog.index') }}">Back to all articles</a>
                    </div>
                </div>

                <aside class="article-side">
                    <div class="sidebar-card">
                        <h3>About the author</h3>
                        <div class="author-card">
                            <span class="avatar">{{ Str::of($post->author?->name ?? company_name())->explode(' ')->take(2)->map(fn ($p) => Str::upper(Str::substr($p, 0, 1)))->implode('') }}</span>
                            <div>
                                <strong>{{ $post->author?->name ?? company_name() }}</strong>
                                <small>{{ $post->author?->job_title ?? 'Creative Brights Technology' }}</small>
                            </div>
                        </div>
                        <p style="font-size:.84rem;">We write about the practical realities of designing, building and maintaining digital products.</p>
                    </div>

                    @if ($related->isNotEmpty())
                        <div class="sidebar-card">
                            <h3>Related articles</h3>
                            <div class="sidebar-links">
                                @foreach ($related as $item)
                                    <a href="{{ route('blog.show', $item) }}">
                                        {{ $item->title }} <i class="bi bi-arrow-right" aria-hidden="true"></i>
                                    </a>
                                @endforeach
                            </div>
                        </div>
                    @endif

                    <div class="sidebar-card sidebar-cta">
                        <h3>Have a project in mind?</h3>
                        <p>Tell us what you are building and we will suggest a practical next step.</p>
                        <a class="btn btn-brand" href="{{ route('contact') }}">Start a conversation <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </aside>
            </div>
        </div>
    </section>
@endsection
