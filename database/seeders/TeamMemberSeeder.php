<?php

namespace Database\Seeders;

use App\Models\TeamMember;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class TeamMemberSeeder extends Seeder
{
    public function run(): void
    {
        $team = [
            [
                'name' => 'Md Mahfuzur Rahman Siam',
                'position' => 'Founder, Managing Director & Chief Executive Officer',
                'bio' => 'Leads Creative Brights Technology with responsibility for company strategy, client partnerships and the delivery of software products that create measurable business value. Works closely with clients to turn ambitious ideas into practical, well-engineered digital solutions.',
                'photo' => 'assets/images/team/md-mahfuzur-rahman-siam.jpg',
                'email' => 'ksiam3409@gmail.com',
                'linkedin_url' => 'https://www.linkedin.com/company/creative-creative-brights-technology',
                'github_url' => 'https://github.com/siammahfuz',
                'is_leadership' => true,
                'sort_order' => 1,
            ],
            [
                'name' => 'Md Manowar Hossain',
                'position' => 'Director',
                'bio' => 'Supports organisational governance and strategic direction, helping the company maintain accountable growth and strong client relationships.',
                'is_leadership' => true,
                'sort_order' => 2,
            ],
            [
                'name' => 'Most Ferdousi Begum',
                'position' => 'Director',
                'bio' => 'Contributes to company leadership and operational oversight, with a focus on sustainable delivery and organisational development.',
                'is_leadership' => true,
                'sort_order' => 3,
            ],
            [
                'name' => 'Kanto Bhattacharya',
                'position' => 'Co-Founder, Web Developer',
                'bio' => 'Works across web application development and technical delivery, translating product requirements into reliable, maintainable software.',
                'is_leadership' => true,
                'sort_order' => 4,
            ],
            [
                'name' => 'Mr. Tanbir Rahman Shovon',
                'position' => 'UI/UX Designer and Marketing Strategist',
                'bio' => 'Connects interface design with marketing strategy so that digital products are not only usable but positioned to reach and convert the right audience.',
                'sort_order' => 5,
            ],
            [
                'name' => 'Md Kabir Hassan',
                'position' => 'App & Web Developer',
                'bio' => 'Builds web and mobile application features, with a focus on dependable implementation and responsive user experiences.',
                'sort_order' => 6,
            ],
            [
                'name' => 'Hasanur Rahman Kabir',
                'position' => 'App & Web Designer',
                'bio' => 'Designs application interfaces and visual systems that keep complex products clear, consistent and pleasant to use.',
                'sort_order' => 7,
            ],
            [
                'name' => 'Mostafizur Rahman',
                'position' => 'UI/UX Designer and Marketing Strategist',
                'bio' => 'Combines user experience design with digital marketing thinking to help products communicate clearly and perform across channels.',
                'sort_order' => 8,
            ],
        ];

        foreach ($team as $member) {
            TeamMember::updateOrCreate(
                ['slug' => Str::slug($member['name'])],
                array_merge($member, ['is_published' => true])
            );
        }
    }
}
