<?php

namespace App\Providers;

use App\Models\ContactMessage;
use App\Models\Menu;
use App\Models\Page;
use App\Models\Service;
use App\Models\SocialLink;
use Illuminate\Pagination\Paginator;
use Illuminate\Support\Facades\Gate;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\Facades\View;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function register(): void
    {
        //
    }

    public function boot(): void
    {
        Paginator::useBootstrapFive();

        Gate::before(function ($user) {
            return $user->isSuperAdmin() ? true : null;
        });

        $permissionGates = [
            'dashboard.view', 'services.manage', 'projects.manage', 'team.manage',
            'testimonials.manage', 'faqs.manage', 'blog.manage', 'pages.manage',
            'media.manage', 'messages.manage', 'subscribers.manage',
            'settings.manage', 'users.manage', 'activity.view',
        ];

        foreach ($permissionGates as $permission) {
            Gate::define($permission, function ($user) use ($permission) {
                return $user->is_active && $user->hasPermission($permission);
            });
        }

        View::composer('layouts.app', function ($view) {
            $mainMenu = null;
            $footerMenu = null;
            $socialLinks = collect();
            $footerPages = collect();
            $navServices = collect();

            try {
                if (Schema::hasTable('menus')) {
                    $mainMenu = Menu::with(['rootItems.children'])
                        ->where('location', 'main')->first();
                    $footerMenu = Menu::with(['rootItems'])
                        ->where('location', 'footer')->first();
                }

                if (Schema::hasTable('social_links')) {
                    $socialLinks = SocialLink::active()->get();
                }

                if (Schema::hasTable('pages')) {
                    $footerPages = Page::published()->where('show_in_footer', true)
                        ->orderBy('title')->get();
                }

                if (Schema::hasTable('services')) {
                    $navServices = Service::published()->ordered()->get(['id', 'title', 'slug', 'icon']);
                }
            } catch (\Throwable $e) {
                // The site should still render while the database is being set up.
            }

            $view->with([
                'mainMenu' => $mainMenu,
                'footerMenu' => $footerMenu,
                'socialLinks' => $socialLinks,
                'footerPages' => $footerPages,
                'navServices' => $navServices,
            ]);
        });

        View::composer('layouts.admin', function ($view) {
            $unreadMessages = 0;

            try {
                if (Schema::hasTable('contact_messages')) {
                    $unreadMessages = ContactMessage::where('status', 'new')->count();
                }
            } catch (\Throwable $e) {
                //
            }

            $view->with('unreadMessages', $unreadMessages);
        });
    }
}
