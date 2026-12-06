<?php

namespace Tests\Feature;

use App\Models\BlogCategory;
use App\Models\BlogPost;
use App\Models\ContactMessage;
use App\Models\Faq;
use App\Models\Media;
use App\Models\Page;
use App\Models\Project;
use App\Models\ProjectCategory;
use App\Models\Role;
use App\Models\Service;
use App\Models\SiteSetting;
use App\Models\TeamMember;
use App\Models\Testimonial;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class AdminCrudTest extends TestCase
{
    use RefreshDatabase;

    protected bool $seed = true;

    private User $admin;

    protected function setUp(): void
    {
        parent::setUp();

        $this->admin = User::where('email', 'admin@creativebrightstechnology.com')->firstOrFail();
    }

    public function test_service_can_be_created_updated_and_deleted(): void
    {
        $response = $this->actingAs($this->admin)->post(route('admin.services.store'), [
            'title' => 'Custom API Development',
            'excerpt' => 'Secure API design and integration.',
            'description' => '<p>We design and build secure APIs.</p>',
            'features_text' => "REST design\nAuthentication",
            'faqs_text' => 'How long does it take? | Depends on scope.',
            'sort_order' => 3,
            'is_published' => '1',
        ]);

        $response->assertRedirect(route('admin.services.index'));
        $this->assertDatabaseHas('services', ['title' => 'Custom API Development', 'slug' => 'custom-api-development']);

        $service = Service::where('slug', 'custom-api-development')->firstOrFail();
        $this->assertSame(['REST design', 'Authentication'], $service->features);
        $this->assertSame('How long does it take?', $service->faqs[0]['question']);

        $this->actingAs($this->admin)->put(route('admin.services.update', $service), [
            'title' => 'Custom API Development & Integration',
            'slug' => 'custom-api-development',
            'excerpt' => 'Updated excerpt.',
            'description' => '<p>Updated.</p>',
            'is_published' => '1',
        ])->assertRedirect(route('admin.services.index'));

        $this->assertDatabaseHas('services', ['id' => $service->id, 'title' => 'Custom API Development & Integration']);

        $this->actingAs($this->admin)
            ->delete(route('admin.services.destroy', $service))
            ->assertRedirect(route('admin.services.index'));

        $this->assertSoftDeleted('services', ['id' => $service->id]);
    }

    public function test_project_and_category_can_be_created(): void
    {
        $category = ProjectCategory::create([
            'name' => 'Web Platforms',
            'slug' => 'web-platforms',
            'color' => '#0756D8',
            'sort_order' => 1,
        ]);

        $this->actingAs($this->admin)->post(route('admin.projects.store'), [
            'title' => 'Inventory Management Portal',
            'project_category_id' => $category->id,
            'client_name' => 'Internal Demo',
            'short_description' => 'A stock and order management portal.',
            'description' => '<p>Full case study body.</p>',
            'technologies_text' => "Laravel\nMySQL",
            'features_text' => "Stock tracking\nReports",
            'sort_order' => 2,
            'is_published' => '1',
            'is_featured' => '1',
        ])->assertRedirect(route('admin.projects.index'));

        $project = Project::where('slug', 'inventory-management-portal')->firstOrFail();
        $this->assertSame($category->id, $project->project_category_id);
        $this->assertTrue($project->is_featured);
        $this->assertSame(['Laravel', 'MySQL'], $project->technologies);
    }

    public function test_team_testimonial_and_faq_can_be_created(): void
    {
        $this->actingAs($this->admin)->post(route('admin.team.store'), [
            'name' => 'Ayesha Rahman',
            'position' => 'Quality Assurance Engineer',
            'bio' => 'Tests every release.',
            'is_published' => '1',
        ])->assertRedirect(route('admin.team.index'));
        $this->assertDatabaseHas('team_members', ['slug' => 'ayesha-rahman']);

        $this->actingAs($this->admin)->post(route('admin.testimonials.store'), [
            'client_name' => 'Verified Client',
            'client_title' => 'Founder',
            'company' => 'Example Co',
            'quote' => 'The team delivered exactly what we agreed.',
            'rating' => 5,
            'is_published' => '1',
        ])->assertRedirect(route('admin.testimonials.index'));
        $this->assertDatabaseHas('testimonials', ['client_name' => 'Verified Client']);

        $this->actingAs($this->admin)->post(route('admin.faqs.store'), [
            'category' => 'General',
            'question' => 'Do you work with international clients?',
            'answer' => 'Yes, we work with clients worldwide.',
            'is_published' => '1',
        ])->assertRedirect(route('admin.faqs.index'));
        $this->assertDatabaseHas('faqs', ['question' => 'Do you work with international clients?']);
    }

    public function test_blog_article_can_be_created_as_draft(): void
    {
        $category = BlogCategory::firstOrFail();

        $this->actingAs($this->admin)->post(route('admin.blog.store'), [
            'title' => 'Testing Laravel Applications',
            'blog_category_id' => $category->id,
            'excerpt' => 'A practical guide to feature tests.',
            'body' => '<p>Write feature tests that exercise real routes.</p>',
            'status' => 'draft',
            'is_featured' => '1',
        ])->assertRedirect(route('admin.blog.index'));

        $post = BlogPost::where('slug', 'testing-laravel-applications')->firstOrFail();
        $this->assertSame('draft', $post->status);
        $this->assertTrue($post->is_featured);
        $this->assertSame($this->admin->id, $post->user_id);
    }

    public function test_page_can_be_created_and_published_on_the_public_site(): void
    {
        $this->actingAs($this->admin)->post(route('admin.pages.store'), [
            'title' => 'Accessibility Statement',
            'content' => '<p>We aim to meet WCAG guidelines.</p><script>alert("xss")</script><a href="javascript:alert(1)">unsafe link</a>',
            'is_published' => '1',
            'show_in_footer' => '1',
        ])->assertRedirect(route('admin.pages.index'));

        $page = Page::where('slug', 'accessibility-statement')->firstOrFail();

        $this->get('/accessibility-statement')
            ->assertOk()
            ->assertSee('Accessibility Statement', false)
            ->assertSee('We aim to meet WCAG guidelines.', false)
            ->assertDontSee('alert("xss")', false)
            ->assertDontSee('href="javascript', false);
    }

    public function test_administrator_can_be_created_with_roles(): void
    {
        $role = Role::where('slug', 'editor')->firstOrFail();

        $this->actingAs($this->admin)->post(route('admin.users.store'), [
            'name' => 'New Editor',
            'email' => 'new.editor@example.com',
            'password' => 'Password@12345',
            'password_confirmation' => 'Password@12345',
            'roles' => [$role->id],
            'is_active' => '1',
        ])->assertRedirect(route('admin.users.index'));

        $user = User::where('email', 'new.editor@example.com')->firstOrFail();
        $this->assertTrue($user->hasRole('editor'));
        $this->assertTrue($user->is_active);
    }

    public function test_role_can_be_created_with_permissions(): void
    {
        $permissionIds = \App\Models\Permission::whereIn('slug', ['dashboard.view', 'blog.manage'])->pluck('id')->all();

        $this->actingAs($this->admin)->post(route('admin.roles.store'), [
            'name' => 'Content Reviewer',
            'description' => 'Can review the blog.',
            'permissions' => $permissionIds,
        ])->assertRedirect(route('admin.roles.index'));

        $role = Role::where('slug', 'content-reviewer')->firstOrFail();
        $this->assertCount(2, $role->permissions);
    }

    public function test_site_settings_can_be_updated(): void
    {
        $this->actingAs($this->admin)->put(route('admin.settings.update'), [
            'settings' => [
                'company_phone' => '+8801999999999',
                'seo_title' => 'Creative Brights Technology | Test',
            ],
        ])->assertRedirect(route('admin.settings.index'));

        $this->assertSame('+8801999999999', SiteSetting::where('key', 'company_phone')->value('value'));
    }

    public function test_message_status_can_be_updated_and_exported(): void
    {
        $message = ContactMessage::firstOrFail();

        $this->actingAs($this->admin)
            ->patch(route('admin.messages.status', $message), ['status' => 'replied'])
            ->assertRedirect();

        $this->assertSame('replied', $message->fresh()->status);
        $this->assertNotNull($message->fresh()->replied_at);

        $export = $this->actingAs($this->admin)->get(route('admin.messages.export'));
        $export->assertOk();
        $this->assertStringContainsString('text/csv', $export->headers->get('Content-Type'));
    }

    public function test_newsletter_subscriber_can_be_removed_and_exported(): void
    {
        $subscriber = \App\Models\NewsletterSubscriber::firstOrFail();

        $this->actingAs($this->admin)->get(route('admin.newsletter.export'))->assertOk();

        $this->actingAs($this->admin)
            ->delete(route('admin.newsletter.destroy', $subscriber))
            ->assertRedirect();

        $this->assertDatabaseMissing('newsletter_subscribers', ['id' => $subscriber->id]);
    }

    public function test_profile_can_be_updated(): void
    {
        $this->actingAs($this->admin)->put(route('admin.profile.update'), [
            'name' => 'Mahfuzur Rahman Siam',
            'email' => 'admin@creativebrightstechnology.com',
            'job_title' => 'Founder & CEO',
            'phone' => '+8801308806509',
        ])->assertRedirect();

        $this->assertSame('Founder & CEO', $this->admin->fresh()->job_title);
    }

    public function test_media_upload_accepts_images_and_rejects_svg(): void
    {
        Storage::fake('public');

        $this->actingAs($this->admin)->post(route('admin.media.store'), [
            'files' => [UploadedFile::fake()->image('sample-photo.jpg', 1200, 800)],
        ])->assertRedirect();

        $media = Media::where('name', 'sample-photo.jpg')->firstOrFail();
        Storage::disk('public')->assertExists($media->path);

        $this->actingAs($this->admin)->post(route('admin.media.store'), [
            'files' => [UploadedFile::fake()->create('payload.svg', 10, 'image/svg+xml')],
        ], ['Accept' => 'application/json'])->assertStatus(422);

        $this->actingAs($this->admin)
            ->delete(route('admin.media.destroy', $media))
            ->assertRedirect();

        Storage::disk('public')->assertMissing($media->path);
        $this->assertDatabaseMissing('media', ['id' => $media->id]);
    }
}
