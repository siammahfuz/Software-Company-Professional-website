@extends('layouts.app')

@section('content')
    <section class="error-page">
        <div class="container">
            <div class="error-code">404</div>
            <h1>This page could not be found.</h1>
            <p>The link may be broken, or the page may have moved. Let us help you get back on track.</p>
            <div class="d-flex flex-wrap gap-3 justify-content-center">
                <a class="btn btn-brand" href="{{ route('home') }}">Back to home <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                <a class="btn btn-outline-brand" href="{{ route('contact') }}">Contact us</a>
            </div>
            <div class="mt-5">
                <p class="text-muted mb-2" style="font-size:.82rem;">Popular pages</p>
                <div class="d-flex flex-wrap gap-2 justify-content-center">
                    <a class="filter-pill" href="{{ route('services.index') }}">Services</a>
                    <a class="filter-pill" href="{{ route('projects.index') }}">Portfolio</a>
                    <a class="filter-pill" href="{{ route('blog.index') }}">Insights</a>
                    <a class="filter-pill" href="{{ route('faq') }}">FAQ</a>
                    <a class="filter-pill" href="{{ route('team') }}">Team</a>
                </div>
            </div>
        </div>
    </section>
@endsection
