<?php

namespace Database\Seeders;

use App\Models\Menu;
use App\Models\MenuItem;
use Illuminate\Database\Seeder;

class MenuSeeder extends Seeder
{
    public function run(): void
    {
        $main = Menu::updateOrCreate(['location' => 'main'], ['name' => 'Main Navigation']);
        $footer = Menu::updateOrCreate(['location' => 'footer'], ['name' => 'Footer Navigation']);

        $main->items()->delete();
        $footer->items()->delete();

        $items = [
            ['Home', '/', 1],
            ['About', '/about', 2],
            ['Services', '/services', 3],
            ['Portfolio', '/projects', 4],
            ['Process', '/process', 5],
            ['Team', '/team', 6],
            ['Blog', '/blog', 7],
            ['Contact', '/contact', 8],
        ];

        foreach ($items as [$label, $url, $order]) {
            $main->items()->create([
                'label' => $label,
                'url' => $url,
                'sort_order' => $order,
                'is_active' => true,
            ]);
        }

        $footerItems = [
            ['About Us', '/about', 1],
            ['Services', '/services', 2],
            ['Our Work', '/projects', 3],
            ['Our Process', '/process', 4],
            ['Careers', '/contact', 5],
            ['Privacy Policy', '/privacy-policy', 6],
            ['Terms & Conditions', '/terms-and-conditions', 7],
            ['Cookie Policy', '/cookie-policy', 8],
        ];

        foreach ($footerItems as [$label, $url, $order]) {
            $footer->items()->create([
                'label' => $label,
                'url' => $url,
                'sort_order' => $order,
                'is_active' => true,
            ]);
        }
    }
}
