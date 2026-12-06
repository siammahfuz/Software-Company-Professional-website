@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['About' => null]])
            <span class="eyebrow">About Creative Brights Technology</span>
            <h1>A technology partner built around clear thinking and dependable delivery.</h1>
            <p>We are a software development and digital solutions company based in Dhaka, Bangladesh, working with organisations across Bangladesh and international markets to design, build and improve digital products.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="intro-grid">
                <div class="intro-copy reveal">
                    <span class="eyebrow">Our story</span>
                    <h2>Founded to make good software more accessible.</h2>
                    <p>Creative Brights Technology was founded by Md Mahfuzur Rahman Siam with a straightforward goal: give businesses access to well-engineered digital products without unnecessary complexity. What began as a small development team has grown into a multidisciplinary group covering strategy, design, engineering and digital marketing.</p>
                    <p>We work with founders, marketing teams and operations leaders who need a partner that can understand the business problem behind the brief. Our role is not simply to write code — it is to help you decide what to build, in what order, and how to make it last.</p>
                    <div class="intro-points">
                        <div class="intro-point">
                            <i class="bi bi-geo-alt" aria-hidden="true"></i>
                            <div><strong>Based in Dhaka, delivering internationally</strong><span>Remote-first collaboration with timezone-aware scheduling.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-people" aria-hidden="true"></i>
                            <div><strong>One team, end to end</strong><span>Strategy, UI/UX, development, QA and launch support under one roof.</span></div>
                        </div>
                        <div class="intro-point">
                            <i class="bi bi-journal-check" aria-hidden="true"></i>
                            <div><strong>Documented, maintainable work</strong><span>Systems your team can operate and extend after handover.</span></div>
                        </div>
                    </div>
                </div>
                <div class="intro-visual reveal reveal-delay-1">
                    <div class="mission-grid">
                        <div class="mission-card">
                            <span class="m-icon"><i class="bi bi-bullseye" aria-hidden="true"></i></span>
                            <h3>Our mission</h3>
                            <p>To help organisations turn complex requirements into reliable digital systems that create measurable value.</p>
                        </div>
                        <div class="mission-card light">
                            <span class="m-icon"><i class="bi bi-eye" aria-hidden="true"></i></span>
                            <h3>Our vision</h3>
                            <p>To be a trusted long-term technology partner known for honest advice, disciplined engineering and lasting results.</p>
                        </div>
                    </div>
                    <div class="stats-band mt-3">
                        <div class="stats-grid" style="grid-template-columns: repeat(2, 1fr);">
                            <div class="stat-item">
                                <div class="stat-number"><span data-count="{{ $leadership->count() }}">{{ $leadership->count() }}</span></div>
                                <div class="stat-label">Leadership team</div>
                            </div>
                            <div class="stat-item">
                                <div class="stat-number"><span data-count="6">6</span></div>
                                <div class="stat-label">Client markets</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="section bg-soft">
        <div class="container">
            <div class="section-head centered reveal">
                <span class="eyebrow">What guides us</span>
                <h2>Principles that shape every engagement.</h2>
                <p>These are not slogans on a wall. They are the standards we use to make decisions when a project gets difficult.</p>
            </div>
            <div class="value-grid">
                <div class="value-card reveal">
                    <span class="v-num">01</span>
                    <i class="bi bi-chat-square-text" aria-hidden="true"></i>
                    <h3>Clarity over jargon</h3>
                    <p>We explain trade-offs in plain language so you can make informed decisions about scope, cost and risk.</p>
                </div>
                <div class="value-card reveal reveal-delay-1">
                    <span class="v-num">02</span>
                    <i class="bi bi-shield-check" aria-hidden="true"></i>
                    <h3>Responsibility by default</h3>
                    <p>Security, accessibility and performance are part of the work — not optional extras added at the end.</p>
                </div>
                <div class="value-card reveal reveal-delay-2">
                    <span class="v-num">03</span>
                    <i class="bi bi-arrow-repeat" aria-hidden="true"></i>
                    <h3>Long-term thinking</h3>
                    <p>We choose technologies and architectures that your team can maintain confidently as the business grows.</p>
                </div>
                <div class="value-card reveal">
                    <span class="v-num">04</span>
                    <i class="bi bi-graph-up-arrow" aria-hidden="true"></i>
                    <h3>Outcome focus</h3>
                    <p>Success is measured by the problem solved and the value created, not by the number of features shipped.</p>
                </div>
                <div class="value-card reveal reveal-delay-1">
                    <span class="v-num">05</span>
                    <i class="bi bi-hand-thumbs-up" aria-hidden="true"></i>
                    <h3>Honest partnership</h3>
                    <p>If a request is not in your best interest, we will say so — even when it means less work for us.</p>
                </div>
                <div class="value-card reveal reveal-delay-2">
                    <span class="v-num">06</span>
                    <i class="bi bi-person-check" aria-hidden="true"></i>
                    <h3>Ownership and handover</h3>
                    <p>You own your custom code and content. We document the system and train your team to operate it.</p>
                </div>
            </div>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="row g-5 align-items-start">
                <div class="col-lg-5 reveal">
                    <span class="eyebrow">How we got here</span>
                    <h2>Steady growth, built on delivered work.</h2>
                    <p>Our progress has come from client referrals and repeat engagements rather than shortcuts. Each project has added capability, process discipline and a deeper understanding of the industries we serve.</p>
                    <p>Today the team covers custom web development, business applications, e-commerce, UI/UX design and digital marketing — allowing us to support a product through its full lifecycle.</p>
                    <a class="btn btn-outline-brand mt-2" href="{{ route('process') }}">See how we work <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                </div>
                <div class="col-lg-7 reveal reveal-delay-1">
                    <div class="timeline">
                        <div class="timeline-item">
                            <span>Foundation</span>
                            <h3>A focused development team</h3>
                            <p>Creative Brights Technology begins with a small group of developers and designers taking on website and web application projects.</p>
                        </div>
                        <div class="timeline-item">
                            <span>Growth</span>
                            <h3>Business systems and platforms</h3>
                            <p>The team expands into CRM, HRM, invoicing, school management and e-commerce systems for clients in multiple markets.</p>
                        </div>
                        <div class="timeline-item">
                            <span>Today</span>
                            <h3>A multidisciplinary delivery partner</h3>
                            <p>Strategy, UI/UX, engineering and digital marketing now sit together, supporting clients from first concept through to ongoing improvement.</p>
                        </div>
                        <div class="timeline-item">
                            <span>Next</span>
                            <h3>Long-term product partnerships</h3>
                            <p>We continue to invest in maintainable engineering, clear communication and the relationships that let us support products for years.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="section-tight">
        <div class="container">
            <div class="section-head centered reveal">
                <span class="eyebrow">Why businesses trust us</span>
                <h2>Reasons clients keep working with us.</h2>
            </div>
            <div class="value-grid">
                <div class="value-card reveal">
                    <span class="v-num">01</span>
                    <i class="bi bi-person-check" aria-hidden="true"></i>
                    <h3>Senior involvement</h3>
                    <p>You work directly with the people responsible for decisions and delivery, not a disappearing sales layer.</p>
                </div>
                <div class="value-card reveal reveal-delay-1">
                    <span class="v-num">02</span>
                    <i class="bi bi-list-check" aria-hidden="true"></i>
                    <h3>Clear scope and estimates</h3>
                    <p>Deliverables, assumptions and acceptance criteria are agreed before work begins, reducing surprises.</p>
                </div>
                <div class="value-card reveal reveal-delay-2">
                    <span class="v-num">03</span>
                    <i class="bi bi-shield-check" aria-hidden="true"></i>
                    <h3>Quality built in</h3>
                    <p>Security, testing, accessibility and performance are treated as part of delivery, not optional extras.</p>
                </div>
                <div class="value-card reveal">
                    <span class="v-num">04</span>
                    <i class="bi bi-arrow-repeat" aria-hidden="true"></i>
                    <h3>Support after launch</h3>
                    <p>Documentation, training and ongoing support help your team operate and extend the product confidently.</p>
                </div>
            </div>
        </div>
    </section>

    @if ($leadership->isNotEmpty())
        <section class="section bg-soft">
            <div class="container">
                <div class="d-flex flex-wrap justify-content-between align-items-end gap-3 mb-4">
                    <div class="section-head reveal" style="margin-bottom: 0;">
                        <span class="eyebrow">Leadership</span>
                        <h2>The people accountable for your project.</h2>
                        <p>Leadership is directly involved in client relationships and delivery quality.</p>
                    </div>
                    <a class="btn btn-outline-brand reveal" href="{{ route('team') }}">Meet the full team <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                </div>
                <div class="team-grid">
                    @foreach ($leadership as $member)
                        @include('partials.team-card', ['member' => $member])
                    @endforeach
                </div>
            </div>
        </section>
    @endif

    @if ($testimonials->isNotEmpty())
        <section class="section">
            <div class="container">
                <div class="section-head centered reveal">
                    <span class="eyebrow">Client feedback</span>
                    <h2>What working with us is like.</h2>
                </div>
                <div class="row g-4">
                    @foreach ($testimonials as $testimonial)
                        <div class="col-lg-4 reveal {{ $loop->index ? 'reveal-delay-' . min($loop->index, 3) : '' }}">
                            <div class="testimonial-card h-100">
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
            </div>
        </section>
    @endif

    <section class="cta-section">
        <div class="container">
            <div class="cta-panel reveal">
                <div class="cta-content">
                    <div>
                        <span class="eyebrow eyebrow-light">Work with us</span>
                        <h2>Let's talk about what you are building.</h2>
                        <p>Tell us where you are today and where you want to be. We will respond with a practical view of the next step.</p>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Start a conversation <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
