@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['Services' => route('services.index'), $service->title => null]])
            <div class="service-hero-icon"><i class="bi {{ $service->icon ?: 'bi-code-slash' }}" aria-hidden="true"></i></div>
            <span class="eyebrow">{{ $service->tagline ?: 'Service' }}</span>
            <h1>{{ $service->title }}</h1>
            <p>{{ $service->excerpt }}</p>
            <div class="hero-actions mt-4">
                <a class="btn btn-white" href="{{ route('contact') }}#contact-form">Discuss this service <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                <a class="btn btn-ghost-light" href="{{ route('projects.index') }}">See related work</a>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="detail-layout">
                <div>
                    <div class="detail-block prose reveal">
                        {!! \App\Support\HtmlSanitizer::clean($service->description) !!}
                    </div>

                    @if (! empty($service->challenges))
                        <div class="detail-block reveal">
                            <h2>Challenges we solve</h2>
                            <div class="challenge-grid">
                                @foreach ($service->challenges as $challenge)
                                    <div class="challenge-item">
                                        <i class="bi bi-exclamation-triangle" aria-hidden="true"></i>
                                        <span>{{ $challenge }}</span>
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    @endif

                    @if (! empty($service->solutions))
                        <div class="detail-block reveal">
                            <h2>How we address them</h2>
                            <div class="challenge-grid">
                                @foreach ($service->solutions as $solution)
                                    <div class="challenge-item solution-item">
                                        <i class="bi bi-check-circle" aria-hidden="true"></i>
                                        <span>{{ $solution }}</span>
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    @endif

                    @if (! empty($service->features))
                        <div class="detail-block reveal">
                            <h2>What is included</h2>
                            <div class="feature-checks">
                                @foreach ($service->features as $feature)
                                    <div class="feature-check">
                                        <i class="bi bi-check2-circle" aria-hidden="true"></i>
                                        <span>{{ $feature }}</span>
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    @endif

                    @if (! empty($service->technologies))
                        <div class="detail-block reveal">
                            <h2>Technologies</h2>
                            <div class="tech-pills">
                                @foreach ($service->technologies as $tech)
                                    <span class="tech-pill">{{ $tech }}</span>
                                @endforeach
                            </div>
                        </div>
                    @endif

                    <div class="detail-block reveal">
                        <h2>Our development workflow</h2>
                        <div class="row g-3">
                            @foreach ([
                                ['01', 'Discover', 'We clarify the business problem, users, constraints and success measures before proposing a solution.'],
                                ['02', 'Design', 'We map the experience and validate the important flows before development begins.'],
                                ['03', 'Build', 'Development proceeds in reviewable increments with staging access and regular updates.'],
                                ['04', 'Launch & support', 'We test, deploy, train your team and remain available for improvements after go-live.'],
                            ] as $step)
                                <div class="col-sm-6">
                                    <div class="step-card h-100">
                                        <span class="process-dot mb-3">{{ $step[0] }}</span>
                                        <h3>{{ $step[1] }}</h3>
                                        <p>{{ $step[2] }}</p>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                    </div>

                    @if (! empty($service->faqs))
                        <div class="detail-block reveal">
                            <h2>{{ $service->title }} FAQs</h2>
                            <div class="accordion accordion-cb" id="serviceFaq">
                                @foreach ($service->faqs as $index => $faq)
                                    <div class="accordion-item">
                                        <h3 class="accordion-header">
                                            <button class="accordion-button {{ $index !== 0 ? 'collapsed' : '' }}" type="button"
                                                data-bs-toggle="collapse" data-bs-target="#serviceFaq{{ $index }}"
                                                aria-expanded="{{ $index === 0 ? 'true' : 'false' }}" aria-controls="serviceFaq{{ $index }}">
                                                {{ $faq['question'] ?? '' }}
                                            </button>
                                        </h3>
                                        <div id="serviceFaq{{ $index }}" class="accordion-collapse collapse {{ $index === 0 ? 'show' : '' }}" data-bs-parent="#serviceFaq">
                                            <div class="accordion-body">{{ $faq['answer'] ?? '' }}</div>
                                        </div>
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    @endif
                </div>

                <aside class="page-sidebar">
                    <div class="sidebar-card">
                        <h3>All services</h3>
                        <nav class="sidebar-links" aria-label="Services">
                            @foreach ($otherServices as $other)
                                <a href="{{ route('services.show', $other) }}">
                                    {{ $other->title }} <i class="bi bi-arrow-right" aria-hidden="true"></i>
                                </a>
                            @endforeach
                            <a href="{{ route('services.index') }}" class="fw-semibold">View all services <i class="bi bi-grid" aria-hidden="true"></i></a>
                        </nav>
                    </div>

                    <div class="sidebar-card sidebar-cta">
                        <h3>Ready to move forward?</h3>
                        <p>Tell us about your project and we will respond with a clear, no-obligation next step.</p>
                        <a class="btn btn-brand" href="{{ route('contact') }}">Get a proposal <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                        <div class="sidebar-contact">
                            <a href="mailto:{{ company_email() }}"><i class="bi bi-envelope" aria-hidden="true"></i> {{ company_email() }}</a>
                            <a href="tel:{{ preg_replace('/\s+/', '', company_phone()) }}"><i class="bi bi-telephone" aria-hidden="true"></i> {{ company_phone() }}</a>
                            <a href="https://wa.me/{{ company_whatsapp() }}" target="_blank" rel="noopener"><i class="bi bi-whatsapp" aria-hidden="true"></i> WhatsApp us</a>
                        </div>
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
                        <span class="eyebrow eyebrow-light">Let's scope it properly</span>
                        <h2>Start with a conversation, not a contract.</h2>
                        <p>We will help you understand what is realistic, what it will take and where the risks are.</p>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Book a discovery call <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
