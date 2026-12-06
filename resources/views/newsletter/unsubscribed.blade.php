@extends('layouts.app')

@section('content')
    <section class="section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-7">
                    <div class="contact-form-panel text-center reveal" style="padding: clamp(36px, 6vw, 64px);">
                        <span class="service-icon mx-auto mb-3"><i class="bi bi-envelope-check" aria-hidden="true"></i></span>
                        <h1 class="mb-3" style="font-size: clamp(1.6rem, 3vw, 2.2rem);">You have been unsubscribed</h1>
                        <p class="mb-4">
                            @if ($email)
                                {{ $email }} has been removed from our newsletter list. You will not receive further marketing emails from us.
                            @else
                                This unsubscribe link is no longer valid, or the subscription has already been removed.
                            @endif
                        </p>
                        <p class="text-muted mb-4" style="font-size:.86rem;">
                            Changed your mind? You can subscribe again at any time from the footer of our website. Transactional emails related to active projects are separate from the newsletter.
                        </p>
                        <div class="d-flex flex-wrap gap-3 justify-content-center">
                            <a class="btn btn-brand" href="{{ route('home') }}">Return home <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                            <a class="btn btn-outline-brand" href="{{ route('contact') }}">Contact us</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
