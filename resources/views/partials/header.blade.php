@php
    $navItems = [
        ['label' => 'Home', 'route' => 'home', 'url' => route('home')],
        ['label' => 'About', 'route' => 'about', 'url' => route('about')],
        ['label' => 'Services', 'route' => 'services.*', 'url' => route('services.index'), 'mega' => true],
        ['label' => 'Portfolio', 'route' => 'projects.*', 'url' => route('projects.index')],
        ['label' => 'Process', 'route' => 'process', 'url' => route('process')],
        ['label' => 'Team', 'route' => 'team', 'url' => route('team')],
        ['label' => 'Blog', 'route' => 'blog.*', 'url' => route('blog.index')],
        ['label' => 'Contact', 'route' => 'contact', 'url' => route('contact')],
    ];
@endphp

<div class="topbar">
    <div class="container">
        <div class="topbar-inner">
            <div class="topbar-list">
                <span class="topbar-item topbar-badge"><span class="dot"></span> Available for new projects</span>
                <a class="topbar-item hide-mobile" href="mailto:{{ company_email() }}">
                    <i class="bi bi-envelope" aria-hidden="true"></i> {{ company_email() }}
                </a>
                <a class="topbar-item hide-mobile" href="tel:{{ preg_replace('/\s+/', '', company_phone()) }}">
                    <i class="bi bi-telephone" aria-hidden="true"></i> {{ company_phone() }}
                </a>
            </div>
            <div class="topbar-socials">
                @foreach ($socialLinks as $social)
                    <a href="{{ $social->url }}" target="_blank" rel="noopener" aria-label="{{ $social->platform }}">
                        <i class="bi {{ $social->icon }}" aria-hidden="true"></i>
                    </a>
                @endforeach
            </div>
        </div>
    </div>
</div>

<header class="site-header" id="siteHeader">
    <div class="container">
        <div class="header-inner">
            <a class="brand-logo" href="{{ route('home') }}" aria-label="{{ company_name() }} - Home">
                @include('partials.brand')
            </a>

            <nav class="header-nav" aria-label="Main navigation">
                @foreach ($navItems as $item)
                    @if (! empty($item['mega']))
                        <div class="nav-item-cb dropdown-mega">
                            <a class="nav-link-cb {{ request()->routeIs($item['route']) ? 'active' : '' }}"
                               href="{{ $item['url'] }}" aria-haspopup="true">
                                {{ $item['label'] }} <i class="bi bi-chevron-down" aria-hidden="true"></i>
                            </a>
                            <div class="mega-menu" role="menu" aria-label="Services">
                                <div class="mega-grid">
                                    @foreach ($navServices as $navService)
                                        <a class="mega-link" href="{{ route('services.show', $navService) }}" role="menuitem">
                                            <span class="mega-icon"><i class="bi {{ $navService->icon }}" aria-hidden="true"></i></span>
                                            <span>{{ $navService->title }}</span>
                                        </a>
                                    @endforeach
                                </div>
                                <div class="mega-footer">
                                    <p>Not sure where to start? We will help you scope the right solution.</p>
                                    <a href="{{ route('services.index') }}">View all services <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                                </div>
                            </div>
                        </div>
                    @else
                        <a class="nav-link-cb {{ request()->routeIs($item['route']) ? 'active' : '' }}" href="{{ $item['url'] }}">
                            {{ $item['label'] }}
                        </a>
                    @endif
                @endforeach
            </nav>

            <div class="header-actions">
                <a class="btn btn-brand header-cta" href="{{ route('contact') }}#contact-form">
                    Start a project <i class="bi bi-arrow-right" aria-hidden="true"></i>
                </a>
                <button class="menu-toggle" type="button" data-drawer-open aria-label="Open menu" aria-controls="mobileDrawer" aria-expanded="false">
                    <i class="bi bi-list" aria-hidden="true"></i>
                </button>
            </div>
        </div>
    </div>
</header>

<div class="mobile-drawer" id="mobileDrawer" aria-hidden="true">
    <div class="mobile-drawer-backdrop" data-drawer-close></div>
    <div class="mobile-drawer-panel" role="dialog" aria-modal="true" aria-label="Mobile navigation">
        <div class="mobile-drawer-head">
            @include('partials.brand')
            <button class="drawer-close" type="button" data-drawer-close aria-label="Close menu">
                <i class="bi bi-x-lg" aria-hidden="true"></i>
            </button>
        </div>
        <nav class="mobile-nav" aria-label="Mobile navigation">
            @foreach ($navItems as $item)
                @if (! empty($item['mega']))
                    <div class="mobile-parent">
                        <a href="{{ $item['url'] }}" style="color: inherit;">{{ $item['label'] }}</a>
                        <button type="button" data-sub-toggle="mobileServices" aria-label="Toggle services menu">
                            <i class="bi bi-chevron-down" aria-hidden="true"></i>
                        </button>
                    </div>
                    <div class="mobile-sub" id="mobileServices">
                        @foreach ($navServices as $navService)
                            <a href="{{ route('services.show', $navService) }}">{{ $navService->title }}</a>
                        @endforeach
                    </div>
                @else
                    <a href="{{ $item['url'] }}" class="{{ request()->routeIs($item['route']) ? 'active' : '' }}">{{ $item['label'] }}</a>
                @endif
            @endforeach
            <a href="{{ route('faq') }}">FAQ</a>
        </nav>
        <div class="mobile-drawer-foot">
            <a class="btn btn-brand" href="{{ route('contact') }}">Start a project <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
            <div class="mobile-contact">
                <a href="mailto:{{ company_email() }}"><i class="bi bi-envelope" aria-hidden="true"></i> {{ company_email() }}</a>
                <a href="tel:{{ preg_replace('/\s+/', '', company_phone()) }}"><i class="bi bi-telephone" aria-hidden="true"></i> {{ company_phone() }}</a>
                <a href="https://wa.me/{{ company_whatsapp() }}" target="_blank" rel="noopener"><i class="bi bi-whatsapp" aria-hidden="true"></i> WhatsApp us</a>
            </div>
        </div>
    </div>
</div>
