@php
    $footerServiceLinks = $navServices->take(6);
@endphp

<footer class="site-footer">
    <div class="container">
        <div class="footer-grid">
            <div class="footer-brand">
                <a class="footer-lockup" href="{{ route('home') }}" aria-label="{{ company_name() }} - Home">
                    @include('partials.brand', ['variant' => 'light', 'mark' => setting('logo_light', 'assets/images/brand/logo-mark.png')])
                </a>
                <p>{{ setting('footer_about', 'Creative Brights Technology is an international software development and digital solutions company helping organisations design, build and scale digital products.') }}</p>
                <div class="footer-socials">
                    @foreach ($socialLinks as $social)
                        <a href="{{ $social->url }}" target="_blank" rel="noopener" aria-label="{{ $social->platform }}">
                            <i class="bi {{ $social->icon }}" aria-hidden="true"></i>
                        </a>
                    @endforeach
                </div>
            </div>

            <div class="footer-col">
                <h4>Company</h4>
                <nav class="footer-links" aria-label="Company links">
                    <a href="{{ route('about') }}">About us</a>
                    <a href="{{ route('process') }}">Our process</a>
                    <a href="{{ route('team') }}">Our team</a>
                    <a href="{{ route('projects.index') }}">Portfolio</a>
                    <a href="{{ route('blog.index') }}">Insights</a>
                    <a href="{{ route('contact') }}">Careers &amp; contact</a>
                </nav>
            </div>

            <div class="footer-col">
                <h4>Services</h4>
                <nav class="footer-links" aria-label="Services links">
                    @foreach ($footerServiceLinks as $service)
                        <a href="{{ route('services.show', $service) }}">{{ $service->title }}</a>
                    @endforeach
                    <a href="{{ route('services.index') }}">All services</a>
                </nav>
            </div>

            <div class="footer-col">
                <h4>Get in touch</h4>
                <div class="footer-contact">
                    <div class="footer-contact-item">
                        <i class="bi bi-geo-alt" aria-hidden="true"></i>
                        <span>{{ setting('company_address', 'Dhanmondi, Dhaka, Bangladesh') }}</span>
                    </div>
                    <div class="footer-contact-item">
                        <i class="bi bi-envelope" aria-hidden="true"></i>
                        <a href="mailto:{{ company_email() }}">{{ company_email() }}</a>
                    </div>
                    <div class="footer-contact-item">
                        <i class="bi bi-telephone" aria-hidden="true"></i>
                        <a href="tel:{{ preg_replace('/\s+/', '', company_phone()) }}">{{ company_phone() }}</a>
                    </div>
                    <div class="footer-contact-item">
                        <i class="bi bi-clock" aria-hidden="true"></i>
                        <span>{{ setting('company_hours', 'Sunday – Thursday, 9:00 AM – 6:00 PM (GMT+6)') }}</span>
                    </div>
                </div>

                <form class="newsletter-form" action="{{ route('newsletter.subscribe') }}" method="POST" data-newsletter-form>
                    @csrf
                    <label class="visually-hidden" for="footerNewsletterEmail">Email address</label>
                    <input id="footerNewsletterEmail" type="email" name="email" placeholder="Your email address" required autocomplete="email">
                    <button type="submit" aria-label="Subscribe to newsletter">
                        <i class="bi bi-send" aria-hidden="true"></i>
                    </button>
                    <div class="newsletter-status" data-newsletter-status role="status" aria-live="polite"></div>
                </form>
                <p class="newsletter-note">Monthly insights. No spam. Unsubscribe any time.</p>
            </div>
        </div>

        <div class="footer-bottom">
            <span>&copy; {{ date('Y') }} {{ company_name() }}. All rights reserved.</span>
            <div class="footer-legal">
                @foreach ($footerPages as $page)
                    <a href="{{ url($page->slug) }}">{{ $page->title }}</a>
                @endforeach
                <a href="{{ route('sitemap') }}">Sitemap</a>
            </div>
        </div>
    </div>
</footer>
