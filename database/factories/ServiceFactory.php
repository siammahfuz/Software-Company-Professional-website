<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;
use Illuminate\Support\Str;

class ServiceFactory extends Factory
{
    public function definition(): array
    {
        $title = fake()->unique()->words(3, true);

        return [
            'title' => Str::title($title),
            'slug' => Str::slug($title),
            'icon' => 'bi-code-slash',
            'tagline' => fake()->sentence(6),
            'excerpt' => fake()->paragraph(),
            'description' => '<p>'.fake()->paragraph().'</p><p>'.fake()->paragraph().'</p>',
            'challenges' => [fake()->sentence(), fake()->sentence()],
            'solutions' => [fake()->sentence(), fake()->sentence()],
            'features' => [fake()->sentence(), fake()->sentence(), fake()->sentence()],
            'technologies' => ['Laravel', 'MySQL', 'Vue.js'],
            'faqs' => [['question' => 'How long does it take?', 'answer' => 'It depends on scope.']],
            'is_featured' => true,
            'is_published' => true,
            'sort_order' => 0,
        ];
    }
}
