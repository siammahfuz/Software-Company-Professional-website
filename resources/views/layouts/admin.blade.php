<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <meta name="robots" content="noindex, nofollow">
    <title>@yield('pageTitle', 'Dashboard') — {{ company_name() }} Admin</title>
    <link rel="icon" href="{{ asset(setting('favicon', 'assets/images/brand/favicon-32.png')) }}" sizes="32x32">
    <link rel="icon" href="{{ asset('assets/images/brand/favicon.ico') }}" sizes="any">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Sora:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('assets/vendor/bootstrap/bootstrap.min.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/vendor/bootstrap-icons/bootstrap-icons.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/css/admin.css') }}?v=1.2">
    @stack('styles')
</head>
<body class="admin-body">
    @php
        $admin = auth()->user();
        $adminRole = $admin?->roles->first()?->name ?? 'Administrator';
        $avatar = $admin?->avatar ? media_url($admin->avatar) : null;
    @endphp

    <div class="sidebar-backdrop" id="sidebarBackdrop"></div>

    <aside class="admin-sidebar" id="adminSidebar">
        <a class="admin-brand" href="{{ route('admin.dashboard') }}">
            @include('partials.brand', ['variant' => 'light', 'sub' => 'Admin', 'mark' => setting('logo_light', 'assets/images/brand/logo-mark.png')])
        </a>

        <nav class="admin-nav" aria-label="Administration navigation">
            <div class="nav-group-label">Overview</div>
            @can('dashboard.view')
                <a class="{{ request()->routeIs('admin.dashboard') ? 'active' : '' }}" href="{{ route('admin.dashboard') }}">
                    <i class="bi bi-grid-1x2" aria-hidden="true"></i> Dashboard
                </a>
            @endcan
            @can('messages.manage')
                <a class="{{ request()->routeIs('admin.messages.*') ? 'active' : '' }}" href="{{ route('admin.messages.index') }}">
                    <i class="bi bi-inbox" aria-hidden="true"></i> Inquiries
                    @if (($unreadMessages ?? 0) > 0)
                        <span class="nav-badge">{{ $unreadMessages > 99 ? '99+' : $unreadMessages }}</span>
                    @endif
                </a>
            @endcan
            @can('subscribers.manage')
                <a class="{{ request()->routeIs('admin.newsletter.*') ? 'active' : '' }}" href="{{ route('admin.newsletter.index') }}">
                    <i class="bi bi-envelope-paper" aria-hidden="true"></i> Newsletter
                </a>
            @endcan

            <div class="nav-group-label">Website content</div>
            @can('services.manage')
                <a class="{{ request()->routeIs('admin.services.*') ? 'active' : '' }}" href="{{ route('admin.services.index') }}">
                    <i class="bi bi-layers" aria-hidden="true"></i> Services
                </a>
            @endcan
            @can('projects.manage')
                <a class="{{ request()->routeIs('admin.projects.*') || request()->routeIs('admin.project-categories.*') ? 'active' : '' }}" href="{{ route('admin.projects.index') }}">
                    <i class="bi bi-collection-play" aria-hidden="true"></i> Portfolio
                </a>
            @endcan
            @can('team.manage')
                <a class="{{ request()->routeIs('admin.team.*') ? 'active' : '' }}" href="{{ route('admin.team.index') }}">
                    <i class="bi bi-people" aria-hidden="true"></i> Team
                </a>
            @endcan
            @can('testimonials.manage')
                <a class="{{ request()->routeIs('admin.testimonials.*') ? 'active' : '' }}" href="{{ route('admin.testimonials.index') }}">
                    <i class="bi bi-star" aria-hidden="true"></i> Testimonials
                </a>
            @endcan
            @can('faqs.manage')
                <a class="{{ request()->routeIs('admin.faqs.*') ? 'active' : '' }}" href="{{ route('admin.faqs.index') }}">
                    <i class="bi bi-question-circle" aria-hidden="true"></i> FAQs
                </a>
            @endcan
            @can('blog.manage')
                <a class="{{ request()->routeIs('admin.blog.*') || request()->routeIs('admin.blog-categories.*') ? 'active' : '' }}" href="{{ route('admin.blog.index') }}">
                    <i class="bi bi-journal-text" aria-hidden="true"></i> Blog
                </a>
            @endcan
            @can('pages.manage')
                <a class="{{ request()->routeIs('admin.pages.*') ? 'active' : '' }}" href="{{ route('admin.pages.index') }}">
                    <i class="bi bi-file-earmark-text" aria-hidden="true"></i> Pages
                </a>
            @endcan
            @can('media.manage')
                <a class="{{ request()->routeIs('admin.media.*') ? 'active' : '' }}" href="{{ route('admin.media.index') }}">
                    <i class="bi bi-images" aria-hidden="true"></i> Media
                </a>
            @endcan

            <div class="nav-group-label">Administration</div>
            @can('settings.manage')
                <a class="{{ request()->routeIs('admin.settings.*') ? 'active' : '' }}" href="{{ route('admin.settings.index') }}">
                    <i class="bi bi-sliders" aria-hidden="true"></i> Settings
                </a>
            @endcan
            @can('users.manage')
                <a class="{{ request()->routeIs('admin.users.*') ? 'active' : '' }}" href="{{ route('admin.users.index') }}">
                    <i class="bi bi-person-gear" aria-hidden="true"></i> Users
                </a>
                <a class="{{ request()->routeIs('admin.roles.*') ? 'active' : '' }}" href="{{ route('admin.roles.index') }}">
                    <i class="bi bi-shield-lock" aria-hidden="true"></i> Roles
                </a>
            @endcan
            @can('activity.view')
                <a class="{{ request()->routeIs('admin.activity.*') ? 'active' : '' }}" href="{{ route('admin.activity.index') }}">
                    <i class="bi bi-clock-history" aria-hidden="true"></i> Activity
                </a>
            @endcan
        </nav>

        <div class="admin-sidebar-foot">
            <div>{{ company_name() }}</div>
            <div style="margin-top:3px;">Administration v1.0</div>
        </div>
    </aside>

    <div class="admin-main">
        <header class="admin-topbar">
            <button class="admin-toggle" id="adminToggle" type="button" aria-label="Toggle navigation">
                <i class="bi bi-list" aria-hidden="true"></i>
            </button>
            <div class="tb-title">
                @yield('pageTitle', 'Dashboard')
                <small>@yield('pageSubtitle', 'Administration workspace')</small>
            </div>

            <div class="admin-topbar-actions">
                <a class="tb-btn" href="{{ route('home') }}" target="_blank" rel="noopener">
                    <i class="bi bi-box-arrow-up-right" aria-hidden="true"></i><span>View site</span>
                </a>

                <div class="dropdown">
                    <button class="tb-user" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                        <span class="tb-avatar">
                            @if ($avatar)
                                <img src="{{ $avatar }}" alt="{{ $admin?->name }}">
                            @else
                                {{ $admin?->initials ?? 'AD' }}
                            @endif
                        </span>
                        <span class="text-start">
                            <strong>{{ $admin?->name }}</strong>
                            <span>{{ $adminRole }}</span>
                        </span>
                        <i class="bi bi-chevron-down" style="font-size:.62rem;color:#8497ae;margin-left:2px;" aria-hidden="true"></i>
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end shadow-sm" style="border-color:#dfe8f3;font-size:.84rem;">
                        <li><a class="dropdown-item" href="{{ route('admin.profile.edit') }}"><i class="bi bi-person me-2"></i>My profile</a></li>
                        @can('settings.manage')
                            <li><a class="dropdown-item" href="{{ route('admin.settings.index') }}"><i class="bi bi-sliders me-2"></i>Settings</a></li>
                        @endcan
                        <li><hr class="dropdown-divider"></li>
                        <li>
                            <form action="{{ route('admin.logout') }}" method="POST">
                                @csrf
                                <button class="dropdown-item text-danger" type="submit"><i class="bi bi-box-arrow-right me-2"></i>Sign out</button>
                            </form>
                        </li>
                    </ul>
                </div>
            </div>
        </header>

        <main class="admin-content">
            @include('admin.partials.flash')
            @yield('content')
        </main>
    </div>

    <script src="{{ asset('assets/vendor/bootstrap/bootstrap.bundle.min.js') }}"></script>
    <script src="{{ asset('assets/js/admin.js') }}?v=1.1"></script>
    @stack('scripts')
</body>
</html>
