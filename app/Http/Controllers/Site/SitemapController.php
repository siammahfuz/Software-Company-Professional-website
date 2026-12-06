<?php

namespace App\Http\Controllers\Site;

use App\Http\Controllers\Controller;
use App\Models\BlogPost;
use App\Models\Page;
use App\Models\Project;
use App\Models\Service;

class SitemapController extends Controller
{
    public function index()
    {
        $urls = collect();

        $static = [
            ['route' => 'home', 'priority' => '1.0', 'frequency' => 'weekly'],
            ['route' => 'about', 'priority' => '0.8', 'frequency' => 'monthly'],
            ['route' => 'services.index', 'priority' => '0.9', 'frequency' => 'monthly'],
            ['route' => 'projects.index', 'priority' => '0.9', 'frequency' => 'monthly'],
            ['route' => 'process', 'priority' => '0.7', 'frequency' => 'yearly'],
            ['route' => 'team', 'priority' => '0.7', 'frequency' => 'monthly'],
            ['route' => 'blog.index', 'priority' => '0.8', 'frequency' => 'weekly'],
            ['route' => 'faq', 'priority' => '0.6', 'frequency' => 'monthly'],
            ['route' => 'contact', 'priority' => '0.7', 'frequency' => 'yearly'],
        ];

        foreach ($static as $item) {
            $urls->push([
                'loc' => route($item['route']),
                'lastmod' => now()->toAtomString(),
                'changefreq' => $item['frequency'],
                'priority' => $item['priority'],
            ]);
        }

        Service::published()->get()->each(function (Service $service) use ($urls) {
            $urls->push([
                'loc' => route('services.show', $service),
                'lastmod' => $service->updated_at->toAtomString(),
                'changefreq' => 'monthly',
                'priority' => '0.8',
            ]);
        });

        Project::published()->get()->each(function (Project $project) use ($urls) {
            $urls->push([
                'loc' => route('projects.show', $project),
                'lastmod' => $project->updated_at->toAtomString(),
                'changefreq' => 'monthly',
                'priority' => '0.7',
            ]);
        });

        BlogPost::published()->get()->each(function (BlogPost $post) use ($urls) {
            $urls->push([
                'loc' => route('blog.show', $post),
                'lastmod' => $post->updated_at->toAtomString(),
                'changefreq' => 'monthly',
                'priority' => '0.7',
            ]);
        });

        Page::published()->get()->each(function (Page $page) use ($urls) {
            $urls->push([
                'loc' => url($page->slug),
                'lastmod' => $page->updated_at->toAtomString(),
                'changefreq' => 'yearly',
                'priority' => '0.3',
            ]);
        });

        return response()
            ->view('sitemap', ['urls' => $urls])
            ->header('Content-Type', 'application/xml');
    }

    public function robots()
    {
        $lines = [
            'User-agent: *',
            'Allow: /',
            'Disallow: /admin',
            'Disallow: /login',
            '',
            'Sitemap: '.url('/sitemap.xml'),
        ];

        return response(implode("\n", $lines), 200, ['Content-Type' => 'text/plain']);
    }
}
