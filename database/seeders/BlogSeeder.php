<?php

namespace Database\Seeders;

use App\Models\BlogCategory;
use App\Models\BlogPost;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Str;

class BlogSeeder extends Seeder
{
    public function run(): void
    {
        $categories = [
            ['Web Development', 'web-development', 'Laravel, Vue.js and modern application engineering.', '#0756D8'],
            ['Business Automation', 'business-automation', 'CRM, ERP, HRM and operational improvement.', '#1685FF'],
            ['UI/UX Design', 'ui-ux-design', 'Product design, usability and design systems.', '#7C3AED'],
            ['Digital Growth', 'digital-growth', 'SEO, performance and digital marketing.', '#0EA5A4'],
        ];

        foreach ($categories as [$name, $slug, $description, $color]) {
            BlogCategory::updateOrCreate(['slug' => $slug], compact('name', 'description', 'color'));
        }

        $author = User::where('email', 'admin@creativebrightstechnology.com')->first();

        $posts = [
            [
                'category' => 'web-development',
                'title' => 'How to Scope a Custom Web Application Without Regret',
                'slug' => 'how-to-scope-a-custom-web-application',
                'excerpt' => 'A practical scoping framework that protects budget, reduces rework and gives your development partner a realistic path to delivery.',
                'featured_image' => 'assets/images/blog/web-application-scoping.jpg',
                'body' => '<p>Most troubled software projects do not fail because the developers cannot write code. They fail because the scope was never a shared, testable understanding of what success looks like. A good scope is not a long list of features; it is an agreement about the problem, the users, the constraints and the first release.</p><h2>Start with the business outcome</h2><p>Before discussing screens, describe the outcome in measurable terms. “Reduce invoice processing time from three days to one” is a useful objective. “Build an invoicing module” is not. When the outcome is clear, the team can challenge features that do not contribute to it.</p><h2>Separate the first release from the full vision</h2><p>Every stakeholder has a picture of the finished product. That picture is valuable, but it should not all ship at once. Define a first release that solves the most painful part of the problem end to end. A smaller complete workflow produces better feedback than a broad set of half-finished screens.</p><h2>Write user stories with acceptance criteria</h2><p>A user story without acceptance criteria is an invitation to disagreement. For each important story, write down what must be true for it to be considered done: permissions, validation, error states, notifications and reporting. These details are cheap to agree now and expensive to debate later.</p><h2>Name the integrations early</h2><p>Payment providers, accounting systems, CRMs and messaging platforms are common sources of delay. List every external system, who owns the account, what credentials are required and whether a sandbox exists. If an integration has no documented API, treat that as a discovery task rather than an implementation detail.</p><h2>Agree the non-functional requirements</h2><p>Performance, accessibility, security and availability are not optional polish. Agree realistic targets: page load budgets, supported browsers, expected user concurrency, data retention and backup expectations. These requirements shape architecture and should be visible in the proposal.</p><h2>Plan for change deliberately</h2><p>Change is normal. The problem is unmanaged change. A simple change-control process — written request, impact assessment, approval, revised timeline — protects both sides. It also creates a useful record of why the product evolved.</p><h2>A scope you can test</h2><p>The best scope document is one a tester could use. If a feature cannot be verified, it is not ready to estimate. Spend the extra day on clarity before development starts; it is the highest-leverage day in the project.</p>',
                'published_at' => now()->subDays(48),
                'meta_description' => 'Learn a practical framework for scoping custom web applications: outcomes, first release, acceptance criteria, integrations and change control.',
                'is_featured' => true,
            ],
            [
                'category' => 'web-development',
                'title' => 'Laravel vs Off-the-Shelf SaaS: Choosing the Right Foundation',
                'slug' => 'laravel-vs-off-the-shelf-saas',
                'excerpt' => 'When a subscription tool is the sensible choice, and when a custom Laravel platform earns its investment.',
                'featured_image' => 'assets/images/blog/laravel-vs-saas.jpg',
                'body' => '<p>Every growing business reaches a point where its tools shape its operations more than its operations shape its tools. The build-versus-buy question is therefore not ideological. It is a question about where your process creates advantage and where it creates unnecessary overhead.</p><h2>Choose SaaS when the process is standard</h2><p>If your need is email, basic accounting, standard project tracking or a simple help desk, a mature SaaS product will usually deliver more capability sooner and at a lower total cost. You benefit from the vendor’s investment in compliance, integrations and reliability.</p><h2>Choose custom when the process is your advantage</h2><p>A custom platform makes sense when your workflow is distinctive, when several systems must share data in a specific way, or when per-user subscription costs grow faster than the value delivered. It also makes sense when you need ownership of the data model and the customer experience.</p><h2>Why Laravel is a strong custom foundation</h2><p>Laravel provides a mature ecosystem, strong security primitives, excellent database tooling and a large talent pool. It supports rapid delivery without sacrificing structure. For many business applications, that combination reduces the long-term cost of ownership compared with a bespoke framework or an over-extended CMS.</p><h2>Model the total cost honestly</h2><p>Custom software carries responsibilities that subscriptions hide: hosting, monitoring, security updates, backups and ongoing development. A realistic comparison includes those costs. The right question is not “what is cheaper in month one?” but “what is the five-year cost of this decision, including the value of flexibility?”</p><h2>A hybrid is often best</h2><p>Many successful stacks combine SaaS for commodity functions with a custom Laravel application for the core workflow. Use established tools for email delivery, payments and analytics; build the part of the business that differentiates you.</p>',
                'published_at' => now()->subDays(36),
                'meta_description' => 'A balanced guide to choosing between off-the-shelf SaaS and a custom Laravel application, including total cost and hybrid approaches.',
                'is_featured' => true,
            ],
            [
                'category' => 'business-automation',
                'title' => 'Five Signs Your Business Has Outgrown Spreadsheets',
                'slug' => 'five-signs-your-business-has-outgrown-spreadsheets',
                'excerpt' => 'Spreadsheets are excellent tools — until they become the system of record. Here are the warning signs.',
                'featured_image' => 'assets/images/blog/outgrown-spreadsheets.jpg',
                'body' => '<p>Spreadsheets are one of the most useful business tools ever created. They are flexible, familiar and immediately available. The trouble begins when a spreadsheet stops being an analysis tool and becomes the place where critical business decisions live.</p><h2>1. More than one person owns the truth</h2><p>If two departments maintain separate versions of the same customer, stock or pricing data, reconciliation becomes a permanent tax. The risk is not only wasted time; it is decisions made on stale or conflicting numbers.</p><h2>2. Manual work grows with volume</h2><p>A process that takes ten minutes at fifty orders per month becomes untenable at five hundred. Copy-paste workflows rarely fail dramatically; they simply consume more hours and introduce more errors as volume increases.</p><h2>3. Errors are discovered too late</h2><p>When validation depends on a person noticing a mistake, mistakes reach customers. A proper system can enforce required fields, check stock before confirming an order and preserve an audit trail of who changed what.</p><h2>4. Reporting requires a ritual</h2><p>If producing the monthly report involves exporting files, cleaning them and rebuilding formulas, the business is flying with delayed instruments. Operational systems should make reporting a by-product of normal work.</p><h2>5. Access control is guesswork</h2><p>Shared files rarely provide granular permissions. Sensitive salary, pricing or customer data ends up visible to people who do not need it. Role-based access in a real application is both a security and a compliance improvement.</p><h2>What to do next</h2><p>Do not replace every spreadsheet at once. Map the process that causes the most rework, define the minimum system that would make it reliable, and measure the improvement. A focused operational platform — CRM, inventory, HRM or invoicing — often pays for itself by removing a single recurring bottleneck.</p>',
                'published_at' => now()->subDays(30),
                'meta_description' => 'Five practical warning signs that spreadsheets have become a business risk, and how to prioritise the first operational system to build.',
                'is_featured' => false,
            ],
            [
                'category' => 'ui-ux-design',
                'title' => 'Designing Dashboards People Actually Use',
                'slug' => 'designing-dashboards-people-actually-use',
                'excerpt' => 'A dashboard is not a wall of charts. It is a decision-support tool. Here is how to design one with purpose.',
                'featured_image' => 'assets/images/blog/dashboard-design.jpg',
                'body' => '<p>Many dashboards are built by asking “what data do we have?” rather than “what decision does this person need to make?” The result is an attractive screen that nobody opens after the first week. Useful dashboards begin with a job to be done.</p><h2>Identify the decision, then the metric</h2><p>For each dashboard, write down the decisions it should support. A sales manager may need to know which deals are stuck, which representatives need help and whether the quarter is on track. Those questions produce a small set of meaningful metrics; a catalogue of every available number produces noise.</p><h2>Put the answer before the evidence</h2><p>The most important number should be immediately visible, with context that makes it interpretable: comparison to target, trend and a clear definition. Detail belongs below or behind a drill-down, not at the top of the screen.</p><h2>Design for the frequency of use</h2><p>A daily operational dashboard should prioritise speed and exceptions. A monthly executive view can afford more context and comparison. Treating both as the same product usually serves neither audience well.</p><h2>Make state obvious</h2><p>Users need to know whether data is current, delayed or incomplete. Loading, empty and error states are part of the design, not an afterthought. A dashboard that silently shows zero because a query failed is worse than one that shows an error.</p><h2>Use visual hierarchy, not decoration</h2><p>Colour should carry meaning. One accent colour for the primary action, a restrained palette for categories and clear typography will outperform gradients and animated charts. Accessibility matters here: contrast, labels and non-colour indicators make the product usable for more people.</p><h2>Test with real tasks</h2><p>Ask a real user to answer a real question using the dashboard. Watch where they look, what they misread and what they ignore. Five short sessions will reveal more than weeks of internal debate.</p>',
                'published_at' => now()->subDays(22),
                'meta_description' => 'How to design operational dashboards around decisions, hierarchy, data freshness and real user tasks.',
                'is_featured' => false,
            ],
            [
                'category' => 'digital-growth',
                'title' => 'Technical SEO Checklist for a Corporate Website Rebuild',
                'slug' => 'technical-seo-checklist-for-a-corporate-website-rebuild',
                'excerpt' => 'Protect your organic visibility during a redesign with this practical pre-launch SEO checklist.',
                'featured_image' => 'assets/images/blog/technical-seo-checklist.jpg',
                'body' => '<p>A website redesign is a commercial opportunity and a technical risk. Without deliberate SEO controls, a new site can lose years of accumulated search equity in a single deployment. This checklist covers the essentials we verify before and after launch.</p><h2>Inventory every existing URL</h2><p>Export all indexed URLs, sitemap entries and high-value landing pages. Record their current status, traffic and backlinks. Every URL should have a decision: keep, redirect or retire. Redirects should point to the closest relevant page, not the homepage by default.</p><h2>Preserve titles, metadata and structured data</h2><p>Shorter titles and cleaner copy are welcome, but the page’s core topic should remain recognisable. Keep canonical URLs self-referencing, maintain Open Graph and Twitter cards, and revalidate schema markup for the organisation, services, articles and breadcrumbs.</p><h2>Protect Core Web Vitals</h2><p>Compress and size images correctly, lazy-load below-the-fold media, defer non-critical scripts and avoid layout shift from late-loading fonts or embeds. Test on a throttled mobile connection, not only on a fast desktop.</p><h2>Make the site crawlable and legible</h2><p>Maintain a clean XML sitemap, a sensible robots.txt, unique H1s, descriptive alt text and internal links that use meaningful anchor text. Ensure important content is server-rendered rather than hidden behind client-side interaction.</p><h2>Plan the launch window</h2><p>Deploy during a low-traffic period, keep the old site accessible for comparison, monitor 404s and server errors closely, and submit the new sitemap immediately. Keep analytics and Search Console verification intact.</p><h2>Measure the aftermath</h2><p>Compare impressions, clicks, rankings and conversion behaviour for at least four weeks. Some fluctuation is normal; a sustained decline in a previously strong section usually indicates a redirect, content or rendering issue that should be investigated quickly.</p>',
                'published_at' => now()->subDays(15),
                'meta_description' => 'A technical SEO checklist for corporate website rebuilds: URL inventory, redirects, metadata, Core Web Vitals, sitemaps and post-launch monitoring.',
                'is_featured' => false,
            ],
            [
                'category' => 'business-automation',
                'title' => 'CRM Implementation: Start With the Sales Process, Not the Software',
                'slug' => 'crm-implementation-start-with-the-sales-process',
                'excerpt' => 'A CRM succeeds when it reflects how your team actually sells. Technology selection comes second.',
                'featured_image' => 'assets/images/blog/crm-implementation.jpg',
                'body' => '<p>CRM projects often begin with a product demo and end with a team that quietly returns to spreadsheets. The missing ingredient is usually process design. Software can enforce a workflow, but it cannot invent one that the team agrees with.</p><h2>Map the current journey</h2><p>Document how a lead becomes a customer today: where it originates, who qualifies it, what information is captured, which approvals are required and how handover happens. Include the exceptions — the deals that stall, the referrals that skip stages and the renewals that need special treatment.</p><h2>Agree the stages and exit criteria</h2><p>A pipeline is only useful if each stage has a clear definition. “Qualified” should mean something specific and verifiable. When stages and exit criteria are agreed, forecasting becomes more honest and coaching becomes more targeted.</p><h2>Decide what data matters</h2><p>More fields do not produce better insight. Identify the information the team needs to make decisions and remove the rest from mandatory entry. Clean, consistent data beats exhaustive data.</p><h2>Automate the repetitive, not the relational</h2><p>Automation should handle reminders, record creation, routing and reporting. It should not replace judgement in customer conversations. The best implementations free salespeople from admin so they can spend more time with clients.</p><h2>Train around scenarios</h2><p>Training that walks through the tool’s menus is forgettable. Training built around real scenarios — a new inbound lead, a stalled proposal, a renewal — gives the team a mental model they can apply immediately.</p><h2>Measure adoption, then outcomes</h2><p>Track login frequency, activity capture and pipeline hygiene alongside revenue. If adoption is low, investigate the workflow rather than blaming the team. A CRM that makes work harder will always lose to a spreadsheet that makes it easier.</p>',
                'published_at' => now()->subDays(7),
                'meta_description' => 'Why CRM implementation should begin with sales process mapping, stage definitions, data discipline, scenario training and adoption measurement.',
                'is_featured' => true,
            ],
        ];

        foreach ($posts as $post) {
            $category = BlogCategory::where('slug', $post['category'])->first();

            BlogPost::updateOrCreate(
                ['slug' => $post['slug']],
                [
                    'blog_category_id' => $category?->id,
                    'user_id' => $author?->id,
                    'title' => $post['title'],
                    'excerpt' => $post['excerpt'],
                    'body' => $post['body'],
                    'featured_image' => $post['featured_image'],
                    'status' => 'published',
                    'published_at' => $post['published_at'],
                    'meta_title' => $post['title'],
                    'meta_description' => $post['meta_description'],
                    'is_featured' => $post['is_featured'],
                    'views' => rand(120, 920),
                ]
            );
        }
    }
}
