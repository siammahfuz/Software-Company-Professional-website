<?php

namespace Database\Factories;

use App\Models\ProjectCategory;
use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

class ProjectFactory extends Factory
{
    public function definition(): array
    {
        $title = fake()->unique()->words(3, true);

        return [
            'project_category_id' => ProjectCategory::factory(),
            'title' => Str::title($title),
            'slug' => Str::slug($title).'-'.Str::random(4),
            'short_description' => fake()->sentence(14),
            'description' => '<p>'.fake()->paragraph().'</p><p>'.fake()->paragraph().'</p>',
            'technologies' => ['Laravel', 'MySQL', 'Vue.js'],
            'features' => [fake()->sentence(), fake()->sentence()],
            'is_featured' => true,
            'is_published' => true,
        ];
    }
}
