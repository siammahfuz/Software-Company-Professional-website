<?php

namespace Database\Seeders;

use App\Models\ContactMessage;
use App\Models\NewsletterSubscriber;
use Illuminate\Database\Seeder;

class SampleInquirySeeder extends Seeder
{
    public function run(): void
    {
        $messages = [
            [
                'name' => 'Olivia Bennett',
                'email' => 'olivia.bennett@example.com',
                'phone' => '+44 20 7946 0958',
                'company' => 'Northbridge Retail',
                'service_interest' => 'E-commerce Development',
                'budget' => '$10,000 - $25,000',
                'message' => 'We are planning to replace our current online store and would like to discuss a custom Laravel build with better inventory controls and a faster checkout.',
                'preferred_contact' => 'email',
                'status' => 'new',
            ],
            [
                'name' => 'Marcus Reid',
                'email' => 'marcus@example.com',
                'phone' => '+1 415 555 0134',
                'company' => 'Reid Logistics',
                'service_interest' => 'Custom Business Automation',
                'budget' => '$5,000 - $10,000',
                'message' => 'We have a manual dispatch process that is slowing us down. Looking for advice on automating the handoff between sales and operations.',
                'preferred_contact' => 'phone',
                'status' => 'read',
            ],
            [
                'name' => 'Ayesha Rahman',
                'email' => 'ayesha@example.com',
                'phone' => '+880 1712 345678',
                'company' => 'Bright Path School',
                'service_interest' => 'School Management System',
                'budget' => '$5,000 - $10,000',
                'message' => 'We would like to understand the scope of a school management system covering admissions, fees and parent communication.',
                'preferred_contact' => 'whatsapp',
                'status' => 'replied',
            ],
            [
                'name' => 'Daniel Kim',
                'email' => 'daniel.kim@example.com',
                'phone' => '+61 2 5550 0187',
                'company' => 'Kim & Co Advisory',
                'service_interest' => 'Custom Website Development',
                'budget' => 'Under $5,000',
                'message' => 'Our corporate website is outdated and difficult to update. We need a modern site with a simple CMS and strong SEO foundations.',
                'preferred_contact' => 'email',
                'status' => 'new',
            ],
        ];

        foreach ($messages as $message) {
            ContactMessage::updateOrCreate(
                ['email' => $message['email'], 'message' => $message['message']],
                $message
            );
        }

        foreach (['hello@northbridge.example', 'team@reidlogistics.example', 'info@brightpath.example'] as $email) {
            NewsletterSubscriber::updateOrCreate(
                ['email' => $email],
                ['status' => 'active', 'subscribed_at' => now()->subDays(rand(1, 50))]
            );
        }
    }
}
