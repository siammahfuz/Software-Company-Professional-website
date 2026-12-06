<?php

namespace App\Http\Controllers\Site;

use App\Http\Controllers\Controller;
use App\Models\Faq;
use App\Models\Page;
use App\Models\TeamMember;
use App\Models\Testimonial;
use App\Models\Service;

class PageController extends Controller
{
    public function about()
    {
        $leadership = TeamMember::published()->where('is_leadership', true)->orderBy('sort_order')->get();
        $testimonials = Testimonial::published()->orderBy('sort_order')->take(3)->get();

        return view('about', [
            'leadership' => $leadership,
            'testimonials' => $testimonials,
            'seo' => [
                'title' => 'About Our Company',
                'description' => 'Creative Brights Technology is a software development and digital solutions company based in Dhaka, Bangladesh, serving clients across the US, UK, Australia, Canada and Europe.',
                'canonical' => route('about'),
                'schema' => 'about',
            ],
        ]);
    }

    public function process()
    {
        $faqs = Faq::published()->whereIn('category', ['Process', 'Engagement'])->orderBy('sort_order')->take(6)->get();

        return view('process', [
            'faqs' => $faqs,
            'seo' => [
                'title' => 'Our Development Process',
                'description' => 'See how Creative Brights Technology takes software products from discovery and design through development, quality assurance and launch.',
                'canonical' => route('process'),
            ],
        ]);
    }

    public function team()
    {
        $team = TeamMember::published()->orderByDesc('is_leadership')->orderBy('sort_order')->get();
        $leadership = $team->where('is_leadership', true);
        $members = $team->where('is_leadership', false);

        return view('team', [
            'team' => $team,
            'leadership' => $leadership,
            'members' => $members,
            'seo' => [
                'title' => 'Our Team',
                'description' => 'Meet the founder, directors, developers and designers behind Creative Brights Technology.',
                'canonical' => route('team'),
            ],
        ]);
    }

    public function faq()
    {
        $faqs = Faq::published()->orderBy('sort_order')->get()->groupBy('category');

        return view('faq', [
            'faqGroups' => $faqs,
            'seo' => [
                'title' => 'Frequently Asked Questions',
                'description' => 'Answers about working with Creative Brights Technology: project scoping, pricing, technologies, process, ownership and ongoing support.',
                'canonical' => route('faq'),
                'schema' => 'faq',
                'faqs' => $faqs->flatten(),
            ],
        ]);
    }

    public function legal(string $slug)
    {
        $page = Page::published()->where('slug', $slug)->firstOrFail();

        return $this->renderPage($page);
    }

    public function fallback(string $slug)
    {
        $page = Page::published()->where('slug', $slug)->firstOrFail();

        return $this->renderPage($page);
    }

    private function renderPage(Page $page)
    {

        return view('pages.show', [
            'page' => $page,
            'seo' => [
                'title' => $page->meta_title ?: $page->title,
                'description' => $page->meta_description ?: str(strip_tags($page->content))->limit(155),
                'canonical' => url($page->slug),
            ],
        ]);
    }

    public function services()
    {
        $services = Service::published()->ordered()->get();
        $featured = $services->where('is_featured', true)->take(6);

        return view('services.index', [
            'services' => $services,
            'featured' => $featured,
            'seo' => [
                'title' => 'Software Development & Digital Services',
                'description' => 'Explore our services: custom website development, Laravel applications, e-commerce, CRM, ERP, mobile apps, UI/UX design, SEO and business automation.',
                'canonical' => route('services.index'),
            ],
        ]);
    }
}
