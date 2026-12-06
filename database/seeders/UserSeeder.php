<?php

namespace Database\Seeders;

use App\Models\Role;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;

class UserSeeder extends Seeder
{
    public function run(): void
    {
        $admin = User::updateOrCreate(
            ['email' => 'admin@creativebrightstechnology.com'],
            [
                'name' => 'Mahfuzur Rahman Siam',
                'password' => Hash::make('Admin@12345'),
                'job_title' => 'Founder, Managing Director & CEO',
                'phone' => '+8801308806509',
                'is_active' => true,
                'email_verified_at' => now(),
            ]
        );

        $admin->roles()->syncWithoutDetaching(
            Role::whereIn('slug', ['super-admin', 'admin'])->pluck('id')
        );

        $editor = User::updateOrCreate(
            ['email' => 'editor@creativebrightstechnology.com'],
            [
                'name' => 'Content Editor',
                'password' => Hash::make('Editor@12345'),
                'job_title' => 'Content Manager',
                'is_active' => true,
                'email_verified_at' => now(),
            ]
        );

        $editor->roles()->syncWithoutDetaching(
            Role::where('slug', 'editor')->pluck('id')
        );
    }
}
