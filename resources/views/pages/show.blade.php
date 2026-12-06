@extends('layouts.app')

@php
    $footerPages = $footerPages ?? \App\Models\Page::published()
        ->where('show_in_footer', true)
        ->orderBy('title')
        ->get();
@endphp

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => [$page->title => null]])
            <span class="eyebrow">Legal &amp; policies</span>
            <h1>{{ $page->title }}</h1>
            <p>{{ $page->meta_description ?: 'Published information for visitors and clients of ' . company_name() . '.' }}</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="detail-layout">
                <div class="detail-block prose reveal">
                    {!! \App\Support\HtmlSanitizer::clean($page->content) !!}
                    <hr class="my-4">
                    <p class="text-muted" style="font-size:.8rem;">
                        Last published {{ $page->updated_at?->format('F j, Y') }}. If you have questions about this page, contact
                        <a href="mailto:{{ company_email() }}">{{ company_email() }}</a>.
                    </p>
                </div>

                <aside class="page-sidebar">
                    <div class="sidebar-card">
                        <h3>Other policies</h3>
                        <nav class="sidebar-links" aria-label="Legal pages">
                            @foreach ($footerPages as $item)
                                @if ($item->id !== $page->id)
                                    <a href="{{ url($item->slug) }}">{{ $item->title }} <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                                @endif
                            @endforeach
                            <a href="{{ route('contact') }}">Contact us <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                        </nav>
                    </div>

                    <div class="sidebar-card sidebar-cta">
                        <h3>Questions about your data?</h3>
                        <p>Email us and we will respond with a clear answer about how your information is handled.</p>
                        <a class="btn btn-brand" href="mailto:{{ company_email() }}">Email our team <i class="bi bi-envelope" aria-hidden="true"></i></a>
                    </div>
                </aside>
            </div>
        </div>
    </section>
@endsection
