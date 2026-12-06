<?php

namespace Database\Seeders;

use App\Models\Permission;
use App\Models\Role;
use Illuminate\Database\Seeder;

class RolePermissionSeeder extends Seeder
{
    public function run(): void
    {
        $permissions = [
            ['Dashboard', 'dashboard.view', 'dashboard'],
            ['Manage Services', 'services.manage', 'content'],
            ['Manage Projects', 'projects.manage', 'content'],
            ['Manage Team', 'team.manage', 'content'],
            ['Manage Testimonials', 'testimonials.manage', 'content'],
            ['Manage FAQs', 'faqs.manage', 'content'],
            ['Manage Blog', 'blog.manage', 'content'],
            ['Manage Pages', 'pages.manage', 'content'],
            ['Manage Media', 'media.manage', 'content'],
            ['Manage Inquiries', 'messages.manage', 'communication'],
            ['Manage Subscribers', 'subscribers.manage', 'communication'],
            ['Manage Settings', 'settings.manage', 'system'],
            ['Manage Users', 'users.manage', 'system'],
            ['View Activity Log', 'activity.view', 'system'],
        ];

        foreach ($permissions as [$name, $slug, $group]) {
            Permission::updateOrCreate(['slug' => $slug], [
                'name' => $name,
                'group' => $group,
            ]);
        }

        $roles = [
            ['Super Administrator', 'super-admin', 'Full access to every part of the platform.', true],
            ['Administrator', 'admin', 'Content, communication and settings access.', true],
            ['Editor', 'editor', 'Creates and manages website content.', true],
            ['Viewer', 'viewer', 'Read-only access to inquiries and subscribers.', true],
        ];

        foreach ($roles as [$name, $slug, $description, $system]) {
            $role = Role::updateOrCreate(['slug' => $slug], [
                'name' => $name,
                'description' => $description,
                'is_system' => $system,
            ]);

            if ($slug === 'super-admin') {
                $role->permissions()->sync(Permission::pluck('id'));
            } elseif ($slug === 'admin') {
                $role->permissions()->sync(
                    Permission::whereNotIn('slug', ['users.manage'])->pluck('id')
                );
            } elseif ($slug === 'editor') {
                $role->permissions()->sync(
                    Permission::whereIn('slug', [
                        'dashboard.view', 'services.manage', 'projects.manage',
                        'team.manage', 'testimonials.manage', 'faqs.manage',
                        'blog.manage', 'pages.manage', 'media.manage',
                    ])->pluck('id')
                );
            } else {
                $role->permissions()->sync(
                    Permission::whereIn('slug', ['dashboard.view', 'messages.manage', 'subscribers.manage'])->pluck('id')
                );
            }
        }
    }
}
