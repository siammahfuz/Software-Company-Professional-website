<?php

namespace Database\Factories;

use Illuminate\Database\Eloquent\Factories\Factory;

class ContactMessageFactory extends Factory
{
    public function definition(): array
    {
        return [
            'name' => fake()->name(),
            'email' => fake()->safeEmail(),
            'phone' => fake()->phoneNumber(),
            'company' => fake()->company(),
            'service_interest' => 'Custom Website Development',
            'budget' => '$5,000 - $10,000',
            'message' => fake()->paragraph(),
            'preferred_contact' => 'email',
            'status' => 'new',
        ];
    }
}
