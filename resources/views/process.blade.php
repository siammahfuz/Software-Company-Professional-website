@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['Process' => null]])
            <span class="eyebrow">Our process</span>
            <h1>A delivery model designed to reduce risk and keep you informed.</h1>
            <p>Good software is rarely the result of a single brilliant idea. It comes from structured discovery, honest scope decisions and short feedback loops. This is how we work.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-4 reveal">
                    <span class="eyebrow">Principles</span>
                    <h2>Visible progress from the first week.</h2>
                    <p>You should never have to wonder what is happening on your project. We agree the plan, share the work as it develops and make decisions together before they become expensive.</p>
                    <div class="intro-points mt-4">
                        <div class="intro-point">
                            <i class="bi bi-calendar-check" aria-hidden="true"></i>
                            <div><strong>Milestones, not black boxes</strong><span>Clear deliverables and review points throughout.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-phone" aria-hidden="true"></i>
                            <div><strong>Direct communication</strong><span>Regular updates and access to the people doing the work.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-check2-square" aria-hidden="true"></i>
                            <div><strong>Acceptance criteria first</strong><span>We agree what "done" means before development starts.</span></div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-8">
                    @php
                        $stages = [
                            ['01', 'Discovery &amp; definition', 'We start with a structured conversation about your business, users, constraints and objectives. The output is a shared understanding of the problem, a prioritised scope and a realistic first release.', 'Goals, requirements, success measures'],
                            ['02', 'Proposal &amp; planning', 'You receive a written proposal covering scope, milestones, assumptions, timeline and investment. Once approved, we agree the delivery plan, communication rhythm and review process.', 'Written proposal, delivery plan'],
                            ['03', 'UI/UX design', 'Where design is in scope, we map the key user journeys and produce interface designs for review. Important flows are validated before engineering begins.', 'User flows, wireframes, UI design'],
                            ['04', 'Development', 'Development proceeds in reviewable increments. You can see working software on a staging environment and provide feedback while changes are still inexpensive.', 'Working software, staging access'],
                            ['05', 'Quality assurance', 'We test functionality, responsive layout, form validation, error handling, security basics and browser compatibility before release. Issues are fixed before launch.', 'Tested release candidate'],
                            ['06', 'Deployment', 'We prepare the production environment, deploy the release, verify configuration, redirects, forms and tracking, and confirm the live site is stable before handover.', 'Live deployment, launch checklist'],
                            ['07', 'Maintenance &amp; support', 'After launch we remain available for monitoring, fixes, improvements and planned enhancements. Documentation and admin training make day-to-day operation straightforward.', 'Ongoing support, documentation, training'],
                        ];
                    @endphp
                    <div class="process-track">
                        @foreach ($stages as $stage)
                            <div class="process-single reveal">
                                <div class="p-num">{{ $stage[0] }}</div>
                                <div class="p-body">
                                    <h3>{!! $stage[1] !!}</h3>
                                    <p>{!! $stage[2] !!}</p>
                                    <span class="p-deliverables"><i class="bi bi-check2" aria-hidden="true"></i> {!! $stage[3] !!}</span>
                                </div>
                            </div>
                        @endforeach
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="section bg-soft">
        <div class="container">
            <div class="section-head centered reveal">
                <span class="eyebrow">Working together</span>
                <h2>What we need from you.</h2>
                <p>Great outcomes depend on both sides. Here is what helps a project run smoothly.</p>
            </div>
            <div class="value-grid">
                <div class="value-card reveal">
                    <span class="v-num">01</span>
                    <i class="bi bi-person-badge" aria-hidden="true"></i>
                    <h3>A decision maker</h3>
                    <p>A single point of contact who can approve scope, designs and releases without long delays.</p>
                </div>
                <div class="value-card reveal reveal-delay-1">
                    <span class="v-num">02</span>
                    <i class="bi bi-chat-dots" aria-hidden="true"></i>
                    <h3>Timely feedback</h3>
                    <p>Consolidated feedback at agreed review points keeps momentum and protects the timeline.</p>
                </div>
                <div class="value-card reveal reveal-delay-2">
                    <span class="v-num">03</span>
                    <i class="bi bi-file-earmark-text" aria-hidden="true"></i>
                    <h3>Accurate content</h3>
                    <p>Final copy, images and business rules supplied when needed, so the build reflects reality.</p>
                </div>
            </div>
        </div>
    </section>

    @if ($faqs->isNotEmpty())
        <section class="section">
            <div class="container">
                <div class="faq-layout">
                    <div class="faq-aside reveal">
                        <span class="eyebrow">Questions</span>
                        <h2>Process and engagement FAQs.</h2>
                        <p>Common questions about starting, scoping and running a project with us.</p>
                        <div class="contact-mini">
                            <h3>Have a different question?</h3>
                            <p>Send us the details and we will reply with a clear answer.</p>
                            <a href="{{ route('contact') }}">Contact the team <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                        </div>
                    </div>
                    <div class="reveal reveal-delay-1">
                        <div class="accordion accordion-cb" id="processFaq">
                            @foreach ($faqs as $index => $faq)
                                <div class="accordion-item">
                                    <h3 class="accordion-header">
                                        <button class="accordion-button {{ $index !== 0 ? 'collapsed' : '' }}" type="button"
                                            data-bs-toggle="collapse" data-bs-target="#processFaq{{ $faq->id }}"
                                            aria-expanded="{{ $index === 0 ? 'true' : 'false' }}" aria-controls="processFaq{{ $faq->id }}">
                                            {{ $faq->question }}
                                        </button>
                                    </h3>
                                    <div id="processFaq{{ $faq->id }}" class="accordion-collapse collapse {{ $index === 0 ? 'show' : '' }}" data-bs-parent="#processFaq">
                                        <div class="accordion-body">{{ $faq->answer }}</div>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                        <a class="btn btn-outline-brand mt-3" href="{{ route('faq') }}">View all FAQs <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </section>
    @endif

    <section class="cta-section">
        <div class="container">
            <div class="cta-panel reveal">
                <div class="cta-content">
                    <div>
                        <span class="eyebrow eyebrow-light">Ready when you are</span>
                        <h2>Start with a discovery conversation.</h2>
                        <p>No obligation, no sales pressure. Tell us what you need and we will tell you what is realistic.</p>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Book a discovery call <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
