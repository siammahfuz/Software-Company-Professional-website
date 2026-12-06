@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['Services' => null]])
            <span class="eyebrow">Our services</span>
            <h1>Digital capabilities for every stage of your business.</h1>
            <p>Whether you need a high-performing website, a custom application or a complete operational system, we bring the strategy, design and engineering together.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="section-head centered reveal">
                <span class="eyebrow">End-to-end delivery</span>
                <h2>Choose a service, or combine several.</h2>
                <p>Most engagements combine strategy, design, development and ongoing support. Each service below can also be engaged independently.</p>
            </div>
            <div class="services-grid">
                @foreach ($services as $index => $service)
                    @include('partials.service-card', ['service' => $service, 'index' => $index + 1])
                @endforeach
            </div>
        </div>
    </section>

    <section class="section bg-soft">
        <div class="container">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6 reveal">
                    <span class="eyebrow">How we choose the right approach</span>
                    <h2>Not every problem needs a custom platform.</h2>
                    <p>We start with your objective, not a pre-selected technology. Sometimes a focused website is the right answer. Sometimes an off-the-shelf tool, integrated properly, is more sensible than a new build. We will tell you which is which.</p>
                    <div class="intro-points">
                        <div class="intro-point">
                            <i class="bi bi-search" aria-hidden="true"></i>
                            <div><strong>Discovery before estimates</strong><span>We scope enough to give you a realistic proposal, not a guess.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-puzzle" aria-hidden="true"></i>
                            <div><strong>Integration-aware design</strong><span>Payments, CRM, accounting and messaging are planned from the start.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-arrow-repeat" aria-hidden="true"></i>
                            <div><strong>Support after launch</strong><span>Maintenance, monitoring and improvements are available when you need them.</span></div>
                        </div>
                    </div>
                    <a class="btn btn-brand" href="{{ route('contact') }}">Discuss your requirements <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                </div>
                <div class="col-lg-6">
                    <div class="stats-band reveal reveal-delay-1" style="background: linear-gradient(120deg, #071b3a, #0a2b5e);">
                        <h3 class="text-light mb-3" style="font-size:1.35rem;">A typical engagement</h3>
                        <div class="process-single" style="padding-top:6px;">
                            <div class="p-num">01</div>
                            <div class="p-body"><h3 class="text-light">Discovery call</h3><p class="text-light-soft">Goals, users, constraints and a realistic first release.</p></div>
                        </div>
                        <div class="process-single">
                            <div class="p-num">02</div>
                            <div class="p-body"><h3 class="text-light">Written proposal</h3><p class="text-light-soft">Scope, milestones, timeline and investment.</p></div>
                        </div>
                        <div class="process-single">
                            <div class="p-num">03</div>
                            <div class="p-body"><h3 class="text-light">Delivery &amp; launch</h3><p class="text-light-soft">Reviewable increments, testing and handover.</p></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="cta-section">
        <div class="container">
            <div class="cta-panel reveal">
                <div class="cta-content">
                    <div>
                        <span class="eyebrow eyebrow-light">Next step</span>
                        <h2>Tell us what you are trying to build.</h2>
                        <p>We will help you identify the right scope, the right technology and a sensible path to launch.</p>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Start a conversation <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
