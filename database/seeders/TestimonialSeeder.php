<?php

namespace Database\Seeders;

use App\Models\Testimonial;
use Illuminate\Database\Seeder;

/**
 * These testimonials are carried over from the public company website.
 * They are editable and should be reviewed/verified by the company before launch.
 */
class TestimonialSeeder extends Seeder
{
    public function run(): void
    {
        $testimonials = [
            [
                'client_name' => 'James Carter',
                'client_title' => 'CEO',
                'company' => 'TechNova Solutions',
                'quote' => 'Creative Brights Technology delivered an exceptional digital solution for our company. Their professionalism and attention to detail truly stand out.',
                'sort_order' => 1,
            ],
            [
                'client_name' => 'Sophia Williams',
                'client_title' => 'Managing Director',
                'company' => 'BrightWave Media',
                'quote' => 'We saw significant improvement in our online presence after working with them. Their SEO and marketing strategy is highly effective.',
                'sort_order' => 2,
            ],
            [
                'client_name' => 'Daniel Roberts',
                'client_title' => 'CEO',
                'company' => 'NextGen Innovations',
                'quote' => 'Their CRM system streamlined our entire workflow. The team is skilled, responsive, and very easy to work with.',
                'sort_order' => 3,
            ],
            [
                'client_name' => 'Emma Johnson',
                'client_title' => 'Founder',
                'company' => 'PixelCraft Studio',
                'quote' => 'Amazing UI/UX design quality. Our customers love the new interface and engagement has increased significantly.',
                'sort_order' => 4,
            ],
            [
                'client_name' => 'Michael Brown',
                'client_title' => 'CTO',
                'company' => 'CloudSync Global',
                'quote' => 'Highly recommended for any business looking for scalable digital solutions. Their support and delivery are top-notch.',
                'sort_order' => 5,
            ],
        ];

        foreach ($testimonials as $testimonial) {
            Testimonial::updateOrCreate(
                ['client_name' => $testimonial['client_name'], 'company' => $testimonial['company']],
                array_merge($testimonial, ['rating' => 5, 'is_published' => true, 'is_featured' => true])
            );
        }
    }
}
