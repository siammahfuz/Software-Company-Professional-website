@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['FAQ' => null]])
            <span class="eyebrow">Frequently asked questions</span>
            <h1>Answers before you commit.</h1>
            <p>Straight answers about working with Creative Brights Technology — scope, pricing, technologies, ownership and support.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="faq-layout">
                <aside class="faq-aside reveal">
                    <span class="eyebrow">Need more detail?</span>
                    <h2>We are happy to explain.</h2>
                    <p>If your question is not covered here, send it to us and we will answer it directly — no automated sales sequence.</p>
                    <div class="contact-mini">
                        <h3>Talk to a human</h3>
                        <p>Email, phone or WhatsApp. Choose whichever is easiest for you.</p>
                        <a href="{{ route('contact') }}">Contact our team <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                    <div class="sidebar-card mt-4">
                        <h3>Useful links</h3>
                        <nav class="sidebar-links" aria-label="Useful links">
                            <a href="{{ route('services.index') }}">Our services <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                            <a href="{{ route('process') }}">Our process <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                            <a href="{{ route('projects.index') }}">Portfolio <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                            <a href="{{ route('contact') }}">Start a project <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                        </nav>
                    </div>
                </aside>

                <div class="reveal reveal-delay-1">
                    @forelse ($faqGroups as $category => $faqs)
                        <div class="mb-5">
                            <h2 class="mb-3" style="font-size: 1.3rem;">{{ $category }}</h2>
                            <div class="accordion accordion-cb" id="faqGroup{{ Str::slug($category) }}">
                                @foreach ($faqs as $index => $faq)
                                    <div class="accordion-item">
                                        <h3 class="accordion-header">
                                            <button class="accordion-button {{ $index !== 0 ? 'collapsed' : '' }}" type="button"
                                                data-bs-toggle="collapse" data-bs-target="#faq{{ $faq->id }}"
                                                aria-expanded="{{ $index === 0 ? 'true' : 'false' }}" aria-controls="faq{{ $faq->id }}">
                                                {{ $faq->question }}
                                            </button>
                                        </h3>
                                        <div id="faq{{ $faq->id }}" class="accordion-collapse collapse {{ $index === 0 ? 'show' : '' }}"
                                             data-bs-parent="#faqGroup{{ Str::slug($category) }}">
                                            <div class="accordion-body">{{ $faq->answer }}</div>
                                        </div>
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    @empty
                        <div class="empty-state">
                            <i class="bi bi-question-circle" aria-hidden="true"></i>
                            <h3>No FAQs published yet</h3>
                            <p>Please contact us directly and we will answer your question.</p>
                        </div>
                    @endforelse
                </div>
            </div>
        </div>
    </section>

    <section class="cta-section">
        <div class="container">
            <div class="cta-panel reveal">
                <div class="cta-content">
                    <div>
                        <span class="eyebrow eyebrow-light">Still deciding?</span>
                        <h2>Ask us anything.</h2>
                        <p>Share your question or requirement. We will reply with a clear, useful answer.</p>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Ask a question <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
