<?php

namespace Database\Seeders;

use App\Models\Faq;
use Illuminate\Database\Seeder;

class FaqSeeder extends Seeder
{
    public function run(): void
    {
        $faqs = [
            ['General', 'What kind of company is Creative Brights Technology?', 'Creative Brights Technology is a software development and digital solutions company. We design and build custom websites, web applications, business systems, mobile applications and digital experiences for clients in Bangladesh and international markets.', 1],
            ['General', 'Which countries do you work with?', 'We work with clients across the United States, United Kingdom, Australia, Canada, Europe, Bangladesh and other international markets. Our delivery process is remote-first, with clear communication rhythms and timezone-aware scheduling.', 2],
            ['General', 'Where is your team based?', 'Our team is based in Dhanmondi, Dhaka, Bangladesh. We collaborate with international clients remotely and can align working hours for discovery workshops and regular delivery calls.', 3],
            ['Engagement', 'How do we start a project?', 'Start by sending an inquiry through our contact form or scheduling a consultation. We will arrange a discovery call to understand your goals, constraints and timeline, then prepare a written proposal with scope, milestones and investment.', 4],
            ['Engagement', 'How do you price projects?', 'Most projects are priced as fixed-scope milestones after discovery. For evolving products, we can work in a monthly retainer model with a prioritised backlog. You will always receive a clear proposal before work begins.', 5],
            ['Engagement', 'Do you sign NDAs?', 'Yes. We are happy to sign a mutual non-disclosure agreement before detailed discussions. Share your requirements and we will arrange the paperwork.', 6],
            ['Development', 'Which technologies do you use?', 'Our core stack is Laravel, PHP and MySQL on the backend, with Vue.js, Bootstrap and modern JavaScript on the frontend. For mobile we use cross-platform tooling, and we integrate payment, messaging and business APIs as required.', 7],
            ['Development', 'Will we own the source code?', 'Yes. On final payment, ownership of the custom source code and project assets is transferred to you according to the contract. Third-party libraries remain subject to their own licences.', 8],
            ['Development', 'Can you improve or maintain an existing system?', 'Yes. We begin with a technical audit of the existing codebase, database and infrastructure, then propose a prioritised plan for stabilisation, improvements or new features.', 9],
            ['Process', 'How do you keep us updated during a project?', 'You receive a project plan with milestones, regular progress updates and access to a staging environment for review. We use short feedback cycles so issues are resolved before they compound.', 10],
            ['Process', 'What happens after launch?', 'We provide a handover covering deployment, administration and content management. Optional maintenance plans include monitoring, security updates, backups and ongoing development support.', 11],
            ['Support', 'Do you provide ongoing support?', 'Yes. Support can be arranged as a monthly plan or on a per-request basis, depending on the system and your operational needs.', 12],
        ];

        foreach ($faqs as [$category, $question, $answer, $order]) {
            Faq::updateOrCreate(
                ['question' => $question],
                ['category' => $category, 'answer' => $answer, 'sort_order' => $order, 'is_published' => true]
            );
        }
    }
}
