@php
    $seo = $seo ?? [];
    $isErrorPage = isset($exception);
    $metaTitle = $seo['title'] ?? setting('seo_title_suffix', company_name());
    $fullTitle = str_contains($metaTitle, setting('seo_title_suffix', company_name()))
        ? $metaTitle
        : $metaTitle.' | '.setting('seo_title_suffix', company_name());
    $metaDescription = $seo['description'] ?? setting('seo_description');
    $canonical = $seo['canonical'] ?? url()->current();
    $ogImage = media_url($seo['image'] ?? setting('og_image', 'assets/images/brand/og-cover.jpg'));
    $ogType = $seo['type'] ?? 'website';
    $schemaType = $seo['schema'] ?? null;
    $socialUrls = $socialLinks->pluck('url')->all();
    $sameAs = array_values(array_filter($socialUrls));

    $organisation = [
        '@context' => 'https://schema.org',
        '@type' => 'Organization',
        'name' => company_name(),
        'url' => url('/'),
        'logo' => asset(setting('logo', 'assets/images/brand/logo-mark.png')),
        'email' => company_email(),
        'telephone' => company_phone(),
        'description' => setting('seo_description'),
        'address' => [
            '@type' => 'PostalAddress',
            'streetAddress' => setting('company_address', 'Dhanmondi, Dhaka, Bangladesh'),
            'addressLocality' => 'Dhaka',
            'addressCountry' => 'BD',
        ],
        'sameAs' => $sameAs,
    ];

    $schemas = [$organisation];
    $crumb = [
        '@context' => 'https://schema.org',
        '@type' => 'BreadcrumbList',
        'itemListElement' => [
            ['@type' => 'ListItem', 'position' => 1, 'name' => 'Home', 'item' => url('/')],
            ['@type' => 'ListItem', 'position' => 2, 'name' => $metaTitle, 'item' => $canonical],
        ],
    ];
    if (! request()->routeIs('home')) {
        $schemas[] = $crumb;
    }

    if ($schemaType === 'article' && isset($seo['post'])) {
        $schemas[] = [
            '@context' => 'https://schema.org',
            '@type' => 'BlogPosting',
            'headline' => $seo['post']->title,
            'description' => $metaDescription,
            'image' => $ogImage,
            'datePublished' => $seo['post']->published_at?->toIso8601String(),
            'dateModified' => $seo['post']->updated_at?->toIso8601String(),
            'author' => [
                '@type' => 'Person',
                'name' => $seo['post']->author?->name ?? company_name(),
            ],
            'publisher' => ['@type' => 'Organization', 'name' => company_name(), 'logo' => ['@type' => 'ImageObject', 'url' => asset(setting('logo', 'assets/images/brand/logo-mark.png'))]],
            'mainEntityOfPage' => $canonical,
        ];
    }

    if ($schemaType === 'service' && isset($seo['service'])) {
        $schemas[] = [
            '@context' => 'https://schema.org',
            '@type' => 'Service',
            'name' => $seo['service']->title,
            'description' => $metaDescription,
            'provider' => ['@type' => 'Organization', 'name' => company_name(), 'url' => url('/')],
            'areaServed' => ['US', 'GB', 'AU', 'CA', 'BD'],
            'url' => $canonical,
        ];
    }

    if ($schemaType === 'faq' && isset($seo['faqs'])) {
        $schemas[] = [
            '@context' => 'https://schema.org',
            '@type' => 'FAQPage',
            'mainEntity' => collect($seo['faqs'])->map(fn ($faq) => [
                '@type' => 'Question',
                'name' => $faq->question,
                'acceptedAnswer' => ['@type' => 'Answer', 'text' => strip_tags($faq->answer)],
            ])->values()->all(),
        ];
    }

    if ($schemaType === 'project' && isset($seo['project'])) {
        $schemas[] = [
            '@context' => 'https://schema.org',
            '@type' => 'CreativeWork',
            'name' => $seo['project']->title,
            'description' => $metaDescription,
            'image' => $ogImage,
            'url' => $canonical,
            'creator' => ['@type' => 'Organization', 'name' => company_name()],
        ];
    }
@endphp

<title>{{ $fullTitle }}</title>
<meta name="description" content="{{ Str::limit(strip_tags($metaDescription ?? ''), 158) }}">
@if (setting('seo_keywords'))
    <meta name="keywords" content="{{ setting('seo_keywords') }}">
@endif
<link rel="canonical" href="{{ $canonical }}">
<meta name="robots" content="{{ $isErrorPage ? 'noindex, nofollow' : 'index, follow, max-image-preview:large, max-snippet:-1' }}">
<meta name="theme-color" content="#071B3A">

<meta property="og:type" content="{{ $ogType }}">
<meta property="og:site_name" content="{{ company_name() }}">
<meta property="og:title" content="{{ $fullTitle }}">
<meta property="og:description" content="{{ Str::limit(strip_tags($metaDescription ?? ''), 158) }}">
<meta property="og:url" content="{{ $canonical }}">
<meta property="og:image" content="{{ $ogImage }}">
<meta property="og:image:alt" content="{{ $metaTitle }} — {{ company_name() }}">

<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="{{ $fullTitle }}">
<meta name="twitter:description" content="{{ Str::limit(strip_tags($metaDescription ?? ''), 158) }}">
<meta name="twitter:image" content="{{ $ogImage }}">

@if (setting('google_search_console'))
    <meta name="google-site-verification" content="{{ setting('google_search_console') }}">
@endif

@foreach ($schemas as $schema)
    <script type="application/ld+json">{!! json_encode($schema, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE) !!}</script>
@endforeach
