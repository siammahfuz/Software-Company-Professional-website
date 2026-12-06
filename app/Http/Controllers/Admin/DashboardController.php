<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\BlogPost;
use App\Models\ContactMessage;
use App\Models\NewsletterSubscriber;
use App\Models\Project;
use App\Models\Service;
use App\Models\TeamMember;
use App\Models\Testimonial;

class DashboardController extends Controller
{
    public function index()
    {
        $stats = [
            'services' => Service::count(),
            'projects' => Project::count(),
            'team' => TeamMember::count(),
            'posts' => BlogPost::count(),
            'testimonials' => Testimonial::count(),
            'subscribers' => NewsletterSubscriber::where('status', 'active')->count(),
            'messages' => ContactMessage::count(),
            'new_messages' => ContactMessage::where('status', 'new')->count(),
        ];

        $latestMessages = ContactMessage::latest()->take(5)->get();
        $recentPosts = BlogPost::with('category')->latest()->take(4)->get();
        $statusBreakdown = [
            'new' => ContactMessage::where('status', 'new')->count(),
            'read' => ContactMessage::where('status', 'read')->count(),
            'replied' => ContactMessage::where('status', 'replied')->count(),
            'archived' => ContactMessage::where('status', 'archived')->count(),
        ];
        $monthlyMessages = collect(range(5, 0))->map(function ($offset) {
            $date = now()->subMonths($offset);

            return [
                'label' => $date->format('M'),
                'count' => ContactMessage::whereYear('created_at', $date->year)
                    ->whereMonth('created_at', $date->month)->count(),
            ];
        });

        return view('admin.dashboard', compact('stats', 'latestMessages', 'recentPosts', 'statusBreakdown', 'monthlyMessages'));
    }
}
