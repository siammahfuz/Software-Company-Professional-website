<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}" class="no-js">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">

    @include('partials.seo')

    <link rel="icon" href="{{ asset(setting('favicon', 'assets/images/brand/favicon-32.png')) }}" sizes="32x32">
    <link rel="icon" href="{{ asset('assets/images/brand/favicon.ico') }}" sizes="any">
    <link rel="apple-touch-icon" href="{{ asset('assets/images/brand/apple-touch-icon.png') }}">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Sora:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('assets/vendor/bootstrap/bootstrap.min.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/vendor/bootstrap-icons/bootstrap-icons.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/css/site.css') }}?v=1.1">
    @stack('styles')

    @if (setting('google_analytics_id'))
        <script async src="https://www.googletagmanager.com/gtag/js?id={{ urlencode(setting('google_analytics_id')) }}"></script>
        <script>
            window.dataLayer = window.dataLayer || [];
            function gtag(){dataLayer.push(arguments);}
            gtag('js', new Date());
            gtag('config', @json(setting('google_analytics_id')));
        </script>
    @endif
</head>
<body>
    <a class="skip-link" href="#main-content">Skip to content</a>
    <div class="scroll-progress" id="scrollProgress" aria-hidden="true"></div>

    <div class="page-loader" id="pageLoader" aria-hidden="true">
        <div class="page-loader-inner">
            <img class="loader-mark" src="{{ asset(setting('logo', 'assets/images/brand/logo-mark.png')) }}" alt="{{ company_name() }}" width="76" height="76">
            <div class="loader-bar"><span></span></div>
        </div>
    </div>

    @include('partials.header')

    <main id="main-content">
        @yield('content')
    </main>

    @include('partials.footer')

    @php $waNumber = company_whatsapp(); @endphp
    @if ($waNumber)
        <a class="wa-float" href="https://wa.me/{{ $waNumber }}?text={{ urlencode('Hello ' . company_name() . ', I would like to discuss a project.') }}"
           target="_blank" rel="noopener" aria-label="Chat with us on WhatsApp">
            <i class="bi bi-whatsapp" aria-hidden="true"></i>
        </a>
    @endif

    <button class="back-top" id="backTop" type="button" aria-label="Back to top">
        <i class="bi bi-arrow-up" aria-hidden="true"></i>
    </button>

    <script src="{{ asset('assets/vendor/bootstrap/bootstrap.bundle.min.js') }}"></script>
    <script src="{{ asset('assets/js/site.js') }}?v=1.0"></script>
    @stack('scripts')
</body>
</html>
