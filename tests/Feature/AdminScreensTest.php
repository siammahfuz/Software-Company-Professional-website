<?php

namespace Tests\Feature;

use App\Models\BlogPost;
use App\Models\ContactMessage;
use App\Models\Faq;
use App\Models\Page;
use App\Models\Project;
use App\Models\Role;
use App\Models\Service;
use App\Models\TeamMember;
use App\Models\Testimonial;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AdminScreensTest extends TestCase
{
    use RefreshDatabase;

    protected bool $seed = true;

    private function admin(): User
    {
        return User::where('email', 'admin@creativebrightstechnology.com')->firstOrFail();
    }

    public function test_dashboard_and_all_index_pages_load(): void
    {
        $admin = $this->admin();

        $routes = [
            route('admin.dashboard'),
            route('admin.services.index'),
            route('admin.services.create'),
            route('admin.projects.index'),
            route('admin.projects.create'),
            route('admin.project-categories.index'),
            route('admin.team.index'),
            route('admin.team.create'),
            route('admin.testimonials.index'),
            route('admin.testimonials.create'),
            route('admin.faqs.index'),
            route('admin.faqs.create'),
            route('admin.blog.index'),
            route('admin.blog.create'),
            route('admin.blog-categories.index'),
            route('admin.pages.index'),
            route('admin.pages.create'),
            route('admin.media.index'),
            route('admin.messages.index'),
            route('admin.newsletter.index'),
            route('admin.settings.index'),
            route('admin.users.index'),
            route('admin.users.create'),
            route('admin.roles.index'),
            route('admin.roles.create'),
            route('admin.activity.index'),
            route('admin.profile.edit'),
        ];

        foreach ($routes as $url) {
            $this->actingAs($admin)->get($url)->assertOk();
        }
    }

    public function test_all_edit_pages_load(): void
    {
        $admin = $this->admin();

        $urls = [
            route('admin.services.edit', Service::firstOrFail()),
            route('admin.projects.edit', Project::firstOrFail()),
            route('admin.team.edit', TeamMember::firstOrFail()),
            route('admin.testimonials.edit', Testimonial::firstOrFail()),
            route('admin.faqs.edit', Faq::firstOrFail()),
            route('admin.blog.edit', BlogPost::firstOrFail()),
            route('admin.pages.edit', Page::firstOrFail()),
            route('admin.users.edit', User::where('email', 'editor@creativebrightstechnology.com')->firstOrFail()),
            route('admin.roles.edit', Role::where('slug', 'editor')->firstOrFail()),
        ];

        foreach ($urls as $url) {
            $this->actingAs($admin)->get($url)->assertOk();
        }
    }

    public function test_message_detail_page_loads(): void
    {
        $admin = $this->admin();
        $message = ContactMessage::firstOrFail();

        $this->actingAs($admin)->get(route('admin.messages.show', $message))->assertOk();
    }
}
