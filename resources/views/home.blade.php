@extends('layouts.app')

@section('content')
    {{-- HERO --}}
    <section class="hero">
        <div class="hero-grid" aria-hidden="true"></div>
        <div class="hero-beam" aria-hidden="true"></div>
        <div class="container">
            <div class="hero-inner">
                <div class="hero-copy">
                    <span class="hero-badge">
                        <span class="badge-dot"><i class="bi bi-stars" aria-hidden="true"></i></span>
                        Custom software, engineered with care
                    </span>
                    <h1>
                        Digital products that
                        <span class="line-2 text-gradient">move your business forward.</span>
                    </h1>
                    <p class="hero-sub">
                        We design and build custom websites, web applications and business platforms that solve real operational problems — and create measurable value for ambitious organisations worldwide.
                    </p>
                    <div class="hero-actions">
                        <a class="btn btn-brand btn-lg" href="{{ route('contact') }}#contact-form">
                            Start a project <i class="bi bi-arrow-right" aria-hidden="true"></i>
                        </a>
                        <a class="btn btn-ghost-light btn-lg" href="{{ route('projects.index') }}">
                            Explore our work <i class="bi bi-grid-1x2" aria-hidden="true"></i>
                        </a>
                    </div>
                    <div class="hero-proof">
                        <div class="hero-proof-item">
                            <i class="bi bi-layers-half" aria-hidden="true"></i>
                            <div><strong>{{ $counts['services'] }} specialist services</strong>From websites to business systems</div>
                        </div>
                        <div class="hero-proof-item">
                            <i class="bi bi-globe2" aria-hidden="true"></i>
                            <div><strong>International delivery</strong>Clients across {{ $counts['markets'] }} markets</div>
                        </div>
                        <div class="hero-proof-item">
                            <i class="bi bi-shield-check" aria-hidden="true"></i>
                            <div><strong>Laravel-first engineering</strong>Secure, maintainable foundations</div>
                        </div>
                    </div>
                </div>

                <div class="hero-visual" aria-hidden="true">
                    <div class="hero-glow"></div>
                    <div class="hero-orb"></div>
                    <div class="dash-window">
                        <div class="dash-top">
                            <span class="dot"></span><span class="dot"></span><span class="dot"></span>
                            <div class="dash-url"><i class="bi bi-lock-fill"></i> creativebrightstechnology.com/delivery</div>
                        </div>
                        <div class="dash-body">
                            <div class="dash-sidebar">
                                <div class="dash-brand"><span></span><i></i></div>
                                <div class="dash-menu-item active"><b></b><span></span></div>
                                <div class="dash-menu-item"><b></b><span></span></div>
                                <div class="dash-menu-item"><b></b><span></span></div>
                                <div class="dash-menu-item"><b></b><span></span></div>
                                <div class="dash-menu-item"><b></b><span></span></div>
                                <div class="dash-menu-item"><b></b><span></span></div>
                            </div>
                            <div class="dash-main">
                                <div class="dash-heading">
                                    <div><h5>Delivery overview</h5><small>Product engineering workspace</small></div>
                                    <span class="dash-pill">Live</span>
                                </div>
                                <div class="dash-stats">
                                    <div class="dash-stat"><small>Discovery</small><strong>Aligned</strong><em>✓</em></div>
                                    <div class="dash-stat"><small>Build</small><strong>Active</strong><em>●</em></div>
                                    <div class="dash-stat"><small>QA</small><strong>Passing</strong><em>✓</em></div>
                                </div>
                                <div class="dash-chart">
                                    <div class="dash-chart-head"><span>Sprint velocity</span><span>Last 8 sprints</span></div>
                                    <div class="dash-bars">
                                        <span style="height: 42%"></span>
                                        <span style="height: 58%"></span>
                                        <span style="height: 50%"></span>
                                        <span style="height: 72%"></span>
                                        <span style="height: 62%"></span>
                                        <span style="height: 84%"></span>
                                        <span style="height: 74%"></span>
                                        <span style="height: 94%"></span>
                                    </div>
                                </div>
                                <div class="dash-list">
                                    <div class="dash-list-row"><b></b><span></span><em>Done</em></div>
                                    <div class="dash-list-row"><b></b><span></span><em>Done</em></div>
                                    <div class="dash-list-row"><b></b><span></span><em>Review</em></div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="float-card fc-1">
                        <span class="fc-icon"><i class="bi bi-code-slash"></i></span>
                        <div><strong>Clean architecture</strong><small>Laravel · MySQL · Vue</small></div>
                    </div>
                    <div class="float-card fc-2">
                        <span class="fc-icon"><i class="bi bi-phone"></i></span>
                        <div><strong>Responsive by default</strong><small>Every screen, every device</small></div>
                    </div>
                    <div class="float-card fc-3">
                        <span class="fc-icon"><i class="bi bi-shield-check"></i></span>
                        <div><strong>Secure foundations</strong><small>Validated, tested, maintained</small></div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    {{-- TRUST BAR --}}
    <div class="trust-bar">
        <div class="container">
            <div class="trust-inner">
                <span class="trust-label">Working with clients in</span>
                <div class="trust-markets">
                    <span class="trust-market"><i class="bi bi-geo-alt" aria-hidden="true"></i> United States</span>
                    <span class="trust-market"><i class="bi bi-geo-alt" aria-hidden="true"></i> United Kingdom</span>
                    <span class="trust-market"><i class="bi bi-geo-alt" aria-hidden="true"></i> Australia</span>
                    <span class="trust-market"><i class="bi bi-geo-alt" aria-hidden="true"></i> Canada</span>
                    <span class="trust-market"><i class="bi bi-geo-alt" aria-hidden="true"></i> Europe</span>
                    <span class="trust-market"><i class="bi bi-geo-alt" aria-hidden="true"></i> Bangladesh</span>
                </div>
            </div>
        </div>
    </div>

    {{-- INTRO --}}
    <section class="section">
        <div class="container">
            <div class="intro-grid">
                <div class="intro-copy reveal">
                    <span class="eyebrow">Who we are</span>
                    <h2>A technology partner, not just a development vendor.</h2>
                    <p>
                        Creative Brights Technology is an international software development and digital solutions company based in Dhaka, Bangladesh. We work with founders, marketing leaders and operations teams to turn business requirements into reliable digital products.
                    </p>
                    <p>
                        Our approach combines thoughtful product design with disciplined engineering. We ask the difficult questions early, define success clearly, and build systems your team can operate and extend long after launch.
                    </p>
                    <div class="intro-points">
                        <div class="intro-point">
                            <i class="bi bi-bullseye" aria-hidden="true"></i>
                            <div><strong>Business-first thinking</strong><span>Every feature is tied to a measurable outcome.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-diagram-3" aria-hidden="true"></i>
                            <div><strong>Senior, end-to-end delivery</strong><span>Strategy, design, engineering, QA and launch under one team.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-arrow-repeat" aria-hidden="true"></i>
                            <div><strong>Built for the long term</strong><span>Maintainable code, documentation and a clean handover.</span></div>
                        </div>
                    </div>
                    <a class="btn btn-outline-brand" href="{{ route('about') }}">
                        More about us <i class="bi bi-arrow-right" aria-hidden="true"></i>
                    </a>
                </div>

                <div class="intro-visual reveal reveal-delay-1">
                    <div class="intro-panel">
                        <h3>Engineering digital excellence.</h3>
                        <p>Our capabilities in numbers — and the people behind them.</p>
                        <div class="intro-metrics">
                            <div class="intro-metric"><strong>{{ $counts['services'] }}</strong><span>Specialist services</span></div>
                            <div class="intro-metric"><strong>{{ $counts['projects'] }}</strong><span>Portfolio systems</span></div>
                            <div class="intro-metric"><strong>{{ $counts['team'] }}</strong><span>Team specialists</span></div>
                            <div class="intro-metric"><strong>{{ $counts['markets'] }}</strong><span>Client markets</span></div>
                        </div>
                    </div>
                    <div class="intro-experience">
                        <span class="ie-number"><i class="bi bi-globe-americas" aria-hidden="true"></i></span>
                        <div>
                            <strong>Remote-first, globally minded</strong>
                            <span>Timezone-aware collaboration</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    {{-- SERVICES --}}
    <section class="section bg-soft">
        <div class="container">
            <div class="section-head centered reveal">
                <span class="eyebrow">What we do</span>
                <h2>Capabilities that cover the full product lifecycle.</h2>
                <p>From a first marketing website to a complex operational platform, our services are designed to work together — or independently, when you need a specialist team.</p>
            </div>
            <div class="services-grid">
                @foreach ($featuredServices as $index => $service)
                    @include('partials.service-card', ['service' => $service, 'index' => $index + 1])
                @endforeach
            </div>
            <div class="services-more">
                <a class="btn btn-outline-brand" href="{{ route('services.index') }}">
                    View all {{ $counts['services'] }} services <i class="bi bi-arrow-right" aria-hidden="true"></i>
                </a>
            </div>
        </div>
    </section>

    {{-- PROJECTS --}}
    <section class="section">
        <div class="container">
            <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4">
                <div class="section-head reveal" style="margin-bottom: 0;">
                    <span class="eyebrow">Selected work</span>
                    <h2>Systems built to solve real problems.</h2>
                    <p>Explore a selection of platforms from our portfolio, with source code available on GitHub where published.</p>
                </div>
                <a class="btn btn-outline-brand reveal" href="{{ route('projects.index') }}">
                    All projects <i class="bi bi-arrow-right" aria-hidden="true"></i>
                </a>
            </div>
            <div class="projects-grid">
                @foreach ($featuredProjects as $project)
                    @include('partials.project-card', ['project' => $project])
                @endforeach
            </div>
        </div>
    </section>

    {{-- DARK FEATURE --}}
    <section class="feature-dark">
        <div class="container">
            <div class="row g-5 align-items-center">
                <div class="col-lg-6">
                    <span class="eyebrow eyebrow-light">Why Creative Brights</span>
                    <h2>Engineering discipline behind every build.</h2>
                    <p class="text-light-soft">We treat software as a long-term business asset. That means clear architecture, deliberate security, honest testing and documentation your team can rely on.</p>
                    <ul class="feature-list list-unstyled">
                        <li><i class="bi bi-check-circle-fill" aria-hidden="true"></i> Requirements and acceptance criteria agreed before development</li>
                        <li><i class="bi bi-check-circle-fill" aria-hidden="true"></i> Staging environments for review throughout delivery</li>
                        <li><i class="bi bi-check-circle-fill" aria-hidden="true"></i> Security, performance and accessibility considered from day one</li>
                        <li><i class="bi bi-check-circle-fill" aria-hidden="true"></i> Full source-code ownership and a structured handover</li>
                    </ul>
                    <a class="btn btn-white mt-4" href="{{ route('process') }}">
                        See how we work <i class="bi bi-arrow-right" aria-hidden="true"></i>
                    </a>
                </div>
                <div class="col-lg-6">
                    <div class="feature-grid">
                        <div class="feature-card reveal">
                            <span class="f-icon"><i class="bi bi-bezier2" aria-hidden="true"></i></span>
                            <h3>Product thinking</h3>
                            <p>We challenge scope, prioritise the first release and design around the user journey rather than a feature list.</p>
                        </div>
                        <div class="feature-card reveal reveal-delay-1">
                            <span class="f-icon"><i class="bi bi-shield-lock" aria-hidden="true"></i></span>
                            <h3>Security by design</h3>
                            <p>Role-based access, validated input, hashed credentials and secure file handling are part of the foundation.</p>
                        </div>
                        <div class="feature-card reveal reveal-delay-2">
                            <span class="f-icon"><i class="bi bi-speedometer2" aria-hidden="true"></i></span>
                            <h3>Performance focus</h3>
                            <p>Lean assets, optimised queries and sensible caching keep pages fast as content and traffic grow.</p>
                        </div>
                        <div class="feature-card reveal reveal-delay-3">
                            <span class="f-icon"><i class="bi bi-journal-check" aria-hidden="true"></i></span>
                            <h3>Clean handover</h3>
                            <p>Documentation, admin training and maintainable code so your team can operate the product with confidence.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    {{-- TECHNOLOGIES --}}
    <section class="section">
        <div class="container">
            <div class="section-head centered reveal">
                <span class="eyebrow">Our stack</span>
                <h2>Proven technology, chosen for longevity.</h2>
                <p>We select tools for reliability, security and the availability of talent — not novelty. This is the core stack behind most of our work.</p>
            </div>
            <div class="tech-groups">
                <div class="tech-group reveal">
                    <h3>Backend &amp; data</h3>
                    <span>Application logic and persistence</span>
                    <div class="tech-tags">
                        <span class="tech-tag"><i class="bi bi-layers" aria-hidden="true"></i> Laravel</span>
                        <span class="tech-tag"><i class="bi bi-filetype-php" aria-hidden="true"></i> PHP 8</span>
                        <span class="tech-tag"><i class="bi bi-database" aria-hidden="true"></i> MySQL</span>
                        <span class="tech-tag"><i class="bi bi-hdd-network" aria-hidden="true"></i> REST APIs</span>
                        <span class="tech-tag"><i class="bi bi-envelope-paper" aria-hidden="true"></i> Queues &amp; mail</span>
                    </div>
                </div>
                <div class="tech-group reveal reveal-delay-1">
                    <h3>Frontend &amp; experience</h3>
                    <span>Interfaces people enjoy using</span>
                    <div class="tech-tags">
                        <span class="tech-tag"><i class="bi bi-braces" aria-hidden="true"></i> Vue.js</span>
                        <span class="tech-tag"><i class="bi bi-filetype-js" aria-hidden="true"></i> JavaScript</span>
                        <span class="tech-tag"><i class="bi bi-bootstrap" aria-hidden="true"></i> Bootstrap 5</span>
                        <span class="tech-tag"><i class="bi bi-palette" aria-hidden="true"></i> Design systems</span>
                        <span class="tech-tag"><i class="bi bi-universal-access" aria-hidden="true"></i> Accessibility</span>
                    </div>
                </div>
                <div class="tech-group reveal reveal-delay-2">
                    <h3>Platform &amp; delivery</h3>
                    <span>Reliable operations in production</span>
                    <div class="tech-tags">
                        <span class="tech-tag"><i class="bi bi-git" aria-hidden="true"></i> Git</span>
                        <span class="tech-tag"><i class="bi bi-terminal" aria-hidden="true"></i> CI/CD</span>
                        <span class="tech-tag"><i class="bi bi-cloud" aria-hidden="true"></i> Cloud hosting</span>
                        <span class="tech-tag"><i class="bi bi-graph-up" aria-hidden="true"></i> Analytics</span>
                        <span class="tech-tag"><i class="bi bi-search" aria-hidden="true"></i> Technical SEO</span>
                    </div>
                </div>
            </div>
        </div>
    </section>

    {{-- INDUSTRIES --}}
    <section class="section-tight">
        <div class="container">
            <div class="section-head centered reveal">
                <span class="eyebrow">Industries we serve</span>
                <h2>Domain understanding alongside engineering.</h2>
                <p>We work with organisations across sectors where reliable software directly affects operations, customer experience and growth.</p>
            </div>
            <div class="value-grid">
                <div class="value-card reveal">
                    <span class="v-num">01</span>
                    <i class="bi bi-bag-check" aria-hidden="true"></i>
                    <h3>E-commerce &amp; Retail</h3>
                    <p>Storefronts, payments, inventory, order management and customer account experiences.</p>
                </div>
                <div class="value-card reveal reveal-delay-1">
                    <span class="v-num">02</span>
                    <i class="bi bi-mortarboard" aria-hidden="true"></i>
                    <h3>Education &amp; Training</h3>
                    <p>Course delivery, enrolment, progress tracking, assessments and learning dashboards.</p>
                </div>
                <div class="value-card reveal reveal-delay-2">
                    <span class="v-num">03</span>
                    <i class="bi bi-briefcase" aria-hidden="true"></i>
                    <h3>Professional Services</h3>
                    <p>CRM, proposals, project tracking, client portals and workflow automation.</p>
                </div>
                <div class="value-card reveal">
                    <span class="v-num">04</span>
                    <i class="bi bi-boxes" aria-hidden="true"></i>
                    <h3>Manufacturing &amp; Supply Chain</h3>
                    <p>Inventory, procurement, production visibility and operational reporting.</p>
                </div>
                <div class="value-card reveal reveal-delay-1">
                    <span class="v-num">05</span>
                    <i class="bi bi-cash-stack" aria-hidden="true"></i>
                    <h3>Finance &amp; Operations</h3>
                    <p>Invoicing, approvals, receivables, reporting and internal process automation.</p>
                </div>
                <div class="value-card reveal reveal-delay-2">
                    <span class="v-num">06</span>
                    <i class="bi bi-cloud-arrow-up" aria-hidden="true"></i>
                    <h3>Technology &amp; SaaS</h3>
                    <p>Multi-tenant platforms, subscriptions, dashboards and API integrations.</p>
                </div>
            </div>
        </div>
    </section>

    {{-- PROCESS --}}
    <section class="section bg-soft">
        <div class="container">
            <div class="section-head centered reveal">
                <span class="eyebrow">How we work</span>
                <h2>A clear process, with no surprises.</h2>
                <p>Our delivery model is built around short feedback loops, visible progress and decisions made with the people who will use the product.</p>
            </div>
            <div class="row g-4">
                @foreach ([
                    ['01', 'Discover', 'We clarify the problem, users, constraints and success measures through a structured discovery session.', 'Goals, scope and priorities'],
                    ['02', 'Design', 'We map the experience and design the interface, validating the important flows before development.', 'Architecture and UI design'],
                    ['03', 'Build', 'Development proceeds in reviewable increments with staging access and regular progress updates.', 'Working software each sprint'],
                    ['04', 'Launch & support', 'We test, deploy, train your team and remain available for improvements after go-live.', 'Handover and ongoing care'],
                ] as $step)
                    <div class="col-md-6 col-xl-3 reveal">
                        <div class="step-card h-100">
                            <span class="process-dot mb-3">{{ $step[0] }}</span>
                            <h3>{{ $step[1] }}</h3>
                            <p>{{ $step[2] }}</p>
                            <span class="step-tag">{{ $step[3] }}</span>
                        </div>
                    </div>
                @endforeach
            </div>
        </div>
    </section>

    {{-- STATS --}}
    <section class="section-tight">
        <div class="container">
            <div class="stats-band reveal">
                <div class="stats-grid">
                    <div class="stat-item">
                        <div class="stat-number"><span data-count="{{ $counts['services'] }}">{{ $counts['services'] }}</span></div>
                        <div class="stat-label">Specialist services</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number"><span data-count="{{ $counts['projects'] }}">{{ $counts['projects'] }}</span></div>
                        <div class="stat-label">Portfolio systems</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number"><span data-count="{{ $counts['team'] }}">{{ $counts['team'] }}</span></div>
                        <div class="stat-label">Team specialists</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number"><span data-count="{{ $counts['markets'] }}">{{ $counts['markets'] }}</span></div>
                        <div class="stat-label">Client markets</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    {{-- TESTIMONIALS --}}
    @if ($testimonials->isNotEmpty())
        <section class="section bg-blue-soft">
            <div class="container">
                <div class="section-head centered reveal">
                    <span class="eyebrow">Client feedback</span>
                    <h2>What our clients say.</h2>
                </div>
                <div class="row g-4 align-items-stretch">
                    <div class="col-lg-8">
                        <div id="testimonialCarousel" class="carousel slide testimonial-wrap reveal" data-bs-ride="carousel" data-bs-interval="7000">
                            <div class="carousel-inner">
                                @foreach ($testimonials as $index => $testimonial)
                                    <div class="carousel-item {{ $index === 0 ? 'active' : '' }}">
                                        <div class="testimonial-card">
                                            <div class="stars" aria-label="{{ $testimonial->rating }} out of 5 stars">
                                                @for ($i = 0; $i < $testimonial->rating; $i++)<i class="bi bi-star-fill" aria-hidden="true"></i>@endfor
                                            </div>
                                            <blockquote class="testimonial-quote">“{{ $testimonial->quote }}”</blockquote>
                                            <div class="testimonial-person">
                                                <span class="avatar">{{ Str::of($testimonial->client_name)->explode(' ')->take(2)->map(fn ($p) => Str::upper(Str::substr($p, 0, 1)))->implode('') }}</span>
                                                <div>
                                                    <strong>{{ $testimonial->client_name }}</strong>
                                                    <span>{{ collect([$testimonial->client_title, $testimonial->company])->filter()->implode(', ') }}</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                @endforeach
                            </div>
                            <div class="carousel-indicators-cb">
                                @foreach ($testimonials as $index => $testimonial)
                                    <button type="button" data-bs-target="#testimonialCarousel" data-bs-slide-to="{{ $index }}"
                                        class="{{ $index === 0 ? 'active' : '' }}" aria-label="Testimonial {{ $index + 1 }}"
                                        @if ($index === 0) aria-current="true" @endif></button>
                                @endforeach
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-4">
                        <div class="testimonial-side reveal reveal-delay-1">
                            <div class="stars"><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i><i class="bi bi-star-fill"></i></div>
                            <h3>Partnership over transactions.</h3>
                            <p>Our clients value clear communication, honest advice and delivery that matches the promise. We would rather tell you what is realistic than sell you what is not.</p>
                            <div class="rating-line">
                                <strong>{{ number_format($testimonials->avg('rating') ?: 5, 1) }}</strong>
                                <span style="font-size:.8rem;color:#a9c6e8;">Average client rating<br>across published testimonials</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
    @endif

    {{-- TEAM --}}
    <section class="section">
        <div class="container">
            <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4">
                <div class="section-head reveal" style="margin-bottom: 0;">
                    <span class="eyebrow">The people</span>
                    <h2>A team that cares about the outcome.</h2>
                    <p>Designers, developers and strategists working together under one roof.</p>
                </div>
                <a class="btn btn-outline-brand reveal" href="{{ route('team') }}">Meet the team <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
            </div>
            <div class="team-grid">
                @foreach ($team as $member)
                    @include('partials.team-card', ['member' => $member])
                @endforeach
            </div>
        </div>
    </section>

    {{-- BLOG --}}
    @if ($posts->isNotEmpty())
        <section class="section bg-soft">
            <div class="container">
                <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4">
                    <div class="section-head reveal" style="margin-bottom: 0;">
                        <span class="eyebrow">Insights</span>
                        <h2>Practical thinking for digital teams.</h2>
                        <p>Articles on building, maintaining and growing digital products.</p>
                    </div>
                    <a class="btn btn-outline-brand reveal" href="{{ route('blog.index') }}">All articles <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                </div>
                <div class="blog-grid">
                    @foreach ($posts as $post)
                        @include('partials.blog-card', ['post' => $post])
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    {{-- FAQ --}}
    <section class="section">
        <div class="container">
            <div class="faq-layout">
                <div class="faq-aside reveal">
                    <span class="eyebrow">Questions</span>
                    <h2>Frequently asked questions.</h2>
                    <p>Straight answers about working with us — from pricing to ownership and support.</p>
                    <div class="contact-mini">
                        <h3>Still have a question?</h3>
                        <p>Tell us what you are trying to achieve and we will point you in the right direction.</p>
                        <a href="{{ route('contact') }}">Talk to our team <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
                <div class="reveal reveal-delay-1">
                    <div class="accordion accordion-cb" id="homeFaq">
                        @foreach ($faqs as $index => $faq)
                            <div class="accordion-item">
                                <h3 class="accordion-header">
                                    <button class="accordion-button {{ $index !== 0 ? 'collapsed' : '' }}" type="button"
                                        data-bs-toggle="collapse" data-bs-target="#homeFaq{{ $faq->id }}"
                                        aria-expanded="{{ $index === 0 ? 'true' : 'false' }}" aria-controls="homeFaq{{ $faq->id }}">
                                        {{ $faq->question }}
                                    </button>
                                </h3>
                                <div id="homeFaq{{ $faq->id }}" class="accordion-collapse collapse {{ $index === 0 ? 'show' : '' }}" data-bs-parent="#homeFaq">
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

    {{-- CTA --}}
    <section class="cta-section">
        <div class="container">
            <div class="cta-panel reveal">
                <div class="cta-content">
                    <div>
                        <span class="eyebrow eyebrow-light">Let's build something useful</span>
                        <h2>Have a project in mind? Let's talk.</h2>
                        <p>Share your goals, constraints and timeline. We will respond with honest advice and a clear next step — not a generic sales pitch.</p>
                        <div class="cta-quick">
                            <a href="mailto:{{ company_email() }}"><i class="bi bi-envelope" aria-hidden="true"></i> {{ company_email() }}</a>
                            <a href="tel:{{ preg_replace('/\s+/', '', company_phone()) }}"><i class="bi bi-telephone" aria-hidden="true"></i> {{ company_phone() }}</a>
                        </div>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Start a project <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                        <a class="btn btn-ghost-light btn-lg" href="{{ route('projects.index') }}">View our work</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
