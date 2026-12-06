<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        $seeders = [
            RolePermissionSeeder::class,
            UserSeeder::class,
            SiteSettingSeeder::class,
            MenuSeeder::class,
            ServiceSeeder::class,
            ProjectSeeder::class,
            TeamMemberSeeder::class,
            TestimonialSeeder::class,
            FaqSeeder::class,
            BlogSeeder::class,
            PageSeeder::class,
        ];

        // Demo inquiries and subscribers are for local testing only and must
        // never be created on a production installation.
        if (! app()->environment('production')) {
            $seeders[] = SampleInquirySeeder::class;
        }

        $this->call($seeders);
    }
}
