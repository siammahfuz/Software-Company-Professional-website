<?php

use App\Models\SiteSetting;

if (! function_exists('setting')) {
    /**
     * Read a database-backed site setting with a safe fallback.
     */
    function setting(string $key, $default = null)
    {
        return SiteSetting::get($key, $default);
    }
}

if (! function_exists('company_name')) {
    function company_name(): string
    {
        return setting('company_name', config('app.name', 'Creative Brights Technology'));
    }
}

if (! function_exists('company_email')) {
    function company_email(): string
    {
        return setting('company_email', env('COMPANY_EMAIL', 'creativebrightstechnology@gmail.com'));
    }
}

if (! function_exists('company_phone')) {
    function company_phone(): string
    {
        return setting('company_phone', env('COMPANY_PHONE', '+8801339908739'));
    }
}

if (! function_exists('company_whatsapp')) {
    function company_whatsapp(): string
    {
        $number = setting('whatsapp_number', env('COMPANY_WHATSAPP', '8801339908739'));

        return preg_replace('/\D+/', '', (string) $number);
    }
}

if (! function_exists('media_url')) {
    /**
     * Resolve a stored media path to a public URL. Supports absolute URLs,
     * legacy "images/..." paths shipped with the theme, and storage paths.
     */
    function media_url(?string $path, ?string $fallback = null): string
    {
        if (blank($path)) {
            return $fallback ?: asset('assets/images/placeholder.svg');
        }

        if (preg_match('#^https?://#i', $path)) {
            return $path;
        }

        if (str_starts_with($path, 'assets/')) {
            return asset($path);
        }

        return asset('storage/'.ltrim($path, '/'));
    }
}

if (! function_exists('seo_title')) {
    function seo_title(?string $title = null): string
    {
        $suffix = setting('seo_title_suffix', company_name());

        return $title ? $title.' | '.$suffix : $suffix;
    }
}
