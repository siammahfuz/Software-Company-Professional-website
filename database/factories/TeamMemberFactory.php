<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

class TeamMemberFactory extends Factory
{
    public function definition(): array
    {
        return [
            'name' => fake()->name(),
            'slug' => fake()->unique()->slug(3),
            'position' => fake()->jobTitle(),
            'bio' => fake()->paragraph(),
            'is_published' => true,
        ];
    }
}
