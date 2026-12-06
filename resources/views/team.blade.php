@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['Team' => null]])
            <span class="eyebrow">Our team</span>
            <h1>The people behind the work.</h1>
            <p>A multidisciplinary team of leaders, developers, designers and strategists based in Dhaka, working with clients around the world.</p>
        </div>
    </section>

    @if ($leadership->isNotEmpty())
        <section class="section">
            <div class="container">
                <div class="section-head centered reveal">
                    <span class="eyebrow">Leadership</span>
                    <h2>Accountable from first call to final handover.</h2>
                    <p>Our leadership team stays close to client work, delivery quality and the long-term direction of the company.</p>
                </div>
                <div class="team-grid">
                    @foreach ($leadership as $member)
                        @include('partials.team-card', ['member' => $member])
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    @if ($members->isNotEmpty())
        <section class="section bg-soft">
            <div class="container">
                <div class="section-head centered reveal">
                    <span class="eyebrow">Specialists</span>
                    <h2>Designers, developers and marketers.</h2>
                    <p>The people who turn requirements into working software and help it reach the right audience.</p>
                </div>
                <div class="team-grid">
                    @foreach ($members as $member)
                        @include('partials.team-card', ['member' => $member])
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    <section class="section">
        <div class="container">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6 reveal">
                    <span class="eyebrow">How we collaborate</span>
                    <h2>Small enough to care, experienced enough to deliver.</h2>
                    <p>You will work directly with the people building your product. That means fewer layers of account management, faster decisions and a team that understands the details of your business.</p>
                    <div class="intro-points mt-4">
                        <div class="intro-point">
                            <i class="bi bi-globe2" aria-hidden="true"></i>
                            <div><strong>Remote-first, internationally minded</strong><span>Clear communication rhythms across timezones.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-people" aria-hidden="true"></i>
                            <div><strong>Cross-functional by design</strong><span>Design, engineering and marketing working together.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-mortarboard" aria-hidden="true"></i>
                            <div><strong>Continuous improvement</strong><span>We review delivery, learn from each project and raise the bar.</span></div>
                        </div>
                    </div>
                    <a class="btn btn-brand mt-3" href="{{ route('contact') }}">Work with our team <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                </div>
                <div class="col-lg-6">
                    <div class="row g-4">
                        @foreach ([
                            ['bi-code-slash', 'Engineering', 'Laravel, PHP, JavaScript, Vue.js, MySQL and modern frontend tooling.'],
                            ['bi-palette', 'Design', 'Product design, UI/UX, design systems and accessible interfaces.'],
                            ['bi-graph-up', 'Growth', 'Technical SEO, content strategy and digital marketing support.'],
                            ['bi-diagram-3', 'Delivery', 'Scoping, planning, QA and launch coordination.'],
                        ] as $index => $capability)
                            <div class="col-sm-6 reveal {{ $index ? 'reveal-delay-' . min($index, 3) : '' }}">
                                <div class="value-card h-100">
                                    <i class="bi {{ $capability[0] }}" aria-hidden="true"></i>
                                    <h3>{{ $capability[1] }}</h3>
                                    <p>{{ $capability[2] }}</p>
                                </div>
                            </div>
                        @endforeach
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
                        <span class="eyebrow eyebrow-light">Join us or work with us</span>
                        <h2>Good people make good products.</h2>
                        <p>If you are interested in working with our team — as a client or a collaborator — we would like to hear from you.</p>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Get in touch <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
