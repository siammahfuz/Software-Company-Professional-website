@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['Contact' => null]])
            <span class="eyebrow">Contact us</span>
            <h1>Tell us what you are trying to build.</h1>
            <p>Share your goals, constraints and timeline. We will respond with honest advice and a clear next step — usually within one business day.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="contact-layout">
                <div class="reveal">
                    <span class="eyebrow">Let's talk</span>
                    <h2>Start a conversation, not a contract.</h2>
                    <p>Whether you have a fully formed brief or just a problem that needs solving, we are happy to talk it through. There is no obligation and no automated sales sequence.</p>

                    <div class="contact-cards">
                        <a class="contact-card" href="mailto:{{ company_email() }}">
                            <span class="cc-icon"><i class="bi bi-envelope" aria-hidden="true"></i></span>
                            <div>
                                <strong>Email</strong>
                                <span>{{ company_email() }}</span>
                                <small>Best for detailed requirements and documents.</small>
                            </div>
                        </a>
                        <a class="contact-card" href="tel:{{ preg_replace('/\s+/', '', company_phone()) }}">
                            <span class="cc-icon"><i class="bi bi-telephone" aria-hidden="true"></i></span>
                            <div>
                                <strong>Phone</strong>
                                <span>{{ company_phone() }}</span>
                                @if (setting('company_phone_secondary'))
                                    <small>Secondary: {{ setting('company_phone_secondary') }}</small>
                                @endif
                            </div>
                        </a>
                        <a class="contact-card" href="https://wa.me/{{ company_whatsapp() }}?text={{ urlencode('Hello ' . company_name() . ', I would like to discuss a project.') }}" target="_blank" rel="noopener">
                            <span class="cc-icon"><i class="bi bi-whatsapp" aria-hidden="true"></i></span>
                            <div>
                                <strong>WhatsApp</strong>
                                <span>Message us directly</span>
                                <small>Quick questions and initial introductions.</small>
                            </div>
                        </a>
                        <div class="contact-card">
                            <span class="cc-icon"><i class="bi bi-geo-alt" aria-hidden="true"></i></span>
                            <div>
                                <strong>Office</strong>
                                <span>{{ setting('company_address', 'Dhanmondi, Dhaka, Bangladesh') }}</span>
                                <small>{{ setting('company_hours', 'Sunday – Thursday, 9:00 AM – 6:00 PM (GMT+6)') }}</small>
                            </div>
                        </div>
                    </div>

                    <div class="contact-side-note">
                        <h3>Prefer a discovery call?</h3>
                        <p>Send a short message with your availability and we will arrange a time that works across timezones.</p>
                        <a href="mailto:{{ company_email() }}?subject=Discovery%20call%20request">Request a call <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>

                    @if ($faqs->isNotEmpty())
                        <div class="mt-5">
                            <h3 class="mb-3" style="font-size: 1.1rem;">Before you send</h3>
                            <div class="accordion accordion-cb" id="contactFaq">
                                @foreach ($faqs as $index => $faq)
                                    <div class="accordion-item">
                                        <h3 class="accordion-header">
                                            <button class="accordion-button {{ $index !== 0 ? 'collapsed' : '' }}" type="button"
                                                data-bs-toggle="collapse" data-bs-target="#contactFaq{{ $faq->id }}"
                                                aria-expanded="{{ $index === 0 ? 'true' : 'false' }}" aria-controls="contactFaq{{ $faq->id }}">
                                                {{ $faq->question }}
                                            </button>
                                        </h3>
                                        <div id="contactFaq{{ $faq->id }}" class="accordion-collapse collapse {{ $index === 0 ? 'show' : '' }}" data-bs-parent="#contactFaq">
                                            <div class="accordion-body">{{ $faq->answer }}</div>
                                        </div>
                                    </div>
                                @endforeach
                            </div>
                        </div>
                    @endif
                </div>

                <div class="contact-form-panel reveal reveal-delay-1" id="contact-form">
                    <h2>Project inquiry</h2>
                    <p>Fields marked <span class="req">*</span> are required. Your details are used only to respond to your inquiry.</p>

                    @if (session('status'))
                        <div class="contact-success show" role="status">
                            <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                            <span>{{ session('status') }}</span>
                        </div>
                    @endif

                    @if ($errors->any())
                        <div class="contact-error show" role="alert">
                            <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                            <span>Please check the highlighted fields and try again.</span>
                        </div>
                    @endif

                    <div class="contact-success" id="contactSuccess" role="status" aria-live="polite">
                        <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                        <span data-success-text>Thank you — your message has been received.</span>
                    </div>
                    <div class="contact-error" id="contactError" role="alert" aria-live="assertive">
                        <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                        <span id="contactErrorText">We could not send your message right now. Please try again or email us directly.</span>
                    </div>

                    <form id="contactForm" action="{{ route('contact.store') }}" method="POST" novalidate>
                        @csrf
                        <div class="visually-hidden" aria-hidden="true">
                            <label for="website">Website</label>
                            <input id="website" type="text" name="website" tabindex="-1" autocomplete="off">
                        </div>

                        <div class="row g-3">
                            <div class="col-sm-6">
                                <label class="form-label" for="name">Full name <span class="req">*</span></label>
                                <input class="form-control @error('name') is-invalid @enderror" id="name" type="text" name="name"
                                       value="{{ old('name') }}" required autocomplete="name" placeholder="Your name">
                                @error('name')<div class="invalid-feedback">{{ $message }}</div>@else<div class="invalid-feedback" data-field-error-for="name"></div>@enderror
                            </div>
                            <div class="col-sm-6">
                                <label class="form-label" for="email">Email address <span class="req">*</span></label>
                                <input class="form-control @error('email') is-invalid @enderror" id="email" type="email" name="email"
                                       value="{{ old('email') }}" required autocomplete="email" placeholder="you@company.com">
                                @error('email')<div class="invalid-feedback">{{ $message }}</div>@else<div class="invalid-feedback" data-field-error-for="email"></div>@enderror
                            </div>
                            <div class="col-sm-6">
                                <label class="form-label" for="phone">Phone</label>
                                <input class="form-control @error('phone') is-invalid @enderror" id="phone" type="tel" name="phone"
                                       value="{{ old('phone') }}" autocomplete="tel" placeholder="+880 1XXX XXXXXX">
                                @error('phone')<div class="invalid-feedback">{{ $message }}</div>@else<div class="invalid-feedback" data-field-error-for="phone"></div>@enderror
                            </div>
                            <div class="col-sm-6">
                                <label class="form-label" for="company">Company</label>
                                <input class="form-control @error('company') is-invalid @enderror" id="company" type="text" name="company"
                                       value="{{ old('company') }}" autocomplete="organization" placeholder="Company name">
                                @error('company')<div class="invalid-feedback">{{ $message }}</div>@else<div class="invalid-feedback" data-field-error-for="company"></div>@enderror
                            </div>
                            <div class="col-sm-6">
                                <label class="form-label" for="service_interest">Service of interest</label>
                                <select class="form-select @error('service_interest') is-invalid @enderror" id="service_interest" name="service_interest">
                                    <option value="">Select a service</option>
                                    @foreach ($services as $service)
                                        <option value="{{ $service->title }}" @selected(old('service_interest') === $service->title)>{{ $service->title }}</option>
                                    @endforeach
                                    <option value="Not sure yet" @selected(old('service_interest') === 'Not sure yet')>Not sure yet</option>
                                </select>
                                @error('service_interest')<div class="invalid-feedback">{{ $message }}</div>@else<div class="invalid-feedback" data-field-error-for="service_interest"></div>@enderror
                            </div>
                            <div class="col-sm-6">
                                <label class="form-label" for="budget">Estimated budget</label>
                                <select class="form-select @error('budget') is-invalid @enderror" id="budget" name="budget">
                                    <option value="">Select a range</option>
                                    @foreach (['Under $1,000', '$1,000 – $5,000', '$5,000 – $15,000', '$15,000 – $50,000', '$50,000+'] as $range)
                                        <option value="{{ $range }}" @selected(old('budget') === $range)>{{ $range }}</option>
                                    @endforeach
                                </select>
                                @error('budget')<div class="invalid-feedback">{{ $message }}</div>@else<div class="invalid-feedback" data-field-error-for="budget"></div>@enderror
                            </div>
                            <div class="col-12">
                                <label class="form-label" for="message">Project details <span class="req">*</span></label>
                                <textarea class="form-control @error('message') is-invalid @enderror" id="message" name="message" rows="6"
                                          required placeholder="What are you building, what problem does it solve, and what is your timeline?">{{ old('message') }}</textarea>
                                @error('message')<div class="invalid-feedback">{{ $message }}</div>@else<div class="invalid-feedback" data-field-error-for="message"></div>@enderror
                            </div>
                            <div class="col-sm-6">
                                <label class="form-label" for="preferred_contact">Preferred contact</label>
                                <select class="form-select @error('preferred_contact') is-invalid @enderror" id="preferred_contact" name="preferred_contact">
                                    <option value="email" @selected(old('preferred_contact', 'email') === 'email')>Email</option>
                                    <option value="phone" @selected(old('preferred_contact') === 'phone')>Phone</option>
                                    <option value="whatsapp" @selected(old('preferred_contact') === 'whatsapp')>WhatsApp</option>
                                </select>
                                @error('preferred_contact')<div class="invalid-feedback">{{ $message }}</div>@enderror
                            </div>
                            <div class="col-12">
                                <div class="form-check">
                                    <input class="form-check-input @error('consent') is-invalid @enderror" id="consent" type="checkbox" name="consent" value="1" required @checked(old('consent'))>
                                    <label class="form-check-label" for="consent">
                                        I agree that {{ company_name() }} may use these details to respond to my inquiry, as described in the
                                        <a href="{{ route('privacy') }}" target="_blank" rel="noopener">Privacy Policy</a>.
                                    </label>
                                    @error('consent')<div class="invalid-feedback d-block">{{ $message }}</div>@enderror
                                </div>
                            </div>
                            <div class="col-12">
                                <button class="btn btn-brand btn-lg" type="submit">
                                    Send inquiry <i class="bi bi-send" aria-hidden="true"></i>
                                </button>
                                <p class="form-hint mt-2 mb-0">We usually reply within one business day. Your information is never sold.</p>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </section>
@endsection
