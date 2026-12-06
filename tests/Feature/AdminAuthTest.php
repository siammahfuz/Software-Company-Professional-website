<?php

namespace Tests\Feature;

use App\Models\Role;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AdminAuthTest extends TestCase
{
    use RefreshDatabase;

    protected bool $seed = true;

    public function test_guests_are_redirected_to_the_admin_login(): void
    {
        $this->get(route('admin.dashboard'))->assertRedirect(route('admin.login'));
    }

    public function test_login_screen_loads(): void
    {
        $this->get(route('admin.login'))
            ->assertOk()
            ->assertSee('Sign in', false);
    }

    public function test_seeded_administrator_can_sign_in(): void
    {
        $response = $this->post(route('admin.login.attempt'), [
            'email' => 'admin@creativebrightstechnology.com',
            'password' => 'Admin@12345',
        ]);

        $response->assertRedirect(route('admin.dashboard'));
        $this->assertAuthenticated();
    }

    public function test_invalid_credentials_are_rejected(): void
    {
        $this->from(route('admin.login'))
            ->post(route('admin.login.attempt'), [
                'email' => 'admin@creativebrightstechnology.com',
                'password' => 'wrong-password',
            ])
            ->assertRedirect(route('admin.login'))
            ->assertSessionHasErrors('email');

        $this->assertGuest();
    }

    public function test_inactive_account_cannot_sign_in(): void
    {
        $user = User::where('email', 'admin@creativebrightstechnology.com')->firstOrFail();
        $user->update(['is_active' => false]);

        $this->from(route('admin.login'))
            ->post(route('admin.login.attempt'), [
                'email' => $user->email,
                'password' => 'Admin@12345',
            ])
            ->assertSessionHasErrors('email');

        $this->assertGuest();
    }

    public function test_user_without_a_role_cannot_sign_in(): void
    {
        $user = User::create([
            'name' => 'No Role',
            'email' => 'norole@example.com',
            'password' => 'Password@12345',
            'is_active' => true,
        ]);

        $this->assertNotNull($user->fresh());

        $this->from(route('admin.login'))
            ->post(route('admin.login.attempt'), [
                'email' => 'norole@example.com',
                'password' => 'Password@12345',
            ])
            ->assertSessionHasErrors('email');

        $this->assertGuest();
    }

    public function test_authenticated_user_can_log_out(): void
    {
        $user = User::where('email', 'admin@creativebrightstechnology.com')->firstOrFail();

        $this->actingAs($user)
            ->post(route('admin.logout'))
            ->assertRedirect(route('admin.login'));

        $this->assertGuest();
    }
}
