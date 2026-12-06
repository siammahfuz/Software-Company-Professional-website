@php $items = $items ?? []; @endphp
<nav class="breadcrumb-cb" aria-label="Breadcrumb">
    <a href="{{ route('home') }}">Home</a>
    @foreach ($items as $label => $url)
        <i class="bi bi-chevron-right" aria-hidden="true"></i>
        @if ($url && ! $loop->last)
            <a href="{{ $url }}">{{ $label }}</a>
        @else
            <span aria-current="page">{{ $label }}</span>
        @endif
    @endforeach
</nav>
