<?php

namespace App\Http\Controllers\Site;

use App\Http\Controllers\Controller;
use App\Models\BlogPost;
use App\Models\Faq;
use App\Models\Project;
use App\Models\Service;
use App\Models\TeamMember;
use App\Models\Testimonial;

class HomeController extends Controller
{
    public function index()
    {
        $featuredServices = Service::published()->ordered()->where('is_featured', true)->take(6)->get();
        if ($featuredServices->count() < 6) {
            $featuredServices = Service::published()->ordered()->take(6)->get();
        }

        $featuredProjects = Project::published()->with('category')->where('is_featured', true)->orderBy('sort_order')->take(4)->get();
        if ($featuredProjects->isEmpty()) {
            $featuredProjects = Project::published()->with('category')->orderBy('sort_order')->take(4)->get();
        }

        $testimonials = Testimonial::published()->where('is_featured', true)->orderBy('sort_order')->get();
        if ($testimonials->isEmpty()) {
            $testimonials = Testimonial::published()->orderBy('sort_order')->get();
        }

        $team = TeamMember::published()->orderByDesc('is_leadership')->orderBy('sort_order')->take(4)->get();
        $posts = BlogPost::published()->with(['category', 'author'])->latest('published_at')->take(3)->get();
        $faqs = Faq::published()->orderBy('sort_order')->take(6)->get();

        $counts = [
            'services' => Service::published()->count(),
            'projects' => Project::published()->count(),
            'team' => TeamMember::published()->count(),
            'markets' => 6,
        ];

        return view('home', [
            'featuredServices' => $featuredServices,
            'featuredProjects' => $featuredProjects,
            'testimonials' => $testimonials,
            'team' => $team,
            'posts' => $posts,
            'faqs' => $faqs,
            'counts' => $counts,
            'seo' => [
                'title' => 'Custom Software, Web Development & Digital Solutions',
                'description' => setting('seo_description'),
                'canonical' => route('home'),
                'schema' => 'home',
            ],
        ]);
    }
}
