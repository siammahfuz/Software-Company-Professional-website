@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['Insights' => null]])
            <span class="eyebrow">Insights</span>
            <h1>Practical thinking for digital teams.</h1>
            <p>Articles on building, maintaining and growing digital products — written by the people doing the work.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="filter-bar">
                <div class="filter-pills" role="group" aria-label="Filter articles by category">
                    <a class="filter-pill {{ ! request('category') ? 'active' : '' }}" href="{{ route('blog.index') }}">All articles</a>
                    @foreach ($categories as $category)
                        <a class="filter-pill {{ request('category') === $category->slug ? 'active' : '' }}"
                           href="{{ route('blog.index', ['category' => $category->slug]) }}">{{ $category->name }}</a>
                    @endforeach
                </div>
                <form class="filter-search" action="{{ route('blog.index') }}" method="GET" role="search">
                    @if (request('category'))
                        <input type="hidden" name="category" value="{{ request('category') }}">
                    @endif
                    <i class="bi bi-search" aria-hidden="true"></i>
                    <label class="visually-hidden" for="blogSearch">Search articles</label>
                    <input id="blogSearch" type="search" name="q" value="{{ request('q') }}" placeholder="Search articles…" autocomplete="off">
                </form>
            </div>

            @if ($featured)
                <article class="blog-featured reveal">
                    <div class="bf-media">
                        <a href="{{ route('blog.show', $featured) }}" aria-label="Read {{ $featured->title }}">
                            <img src="{{ $featured->featured_image ? media_url($featured->featured_image) : asset('assets/images/placeholder.svg') }}"
                                 alt="{{ $featured->title }}" width="800" height="500">
                        </a>
                    </div>
                    <div class="bf-body">
                        <div class="blog-meta">
                            @if ($featured->category)
                                <span><i class="bi bi-folder2" aria-hidden="true"></i> {{ $featured->category->name }}</span>
                            @endif
                            <span><i class="bi bi-calendar3" aria-hidden="true"></i> {{ $featured->published_at?->format('M j, Y') }}</span>
                            <span><i class="bi bi-clock" aria-hidden="true"></i> {{ $featured->reading_time }} min read</span>
                        </div>
                        <h2><a href="{{ route('blog.show', $featured) }}" style="color: inherit;">{{ $featured->title }}</a></h2>
                        <p>{{ Str::limit($featured->excerpt, 180) }}</p>
                        <a class="btn btn-brand mt-2" href="{{ route('blog.show', $featured) }}">Read featured article <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </article>
            @endif

            @if ($posts->isNotEmpty())
                <div class="blog-grid">
                    @foreach ($posts as $post)
                        @include('partials.blog-card', ['post' => $post])
                    @endforeach
                </div>
                <div class="d-flex justify-content-center mt-5">
                    {{ $posts->links() }}
                </div>
            @else
                <div class="empty-state">
                    <i class="bi bi-journal-x" aria-hidden="true"></i>
                    <h3>{{ request('q') || request('category') ? 'No articles match your search' : 'No articles published yet' }}</h3>
                    <p>{{ request('q') || request('category') ? 'Try a different keyword or browse all categories.' : 'Check back soon — new insights are on the way.' }}</p>
                    @if (request('q') || request('category'))
                        <a class="btn btn-outline-brand mt-3" href="{{ route('blog.index') }}">Clear filters</a>
                    @endif
                </div>
            @endif
        </div>
    </section>

    <section class="cta-section">
        <div class="container">
            <div class="cta-panel reveal">
                <div class="cta-content">
                    <div>
                        <span class="eyebrow eyebrow-light">Need help applying this?</span>
                        <h2>Reading is useful. Doing is better.</h2>
                        <p>If an article raised a question about your own product, we are happy to talk it through.</p>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Talk to our team <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
