<?php

namespace Tests\Feature;

use App\Models\BlogPost;
use App\Models\Page;
use App\Models\Project;
use App\Models\Service;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class PublicSiteTest extends TestCase
{
    use RefreshDatabase;

    protected bool $seed = true;

    public function test_home_page_loads(): void
    {
        $this->get(route('home'))
            ->assertOk()
            ->assertSee('Creative Brights Technology', false)
            ->assertSee('Services', false);
    }

    public function test_static_pages_load(): void
    {
        foreach (['about', 'process', 'team', 'faq', 'contact', 'services.index', 'projects.index', 'blog.index'] as $name) {
            $this->get(route($name))->assertOk();
        }
    }

    public function test_service_detail_page_loads(): void
    {
        $service = Service::published()->firstOrFail();

        $this->get(route('services.show', $service))
            ->assertOk()
            ->assertSee($service->title, false);
    }

    public function test_project_detail_page_loads(): void
    {
        $project = Project::published()->firstOrFail();

        $this->get(route('projects.show', $project))
            ->assertOk()
            ->assertSee($project->title, false);
    }

    public function test_blog_detail_page_loads(): void
    {
        $post = BlogPost::published()->firstOrFail();

        $this->get(route('blog.show', $post))->assertOk();
    }

    public function test_legal_pages_load(): void
    {
        foreach (['privacy', 'terms', 'cookies'] as $name) {
            $this->get(route($name))->assertOk();
        }
    }

    public function test_dynamic_page_fallback_loads(): void
    {
        $page = Page::published()->firstOrFail();

        $this->get('/'.$page->slug)->assertOk()->assertSee($page->title, false);
    }

    public function test_unknown_page_returns_custom_404(): void
    {
        $this->get('/definitely-not-a-real-page')->assertNotFound();
    }

    public function test_sitemap_and_robots_are_available(): void
    {
        $this->get(route('sitemap'))
            ->assertOk()
            ->assertHeader('Content-Type', 'application/xml')
            ->assertSee('<urlset', false);

        $this->get(route('robots'))
            ->assertOk()
            ->assertSee('Disallow: /admin', false);
    }

    public function test_blog_search_and_category_filter_work(): void
    {
        $post = BlogPost::published()->firstOrFail();

        $this->get(route('blog.index', ['q' => mb_substr($post->title, 0, 6)]))->assertOk();

        if ($post->category) {
            $this->get(route('blog.index', ['category' => $post->category->slug]))->assertOk();
        }
    }
}
