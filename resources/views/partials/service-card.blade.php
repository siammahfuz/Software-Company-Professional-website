@php $index = $index ?? null; @endphp
<article class="service-card reveal {{ $index ? 'reveal-delay-' . (($index - 1) % 3 + 1) : '' }}">
    @if ($index)
        <span class="service-number">{{ str_pad($index, 2, '0', STR_PAD_LEFT) }}</span>
    @endif
    <div class="service-icon">
        <i class="bi {{ $service->icon ?: 'bi-code-slash' }}" aria-hidden="true"></i>
    </div>
    <h3><a href="{{ route('services.show', $service) }}">{{ $service->title }}</a></h3>
    <p>{{ $service->excerpt }}</p>
    <a class="card-link" href="{{ route('services.show', $service) }}">
        Explore service <i class="bi bi-arrow-right" aria-hidden="true"></i>
    </a>
</article>
