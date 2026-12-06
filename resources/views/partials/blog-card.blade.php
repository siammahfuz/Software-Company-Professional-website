@php
    $image = $post->featured_image ? media_url($post->featured_image) : asset('assets/images/placeholder.svg');
    $date = $post->published_at?->format('M j, Y');
@endphp
<article class="blog-card reveal">
    <div class="blog-media">
        @if ($post->category)
            <span class="blog-cat">{{ $post->category->name }}</span>
        @endif
        <a href="{{ route('blog.show', $post) }}" aria-label="Read {{ $post->title }}">
            <img src="{{ $image }}" alt="{{ $post->title }}" loading="lazy" width="600" height="375">
        </a>
    </div>
    <div class="blog-body">
        <div class="blog-meta">
            <span><i class="bi bi-calendar3" aria-hidden="true"></i> {{ $date }}</span>
            <span><i class="bi bi-clock" aria-hidden="true"></i> {{ $post->reading_time }} min read</span>
        </div>
        <h3><a href="{{ route('blog.show', $post) }}">{{ $post->title }}</a></h3>
        <p>{{ Str::limit($post->excerpt, 130) }}</p>
        <a class="card-link" href="{{ route('blog.show', $post) }}">
            Read article <i class="bi bi-arrow-right" aria-hidden="true"></i>
        </a>
    </div>
</article>
