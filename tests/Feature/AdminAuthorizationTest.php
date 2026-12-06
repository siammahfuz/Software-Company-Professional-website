<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AdminAuthorizationTest extends TestCase
{
    use RefreshDatabase;

    protected bool $seed = true;

    private function editor(): User
    {
        return User::where('email', 'editor@creativebrightstechnology.com')->firstOrFail();
    }

    public function test_editor_can_access_content_sections(): void
    {
        $editor = $this->editor();

        foreach (['admin.services.index', 'admin.projects.index', 'admin.blog.index', 'admin.media.index', 'admin.pages.index'] as $name) {
            $this->actingAs($editor)->get(route($name))->assertOk();
        }
    }

    public function test_editor_cannot_access_administration_sections(): void
    {
        $editor = $this->editor();

        foreach (['admin.settings.index', 'admin.users.index', 'admin.roles.index', 'admin.messages.index', 'admin.newsletter.index'] as $name) {
            $this->actingAs($editor)->get(route($name))->assertForbidden();
        }
    }

    public function test_editor_cannot_create_a_user(): void
    {
        $editor = $this->editor();

        $this->actingAs($editor)->post(route('admin.users.store'), [
            'name' => 'Unauthorised',
            'email' => 'unauthorised@example.com',
            'password' => 'Password@12345',
            'password_confirmation' => 'Password@12345',
            'roles' => [],
        ])->assertForbidden();
    }

    public function test_inactive_user_session_is_terminated(): void
    {
        $editor = $this->editor();
        $editor->update(['is_active' => false]);

        $this->actingAs($editor->fresh())
            ->get(route('admin.dashboard'))
            ->assertRedirect(route('admin.login'));

        $this->assertGuest();
    }

    public function test_user_without_roles_is_forbidden(): void
    {
        $user = User::create([
            'name' => 'Roleless User',
            'email' => 'roleless@example.com',
            'password' => 'Password@12345',
            'is_active' => true,
        ]);

        $this->actingAs($user)->get(route('admin.dashboard'))->assertForbidden();
    }
}
