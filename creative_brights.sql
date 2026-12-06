-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 06, 2026 at 02:25 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `creative_brights`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
CREATE TABLE IF NOT EXISTS `activity_logs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `action` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `model_id` bigint UNSIGNED DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `properties` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `activity_logs_user_id_foreign` (`user_id`),
  KEY `activity_logs_model_type_model_id_index` (`model_type`,`model_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `model_type`, `model_id`, `description`, `properties`, `ip_address`, `created_at`, `updated_at`) VALUES
(1, 1, 'login', NULL, NULL, 'Signed in to the administration area', NULL, '127.0.0.1', '2026-12-05 10:24:34', '2026-12-05 10:24:34');

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

DROP TABLE IF EXISTS `blog_categories`;
CREATE TABLE IF NOT EXISTS `blog_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#0756D8',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blog_categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_categories`
--

INSERT INTO `blog_categories` (`id`, `name`, `slug`, `description`, `color`, `created_at`, `updated_at`) VALUES
(1, 'Web Development', 'web-development', 'Laravel, Vue.js and modern application engineering.', '#0756D8', '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(2, 'Business Automation', 'business-automation', 'CRM, ERP, HRM and operational improvement.', '#1685FF', '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(3, 'UI/UX Design', 'ui-ux-design', 'Product design, usability and design systems.', '#7C3AED', '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(4, 'Digital Growth', 'digital-growth', 'SEO, performance and digital marketing.', '#0EA5A4', '2026-12-05 09:46:42', '2026-12-05 09:46:42');

-- --------------------------------------------------------

--
-- Table structure for table `blog_posts`
--

DROP TABLE IF EXISTS `blog_posts`;
CREATE TABLE IF NOT EXISTS `blog_posts` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `blog_category_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `featured_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('draft','published') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `published_at` timestamp NULL DEFAULT NULL,
  `meta_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `views` bigint UNSIGNED NOT NULL DEFAULT '0',
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `blog_posts_slug_unique` (`slug`),
  KEY `blog_posts_blog_category_id_foreign` (`blog_category_id`),
  KEY `blog_posts_user_id_foreign` (`user_id`),
  KEY `blog_posts_status_index` (`status`),
  KEY `blog_posts_published_at_index` (`published_at`),
  KEY `blog_posts_is_featured_index` (`is_featured`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blog_posts`
--

INSERT INTO `blog_posts` (`id`, `blog_category_id`, `user_id`, `title`, `slug`, `excerpt`, `body`, `featured_image`, `status`, `published_at`, `meta_title`, `meta_description`, `views`, `is_featured`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 1, 'How to Scope a Custom Web Application Without Regret', 'how-to-scope-a-custom-web-application', 'A practical scoping framework that protects budget, reduces rework and gives your development partner a realistic path to delivery.', '<p>Most troubled software projects do not fail because the developers cannot write code. They fail because the scope was never a shared, testable understanding of what success looks like. A good scope is not a long list of features; it is an agreement about the problem, the users, the constraints and the first release.</p><h2>Start with the business outcome</h2><p>Before discussing screens, describe the outcome in measurable terms. “Reduce invoice processing time from three days to one” is a useful objective. “Build an invoicing module” is not. When the outcome is clear, the team can challenge features that do not contribute to it.</p><h2>Separate the first release from the full vision</h2><p>Every stakeholder has a picture of the finished product. That picture is valuable, but it should not all ship at once. Define a first release that solves the most painful part of the problem end to end. A smaller complete workflow produces better feedback than a broad set of half-finished screens.</p><h2>Write user stories with acceptance criteria</h2><p>A user story without acceptance criteria is an invitation to disagreement. For each important story, write down what must be true for it to be considered done: permissions, validation, error states, notifications and reporting. These details are cheap to agree now and expensive to debate later.</p><h2>Name the integrations early</h2><p>Payment providers, accounting systems, CRMs and messaging platforms are common sources of delay. List every external system, who owns the account, what credentials are required and whether a sandbox exists. If an integration has no documented API, treat that as a discovery task rather than an implementation detail.</p><h2>Agree the non-functional requirements</h2><p>Performance, accessibility, security and availability are not optional polish. Agree realistic targets: page load budgets, supported browsers, expected user concurrency, data retention and backup expectations. These requirements shape architecture and should be visible in the proposal.</p><h2>Plan for change deliberately</h2><p>Change is normal. The problem is unmanaged change. A simple change-control process — written request, impact assessment, approval, revised timeline — protects both sides. It also creates a useful record of why the product evolved.</p><h2>A scope you can test</h2><p>The best scope document is one a tester could use. If a feature cannot be verified, it is not ready to estimate. Spend the extra day on clarity before development starts; it is the highest-leverage day in the project.</p>', 'assets/images/blog/web-application-scoping.jpg', 'published', '2026-10-18 09:46:42', 'How to Scope a Custom Web Application Without Regret', 'Learn a practical framework for scoping custom web applications: outcomes, first release, acceptance criteria, integrations and change control.', 889, 1, '2026-12-05 09:46:42', '2026-12-05 10:26:33', NULL),
(2, 1, 1, 'Laravel vs Off-the-Shelf SaaS: Choosing the Right Foundation', 'laravel-vs-off-the-shelf-saas', 'When a subscription tool is the sensible choice, and when a custom Laravel platform earns its investment.', '<p>Every growing business reaches a point where its tools shape its operations more than its operations shape its tools. The build-versus-buy question is therefore not ideological. It is a question about where your process creates advantage and where it creates unnecessary overhead.</p><h2>Choose SaaS when the process is standard</h2><p>If your need is email, basic accounting, standard project tracking or a simple help desk, a mature SaaS product will usually deliver more capability sooner and at a lower total cost. You benefit from the vendor’s investment in compliance, integrations and reliability.</p><h2>Choose custom when the process is your advantage</h2><p>A custom platform makes sense when your workflow is distinctive, when several systems must share data in a specific way, or when per-user subscription costs grow faster than the value delivered. It also makes sense when you need ownership of the data model and the customer experience.</p><h2>Why Laravel is a strong custom foundation</h2><p>Laravel provides a mature ecosystem, strong security primitives, excellent database tooling and a large talent pool. It supports rapid delivery without sacrificing structure. For many business applications, that combination reduces the long-term cost of ownership compared with a bespoke framework or an over-extended CMS.</p><h2>Model the total cost honestly</h2><p>Custom software carries responsibilities that subscriptions hide: hosting, monitoring, security updates, backups and ongoing development. A realistic comparison includes those costs. The right question is not “what is cheaper in month one?” but “what is the five-year cost of this decision, including the value of flexibility?”</p><h2>A hybrid is often best</h2><p>Many successful stacks combine SaaS for commodity functions with a custom Laravel application for the core workflow. Use established tools for email delivery, payments and analytics; build the part of the business that differentiates you.</p>', 'assets/images/blog/laravel-vs-saas.jpg', 'published', '2026-10-30 09:46:42', 'Laravel vs Off-the-Shelf SaaS: Choosing the Right Foundation', 'A balanced guide to choosing between off-the-shelf SaaS and a custom Laravel application, including total cost and hybrid approaches.', 352, 1, '2026-12-05 09:46:42', '2026-12-05 10:26:33', NULL),
(3, 2, 1, 'Five Signs Your Business Has Outgrown Spreadsheets', 'five-signs-your-business-has-outgrown-spreadsheets', 'Spreadsheets are excellent tools — until they become the system of record. Here are the warning signs.', '<p>Spreadsheets are one of the most useful business tools ever created. They are flexible, familiar and immediately available. The trouble begins when a spreadsheet stops being an analysis tool and becomes the place where critical business decisions live.</p><h2>1. More than one person owns the truth</h2><p>If two departments maintain separate versions of the same customer, stock or pricing data, reconciliation becomes a permanent tax. The risk is not only wasted time; it is decisions made on stale or conflicting numbers.</p><h2>2. Manual work grows with volume</h2><p>A process that takes ten minutes at fifty orders per month becomes untenable at five hundred. Copy-paste workflows rarely fail dramatically; they simply consume more hours and introduce more errors as volume increases.</p><h2>3. Errors are discovered too late</h2><p>When validation depends on a person noticing a mistake, mistakes reach customers. A proper system can enforce required fields, check stock before confirming an order and preserve an audit trail of who changed what.</p><h2>4. Reporting requires a ritual</h2><p>If producing the monthly report involves exporting files, cleaning them and rebuilding formulas, the business is flying with delayed instruments. Operational systems should make reporting a by-product of normal work.</p><h2>5. Access control is guesswork</h2><p>Shared files rarely provide granular permissions. Sensitive salary, pricing or customer data ends up visible to people who do not need it. Role-based access in a real application is both a security and a compliance improvement.</p><h2>What to do next</h2><p>Do not replace every spreadsheet at once. Map the process that causes the most rework, define the minimum system that would make it reliable, and measure the improvement. A focused operational platform — CRM, inventory, HRM or invoicing — often pays for itself by removing a single recurring bottleneck.</p>', 'assets/images/blog/outgrown-spreadsheets.jpg', 'published', '2026-11-05 09:46:42', 'Five Signs Your Business Has Outgrown Spreadsheets', 'Five practical warning signs that spreadsheets have become a business risk, and how to prioritise the first operational system to build.', 649, 0, '2026-12-05 09:46:42', '2026-12-05 10:26:34', NULL),
(4, 3, 1, 'Designing Dashboards People Actually Use', 'designing-dashboards-people-actually-use', 'A dashboard is not a wall of charts. It is a decision-support tool. Here is how to design one with purpose.', '<p>Many dashboards are built by asking “what data do we have?” rather than “what decision does this person need to make?” The result is an attractive screen that nobody opens after the first week. Useful dashboards begin with a job to be done.</p><h2>Identify the decision, then the metric</h2><p>For each dashboard, write down the decisions it should support. A sales manager may need to know which deals are stuck, which representatives need help and whether the quarter is on track. Those questions produce a small set of meaningful metrics; a catalogue of every available number produces noise.</p><h2>Put the answer before the evidence</h2><p>The most important number should be immediately visible, with context that makes it interpretable: comparison to target, trend and a clear definition. Detail belongs below or behind a drill-down, not at the top of the screen.</p><h2>Design for the frequency of use</h2><p>A daily operational dashboard should prioritise speed and exceptions. A monthly executive view can afford more context and comparison. Treating both as the same product usually serves neither audience well.</p><h2>Make state obvious</h2><p>Users need to know whether data is current, delayed or incomplete. Loading, empty and error states are part of the design, not an afterthought. A dashboard that silently shows zero because a query failed is worse than one that shows an error.</p><h2>Use visual hierarchy, not decoration</h2><p>Colour should carry meaning. One accent colour for the primary action, a restrained palette for categories and clear typography will outperform gradients and animated charts. Accessibility matters here: contrast, labels and non-colour indicators make the product usable for more people.</p><h2>Test with real tasks</h2><p>Ask a real user to answer a real question using the dashboard. Watch where they look, what they misread and what they ignore. Five short sessions will reveal more than weeks of internal debate.</p>', 'assets/images/blog/dashboard-design.jpg', 'published', '2026-11-13 09:46:42', 'Designing Dashboards People Actually Use', 'How to design operational dashboards around decisions, hierarchy, data freshness and real user tasks.', 487, 0, '2026-12-05 09:46:42', '2026-12-05 18:55:30', NULL),
(5, 4, 1, 'Technical SEO Checklist for a Corporate Website Rebuild', 'technical-seo-checklist-for-a-corporate-website-rebuild', 'Protect your organic visibility during a redesign with this practical pre-launch SEO checklist.', '<p>A website redesign is a commercial opportunity and a technical risk. Without deliberate SEO controls, a new site can lose years of accumulated search equity in a single deployment. This checklist covers the essentials we verify before and after launch.</p><h2>Inventory every existing URL</h2><p>Export all indexed URLs, sitemap entries and high-value landing pages. Record their current status, traffic and backlinks. Every URL should have a decision: keep, redirect or retire. Redirects should point to the closest relevant page, not the homepage by default.</p><h2>Preserve titles, metadata and structured data</h2><p>Shorter titles and cleaner copy are welcome, but the page’s core topic should remain recognisable. Keep canonical URLs self-referencing, maintain Open Graph and Twitter cards, and revalidate schema markup for the organisation, services, articles and breadcrumbs.</p><h2>Protect Core Web Vitals</h2><p>Compress and size images correctly, lazy-load below-the-fold media, defer non-critical scripts and avoid layout shift from late-loading fonts or embeds. Test on a throttled mobile connection, not only on a fast desktop.</p><h2>Make the site crawlable and legible</h2><p>Maintain a clean XML sitemap, a sensible robots.txt, unique H1s, descriptive alt text and internal links that use meaningful anchor text. Ensure important content is server-rendered rather than hidden behind client-side interaction.</p><h2>Plan the launch window</h2><p>Deploy during a low-traffic period, keep the old site accessible for comparison, monitor 404s and server errors closely, and submit the new sitemap immediately. Keep analytics and Search Console verification intact.</p><h2>Measure the aftermath</h2><p>Compare impressions, clicks, rankings and conversion behaviour for at least four weeks. Some fluctuation is normal; a sustained decline in a previously strong section usually indicates a redirect, content or rendering issue that should be investigated quickly.</p>', 'assets/images/blog/technical-seo-checklist.jpg', 'published', '2026-11-20 09:46:42', 'Technical SEO Checklist for a Corporate Website Rebuild', 'A technical SEO checklist for corporate website rebuilds: URL inventory, redirects, metadata, Core Web Vitals, sitemaps and post-launch monitoring.', 774, 0, '2026-12-05 09:46:42', '2026-12-05 18:55:31', NULL),
(6, 2, 1, 'CRM Implementation: Start With the Sales Process, Not the Software', 'crm-implementation-start-with-the-sales-process', 'A CRM succeeds when it reflects how your team actually sells. Technology selection comes second.', '<p>CRM projects often begin with a product demo and end with a team that quietly returns to spreadsheets. The missing ingredient is usually process design. Software can enforce a workflow, but it cannot invent one that the team agrees with.</p><h2>Map the current journey</h2><p>Document how a lead becomes a customer today: where it originates, who qualifies it, what information is captured, which approvals are required and how handover happens. Include the exceptions — the deals that stall, the referrals that skip stages and the renewals that need special treatment.</p><h2>Agree the stages and exit criteria</h2><p>A pipeline is only useful if each stage has a clear definition. “Qualified” should mean something specific and verifiable. When stages and exit criteria are agreed, forecasting becomes more honest and coaching becomes more targeted.</p><h2>Decide what data matters</h2><p>More fields do not produce better insight. Identify the information the team needs to make decisions and remove the rest from mandatory entry. Clean, consistent data beats exhaustive data.</p><h2>Automate the repetitive, not the relational</h2><p>Automation should handle reminders, record creation, routing and reporting. It should not replace judgement in customer conversations. The best implementations free salespeople from admin so they can spend more time with clients.</p><h2>Train around scenarios</h2><p>Training that walks through the tool’s menus is forgettable. Training built around real scenarios — a new inbound lead, a stalled proposal, a renewal — gives the team a mental model they can apply immediately.</p><h2>Measure adoption, then outcomes</h2><p>Track login frequency, activity capture and pipeline hygiene alongside revenue. If adoption is low, investigate the workflow rather than blaming the team. A CRM that makes work harder will always lose to a spreadsheet that makes it easier.</p>', 'assets/images/blog/crm-implementation.jpg', 'published', '2026-11-28 09:46:42', 'CRM Implementation: Start With the Sales Process, Not the Software', 'Why CRM implementation should begin with sales process mapping, stage definitions, data discipline, scenario training and adoption measurement.', 466, 1, '2026-12-05 09:46:42', '2026-12-05 18:55:29', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('creative_brights_technology_cache_site_settings.all', 'a:30:{s:12:\"company_name\";s:27:\"Creative Brights Technology\";s:15:\"company_tagline\";s:52:\"Engineering Digital Excellence. Building the Future.\";s:13:\"company_email\";s:35:\"creativebrightstechnology@gmail.com\";s:13:\"company_phone\";s:14:\"+8801339908739\";s:23:\"company_phone_secondary\";s:14:\"+8801308806509\";s:15:\"company_address\";s:28:\"Dhanmondi, Dhaka, Bangladesh\";s:13:\"company_hours\";s:48:\"Sunday – Thursday, 9:00 AM – 6:00 PM (GMT+6)\";s:9:\"ceo_email\";s:19:\"ksiam3409@gmail.com\";s:9:\"ceo_phone\";s:14:\"+8801308806509\";s:15:\"whatsapp_number\";s:13:\"8801339908739\";s:18:\"notification_email\";s:35:\"creativebrightstechnology@gmail.com\";s:12:\"footer_about\";s:211:\"Creative Brights Technology is an international software development and digital solutions company. We help ambitious organisations design, build and scale digital products that create measurable business value.\";s:16:\"footer_copyright\";s:57:\"© 2026 Creative Brights Technology. All rights reserved.\";s:4:\"logo\";s:33:\"assets/images/brand/logo-mark.png\";s:10:\"logo_light\";s:33:\"assets/images/brand/logo-mark.png\";s:7:\"favicon\";s:34:\"assets/images/brand/favicon-32.png\";s:8:\"og_image\";s:32:\"assets/images/brand/og-cover.jpg\";s:16:\"seo_title_suffix\";s:27:\"Creative Brights Technology\";s:15:\"seo_description\";s:200:\"Creative Brights Technology builds custom software, web applications, e-commerce platforms, CRM, ERP and digital experiences for businesses across the US, UK, Australia, Canada, Europe and Bangladesh.\";s:12:\"seo_keywords\";s:188:\"software development company, Laravel development, custom web application, e-commerce development, CRM development, ERP development, UI UX design, SEO services, Bangladesh software company\";s:19:\"google_analytics_id\";s:0:\"\";s:21:\"google_search_console\";s:0:\"\";s:11:\"mail_mailer\";s:3:\"log\";s:9:\"smtp_host\";s:14:\"smtp.gmail.com\";s:9:\"smtp_port\";s:3:\"587\";s:13:\"smtp_username\";s:0:\"\";s:13:\"smtp_password\";s:0:\"\";s:15:\"smtp_encryption\";s:3:\"tls\";s:17:\"mail_from_address\";s:35:\"creativebrightstechnology@gmail.com\";s:14:\"mail_from_name\";s:27:\"Creative Brights Technology\";}', 2111877905);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
CREATE TABLE IF NOT EXISTS `contact_messages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service_interest` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `budget` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `preferred_contact` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'email',
  `status` enum('new','read','replied','archived') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'new',
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `read_at` timestamp NULL DEFAULT NULL,
  `replied_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contact_messages_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `phone`, `company`, `service_interest`, `budget`, `message`, `preferred_contact`, `status`, `ip_address`, `user_agent`, `read_at`, `replied_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Olivia Bennett', 'olivia.bennett@example.com', '+44 20 7946 0958', 'Northbridge Retail', 'E-commerce Development', '$10,000 - $25,000', 'We are planning to replace our current online store and would like to discuss a custom Laravel build with better inventory controls and a faster checkout.', 'email', 'new', NULL, NULL, NULL, NULL, '2026-12-05 09:46:42', '2026-12-05 09:46:42', NULL),
(2, 'Marcus Reid', 'marcus@example.com', '+1 415 555 0134', 'Reid Logistics', 'Custom Business Automation', '$5,000 - $10,000', 'We have a manual dispatch process that is slowing us down. Looking for advice on automating the handoff between sales and operations.', 'phone', 'read', NULL, NULL, NULL, NULL, '2026-12-05 09:46:42', '2026-12-05 09:46:42', NULL),
(3, 'Ayesha Rahman', 'ayesha@example.com', '+880 1712 345678', 'Bright Path School', 'School Management System', '$5,000 - $10,000', 'We would like to understand the scope of a school management system covering admissions, fees and parent communication.', 'whatsapp', 'replied', NULL, NULL, NULL, NULL, '2026-12-05 09:46:42', '2026-12-05 09:46:42', NULL),
(4, 'Daniel Kim', 'daniel.kim@example.com', '+61 2 5550 0187', 'Kim & Co Advisory', 'Custom Website Development', 'Under $5,000', 'Our corporate website is outdated and difficult to update. We need a modern site with a simple CMS and strong SEO foundations.', 'email', 'new', NULL, NULL, NULL, NULL, '2026-12-05 09:46:42', '2026-12-05 09:46:42', NULL),
(6, 'Md. Mahfuzur Rahman Siam', 'ksiam3409@gmail.com', '01308806509', 'Siam', 'Software Quality Assurance', 'Under $1,000', 'ghfffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff', 'email', 'new', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', NULL, NULL, '2026-12-05 12:10:21', '2026-12-05 12:10:21', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

DROP TABLE IF EXISTS `faqs`;
CREATE TABLE IF NOT EXISTS `faqs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'General',
  `question` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `answer` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `faqs_category_index` (`category`),
  KEY `faqs_is_published_index` (`is_published`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `category`, `question`, `answer`, `sort_order`, `is_published`, `created_at`, `updated_at`) VALUES
(1, 'General', 'What kind of company is Creative Brights Technology?', 'Creative Brights Technology is a software development and digital solutions company. We design and build custom websites, web applications, business systems, mobile applications and digital experiences for clients in Bangladesh and international markets.', 1, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(2, 'General', 'Which countries do you work with?', 'We work with clients across the United States, United Kingdom, Australia, Canada, Europe, Bangladesh and other international markets. Our delivery process is remote-first, with clear communication rhythms and timezone-aware scheduling.', 2, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(3, 'General', 'Where is your team based?', 'Our team is based in Dhanmondi, Dhaka, Bangladesh. We collaborate with international clients remotely and can align working hours for discovery workshops and regular delivery calls.', 3, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(4, 'Engagement', 'How do we start a project?', 'Start by sending an inquiry through our contact form or scheduling a consultation. We will arrange a discovery call to understand your goals, constraints and timeline, then prepare a written proposal with scope, milestones and investment.', 4, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(5, 'Engagement', 'How do you price projects?', 'Most projects are priced as fixed-scope milestones after discovery. For evolving products, we can work in a monthly retainer model with a prioritised backlog. You will always receive a clear proposal before work begins.', 5, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(6, 'Engagement', 'Do you sign NDAs?', 'Yes. We are happy to sign a mutual non-disclosure agreement before detailed discussions. Share your requirements and we will arrange the paperwork.', 6, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(7, 'Development', 'Which technologies do you use?', 'Our core stack is Laravel, PHP and MySQL on the backend, with Vue.js, Bootstrap and modern JavaScript on the frontend. For mobile we use cross-platform tooling, and we integrate payment, messaging and business APIs as required.', 7, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(8, 'Development', 'Will we own the source code?', 'Yes. On final payment, ownership of the custom source code and project assets is transferred to you according to the contract. Third-party libraries remain subject to their own licences.', 8, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(9, 'Development', 'Can you improve or maintain an existing system?', 'Yes. We begin with a technical audit of the existing codebase, database and infrastructure, then propose a prioritised plan for stabilisation, improvements or new features.', 9, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(10, 'Process', 'How do you keep us updated during a project?', 'You receive a project plan with milestones, regular progress updates and access to a staging environment for review. We use short feedback cycles so issues are resolved before they compound.', 10, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(11, 'Process', 'What happens after launch?', 'We provide a handover covering deployment, administration and content management. Optional maintenance plans include monitoring, security updates, backups and ongoing development support.', 11, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(12, 'Support', 'Do you provide ongoing support?', 'Yes. Support can be arranged as a monthly plan or on a per-request basis, depending on the system and your operational needs.', 12, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

DROP TABLE IF EXISTS `media`;
CREATE TABLE IF NOT EXISTS `media` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mime_type` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` bigint UNSIGNED NOT NULL DEFAULT '0',
  `alt_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uploaded_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `media_uploaded_by_foreign` (`uploaded_by`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
CREATE TABLE IF NOT EXISTS `menus` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `menus_location_unique` (`location`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `name`, `location`, `created_at`, `updated_at`) VALUES
(1, 'Main Navigation', 'main', '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(2, 'Footer Navigation', 'footer', '2026-12-05 09:46:41', '2026-12-05 09:46:41');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
CREATE TABLE IF NOT EXISTS `menu_items` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `menu_id` bigint UNSIGNED NOT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `target` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '_self',
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_items_menu_id_foreign` (`menu_id`),
  KEY `menu_items_parent_id_foreign` (`parent_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `menu_id`, `parent_id`, `label`, `url`, `target`, `icon`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'Home', '/', '_self', NULL, 1, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(2, 1, NULL, 'About', '/about', '_self', NULL, 2, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(3, 1, NULL, 'Services', '/services', '_self', NULL, 3, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(4, 1, NULL, 'Portfolio', '/projects', '_self', NULL, 4, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(5, 1, NULL, 'Process', '/process', '_self', NULL, 5, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(6, 1, NULL, 'Team', '/team', '_self', NULL, 6, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(7, 1, NULL, 'Blog', '/blog', '_self', NULL, 7, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(8, 1, NULL, 'Contact', '/contact', '_self', NULL, 8, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(9, 2, NULL, 'About Us', '/about', '_self', NULL, 1, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(10, 2, NULL, 'Services', '/services', '_self', NULL, 2, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(11, 2, NULL, 'Our Work', '/projects', '_self', NULL, 3, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(12, 2, NULL, 'Our Process', '/process', '_self', NULL, 4, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(13, 2, NULL, 'Careers', '/contact', '_self', NULL, 5, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(14, 2, NULL, 'Privacy Policy', '/privacy-policy', '_self', NULL, 6, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(15, 2, NULL, 'Terms & Conditions', '/terms-and-conditions', '_self', NULL, 7, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(16, 2, NULL, 'Cookie Policy', '/cookie-policy', '_self', NULL, 8, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_01_01_000001_create_roles_and_permissions_tables', 1),
(5, '2026_01_01_000002_create_cms_tables', 1),
(6, '2026_01_01_000003_create_blog_and_leads_tables', 1);

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscribers`
--

DROP TABLE IF EXISTS `newsletter_subscribers`;
CREATE TABLE IF NOT EXISTS `newsletter_subscribers` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','unsubscribed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subscribed_at` timestamp NULL DEFAULT NULL,
  `unsubscribed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `newsletter_subscribers_email_unique` (`email`),
  UNIQUE KEY `newsletter_subscribers_token_unique` (`token`),
  KEY `newsletter_subscribers_status_index` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `newsletter_subscribers`
--

INSERT INTO `newsletter_subscribers` (`id`, `email`, `name`, `token`, `status`, `ip_address`, `subscribed_at`, `unsubscribed_at`, `created_at`, `updated_at`) VALUES
(1, 'hello@northbridge.example', NULL, 'ecc40df84e8d449720e60365726e0eb2772b8065d06265a455f592c98b2b94ac', 'active', NULL, '2026-11-01 09:46:42', NULL, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(2, 'team@reidlogistics.example', NULL, '792ffe100caae67c615793b033aa6eab8bc3fcec49952dabbf2654e8dc79b60b', 'active', NULL, '2026-11-01 09:46:42', NULL, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(3, 'info@brightpath.example', NULL, '709210f54d9ad22416ef076f11127fbd1ed082bd75a7a087de007f837b5bf20f', 'active', NULL, '2026-11-09 09:46:42', NULL, '2026-12-05 09:46:42', '2026-12-05 09:46:42'),
(5, 'ksiam3409@gmail.com', NULL, '70f1fa0514302b64cf57abdb08c6d4f49ccf710a5460a56abef62c1ce45c1724', 'active', '127.0.0.1', '2026-12-05 12:01:34', NULL, '2026-12-05 12:01:34', '2026-12-05 12:01:34');

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

DROP TABLE IF EXISTS `pages`;
CREATE TABLE IF NOT EXISTS `pages` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `meta_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `show_in_footer` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pages_slug_unique` (`slug`),
  KEY `pages_is_published_index` (`is_published`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `title`, `slug`, `content`, `meta_title`, `meta_description`, `is_published`, `show_in_footer`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Privacy Policy', 'privacy-policy', '<p>Creative Brights Technology (“we”, “us” or “our”) respects your privacy. This policy explains what information we collect through this website, why we collect it and how we protect it.</p>\n<h2>1. Information we collect</h2>\n<p>We collect information you voluntarily provide through our contact forms, newsletter subscription and project inquiry forms. This may include your name, email address, telephone number, company name, service interest, budget range, preferred contact method and the details of your message.</p>\n<p>We also collect limited technical information automatically, such as browser type, device type, approximate location derived from IP address, referring pages and pages visited. This information helps us understand how the website is used and improve its performance.</p>\n<h2>2. How we use information</h2>\n<ul><li>To respond to inquiries and provide requested information or proposals.</li><li>To deliver services and manage our working relationship with clients.</li><li>To send newsletters and updates where you have opted in.</li><li>To improve website performance, security and user experience.</li><li>To comply with legal and accounting obligations.</li></ul>\n<h2>3. Lawful basis</h2>\n<p>Where applicable, we process personal data on the basis of your consent, our legitimate interest in operating and improving our business, the performance of a contract, or compliance with a legal obligation.</p>\n<h2>4. Sharing information</h2>\n<p>We do not sell personal information. We may share information with trusted service providers who help us operate the website and deliver services — for example hosting, email delivery and analytics providers — under appropriate confidentiality and data-processing arrangements. We may also disclose information where required by law.</p>\n<h2>5. Data retention</h2>\n<p>Inquiry records are retained only as long as necessary for the purpose they were collected, for an ongoing business relationship, or to meet legal and accounting requirements. Newsletter records are retained until you unsubscribe or request deletion.</p>\n<h2>6. Your rights</h2>\n<p>Depending on your location, you may have the right to access, correct, delete, restrict or object to the processing of your personal information, and to request a portable copy. To exercise these rights, contact us at creativebrightstechnology@gmail.com.</p>\n<h2>7. Security</h2>\n<p>We use administrative and technical safeguards including encrypted connections, access controls, password hashing and regular software updates. No online transmission is completely secure, but we work to protect your information appropriately.</p>\n<h2>8. International transfers</h2>\n<p>We may use service providers located outside your country. Where this occurs, we take reasonable steps to ensure appropriate safeguards are in place.</p>\n<h2>9. Children</h2>\n<p>Our services are intended for businesses and professional users. We do not knowingly collect personal information from children.</p>\n<h2>10. Changes to this policy</h2>\n<p>We may update this policy from time to time. The revised version will be published on this page with an updated effective date.</p>\n<h2>11. Contact</h2>\n<p>Questions about this policy can be sent to creativebrightstechnology@gmail.com or by post to Dhanmondi, Dhaka, Bangladesh.</p>', 'Privacy Policy', 'How Creative Brights Technology collects, uses and protects your personal information.', 1, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42', NULL),
(2, 'Terms and Conditions', 'terms-and-conditions', '<p>These Terms and Conditions govern your use of the Creative Brights Technology website and the information, materials and services made available through it. By using this website, you agree to these terms.</p>\n<h2>1. About us</h2>\n<p>Creative Brights Technology is a software development and digital solutions company based in Dhanmondi, Dhaka, Bangladesh. You can contact us at creativebrightstechnology@gmail.com.</p>\n<h2>2. Website use</h2>\n<p>You may use this website for lawful purposes connected with evaluating or engaging our services. You must not attempt to gain unauthorised access to the website, interfere with its operation, introduce malicious code, scrape content at scale or use it in a way that infringes the rights of others.</p>\n<h2>3. Intellectual property</h2>\n<p>Unless otherwise stated, the content, design, graphics, code and branding on this website are owned by or licensed to Creative Brights Technology. You may not reproduce, distribute or create derivative works without written permission. Client project information is presented for portfolio purposes and remains subject to the relevant client agreements.</p>\n<h2>4. Service engagements</h2>\n<p>Information on this website is for general marketing purposes and does not constitute a binding offer. Any engagement for services is governed by a separate written proposal, statement of work or contract, which will prevail over general website content.</p>\n<h2>5. Proposals and pricing</h2>\n<p>Indicative pricing, timelines or budget ranges shown on the website are not commitments. Final scope, pricing and delivery dates are confirmed in a written proposal after discovery.</p>\n<h2>6. Third-party links</h2>\n<p>This website may contain links to third-party sites. We do not control those sites and are not responsible for their content, availability or privacy practices.</p>\n<h2>7. Disclaimer</h2>\n<p>We aim to keep website content accurate and current, but we make no warranty that it is complete, error-free or suitable for any particular purpose. To the extent permitted by law, we disclaim liability for indirect or consequential loss arising from use of this website.</p>\n<h2>8. Limitation of liability</h2>\n<p>Nothing in these terms limits liability that cannot be limited by law. Subject to that, our total liability arising from use of this website will not exceed the amount paid by you for the specific service giving rise to the claim.</p>\n<h2>9. Privacy</h2>\n<p>Our collection and use of personal information is described in our Privacy Policy and Cookie Policy.</p>\n<h2>10. Governing law</h2>\n<p>These terms are governed by the laws of Bangladesh. Any dispute will be subject to the jurisdiction of the courts of Dhaka, Bangladesh, unless a separate written agreement provides otherwise.</p>\n<h2>11. Changes</h2>\n<p>We may revise these terms from time to time. Continued use of the website after changes are published constitutes acceptance of the revised terms.</p>', 'Terms and Conditions', 'The terms that govern use of the Creative Brights Technology website and services.', 1, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42', NULL),
(3, 'Cookie Policy', 'cookie-policy', '<p>This Cookie Policy explains how Creative Brights Technology uses cookies and similar technologies on this website.</p>\n<h2>1. What are cookies?</h2>\n<p>Cookies are small text files stored on your device when you visit a website. They help the website remember your actions and preferences over time, keep secure sessions working and provide anonymised usage information.</p>\n<h2>2. Cookies we use</h2>\n<ul><li><strong>Essential cookies:</strong> required for the website to function securely, including session management and CSRF protection. These cannot be disabled through this website.</li><li><strong>Analytics cookies:</strong> used, where enabled, to understand how visitors use the site so we can improve content and performance. These are only set when an analytics service has been configured.</li><li><strong>Preference cookies:</strong> may remember choices such as dismissed notices or interface preferences.</li></ul>\n<h2>3. Managing cookies</h2>\n<p>You can control or delete cookies through your browser settings. Blocking essential cookies may prevent parts of the website from working properly. To opt out of analytics collection, use the browser controls or any consent mechanism provided on the site.</p>\n<h2>4. Third-party services</h2>\n<p>If we enable third-party analytics, embedded video or social media features, those providers may set their own cookies. Their use of information is governed by their respective privacy policies.</p>\n<h2>5. Changes to this policy</h2>\n<p>We may update this Cookie Policy when our use of cookies changes. The updated version will be posted on this page.</p>\n<h2>6. Contact</h2>\n<p>For questions about this policy, contact us at creativebrightstechnology@gmail.com.</p>', 'Cookie Policy', 'How Creative Brights Technology uses cookies and how you can manage them.', 1, 1, '2026-12-05 09:46:42', '2026-12-05 09:46:42', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_slug_unique` (`slug`),
  KEY `permissions_group_index` (`group`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `slug`, `group`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Dashboard', 'dashboard.view', 'dashboard', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(2, 'Manage Services', 'services.manage', 'content', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(3, 'Manage Projects', 'projects.manage', 'content', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(4, 'Manage Team', 'team.manage', 'content', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(5, 'Manage Testimonials', 'testimonials.manage', 'content', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(6, 'Manage FAQs', 'faqs.manage', 'content', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(7, 'Manage Blog', 'blog.manage', 'content', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(8, 'Manage Pages', 'pages.manage', 'content', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(9, 'Manage Media', 'media.manage', 'content', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(10, 'Manage Inquiries', 'messages.manage', 'communication', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(11, 'Manage Subscribers', 'subscribers.manage', 'communication', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(12, 'Manage Settings', 'settings.manage', 'system', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(13, 'Manage Users', 'users.manage', 'system', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(14, 'View Activity Log', 'activity.view', 'system', NULL, '2026-12-05 09:46:38', '2026-12-05 09:46:38');

-- --------------------------------------------------------

--
-- Table structure for table `permission_role`
--

DROP TABLE IF EXISTS `permission_role`;
CREATE TABLE IF NOT EXISTS `permission_role` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `permission_role_role_id_foreign` (`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permission_role`
--

INSERT INTO `permission_role` (`permission_id`, `role_id`) VALUES
(1, 1),
(2, 1),
(3, 1),
(4, 1),
(5, 1),
(6, 1),
(7, 1),
(8, 1),
(9, 1),
(10, 1),
(11, 1),
(12, 1),
(13, 1),
(14, 1),
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(5, 2),
(6, 2),
(7, 2),
(8, 2),
(9, 2),
(10, 2),
(11, 2),
(12, 2),
(14, 2),
(1, 3),
(2, 3),
(3, 3),
(4, 3),
(5, 3),
(6, 3),
(7, 3),
(8, 3),
(9, 3),
(1, 4),
(10, 4),
(11, 4);

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

DROP TABLE IF EXISTS `projects`;
CREATE TABLE IF NOT EXISTS `projects` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `project_category_id` bigint UNSIGNED DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `short_description` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `technologies` json DEFAULT NULL,
  `features` json DEFAULT NULL,
  `github_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `live_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `completed_at` date DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `meta_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `projects_slug_unique` (`slug`),
  KEY `projects_project_category_id_foreign` (`project_category_id`),
  KEY `projects_is_featured_index` (`is_featured`),
  KEY `projects_is_published_index` (`is_published`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`id`, `project_category_id`, `title`, `slug`, `client_name`, `cover_image`, `short_description`, `description`, `technologies`, `features`, `github_url`, `live_url`, `completed_at`, `is_featured`, `is_published`, `sort_order`, `meta_title`, `meta_description`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 1, 'E-Commerce Website', 'ecommerce-website', NULL, 'assets/images/projects/ecommerce-website.jpg', 'A complete online store with product discovery, secure checkout, order tracking and a full administration suite.', '<p>This full-stack e-commerce platform was built to demonstrate how a modern online store can combine a polished storefront with dependable operational controls. The application covers the complete commerce lifecycle — from product discovery and wishlists to checkout, payment and fulfilment — in one integrated Laravel and Vue.js system.</p><p>The storefront is built around fast product discovery. Customers can browse structured categories, filter by price and rating, compare product details and move between a basket and wishlist without friction. The checkout flow supports saved addresses and multiple payment options, while the customer account area provides order history and status tracking.</p><p>On the operational side, the administration dashboard gives the store team control over products, stock levels, orders, discount codes, customers and role-based access. The architecture was intentionally designed for extension: marketplace support, subscription billing and warehouse-level inventory synchronisation can be added without reworking the core domain.</p><h3>Project scope</h3><ul><li>Customer storefront and account area</li><li>Product, variant and inventory management</li><li>Cart, checkout and payment integration</li><li>Order lifecycle and fulfilment tracking</li><li>Admin dashboard with role-based access</li></ul>', '[\"Laravel\", \"Vue.js\", \"MySQL\", \"Stripe\", \"PayPal\", \"Bootstrap\"]', '[\"Product catalogue with category, price and rating filters\", \"Product detail pages with image galleries and variants\", \"Shopping cart, wishlist and saved addresses\", \"Secure checkout with Stripe and PayPal integration\", \"Customer accounts with order history and tracking\", \"Reviews and ratings\", \"Coupons, discounts and promotional pricing\", \"Admin dashboard for products, orders, customers and stock\", \"Role-based access control\", \"Responsive mobile-first interface\"]', 'https://github.com/siammahfuz/E-commerce-website', NULL, '2024-06-01', 1, 1, 1, NULL, NULL, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(2, 1, 'Garments Products Selling Website', 'garments-products-selling-website', NULL, 'assets/images/projects/garments-website.jpg', 'A fashion and garments storefront designed around size, colour and fit, with inventory controls built for retail.', '<p>Built for the garments sector, this platform addresses the details that general e-commerce software usually ignores: size charts, fabric information, colour and fit variants, and inventory that changes quickly across seasons.</p><p>Customers can browse men’s, women’s and kids’ collections, filter by size and colour, and view rich product detail pages before checking out. The backend gives the retail team a practical view of stock and orders so that promotional activity does not create overselling or fulfilment surprises.</p><p>The front end is mobile-first, recognising that fashion discovery frequently happens on a phone, and the catalogue architecture supports seasonal collections and future multi-vendor expansion.</p><h3>Project scope</h3><ul><li>Garments-specific catalogue and variants</li><li>Size chart and fabric information</li><li>Advanced filter and search experience</li><li>Inventory and order management</li></ul>', '[\"Laravel\", \"Vue.js\", \"MySQL\", \"Stripe\", \"PayPal\"]', '[\"Category-led catalogue for men, women and kids\", \"Size, colour and fit variants\", \"Size charts and fabric details\", \"Advanced search and filtering\", \"Wishlist and shopping cart\", \"Secure checkout with multiple payment options\", \"Order confirmation and tracking\", \"Inventory and stock management\", \"Seasonal promotions and discounts\", \"Responsive mobile-first design\"]', 'https://github.com/siammahfuz/Garments-products-selling-website', NULL, '2024-08-15', 1, 1, 2, NULL, NULL, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(3, 3, 'Online Course Selling Website', 'online-course-selling-website', NULL, 'assets/images/projects/course-website.jpg', 'A learning platform for course discovery, secure enrollment, video delivery and student progress tracking.', '<p>This online learning platform connects instructors and students in a structured course marketplace. Students can explore the catalogue, preview lessons, enrol securely and continue learning from a personal dashboard.</p><p>Instructors receive tools to publish course content, manage lessons and monitor enrolment, while administrators oversee categories, payments and platform reporting. Progress tracking gives students a clear sense of momentum, and certificates recognise completed programmes.</p><p>The system is designed to grow beyond a simple video library: subscription access, live sessions, drip content and discussion communities can be layered onto the existing course model.</p><h3>Project scope</h3><ul><li>Course catalogue and instructor profiles</li><li>Secure enrolment and payment</li><li>Lesson delivery and progress tracking</li><li>Certificates and student dashboard</li></ul>', '[\"Laravel\", \"Vue.js\", \"MySQL\", \"Stripe\", \"PayPal\", \"Video streaming\"]', '[\"Course catalogue with categories and skill levels\", \"Instructor profiles and course management\", \"Course detail pages with previews and syllabus\", \"Secure enrollment and checkout\", \"Video lesson delivery\", \"Student progress tracking\", \"Certificates on completion\", \"Reviews and ratings\", \"Admin dashboard for courses, users and payments\", \"Responsive learning experience\"]', 'https://github.com/siammahfuz/online-course-selling-website', NULL, '2024-10-10', 1, 1, 3, NULL, NULL, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(4, 2, 'CRM — Customer Relationship Management', 'crm-customer-relationship-management', NULL, 'assets/images/projects/crm-system.jpg', 'A sales-focused CRM with lead capture, visual pipelines, activity tracking and customer 360° reporting.', '<p>This CRM was designed to give sales teams a practical alternative to spreadsheets and scattered inboxes. Contacts, companies, leads and opportunities live in one system, with a visual pipeline that makes the state of every deal immediately clear.</p><p>Every interaction — call, email, meeting or note — can be recorded against the customer timeline. Tasks and reminders keep follow-ups moving, while role-based access ensures that sales representatives, managers and administrators see the right information.</p><p>Reporting converts day-to-day activity into management insight: pipeline value, conversion rates, source performance and revenue forecasts. The data model supports custom pipelines and future AI-assisted lead scoring.</p><h3>Project scope</h3><ul><li>Contact and company management</li><li>Lead capture and qualification</li><li>Visual deal pipeline</li><li>Activity tracking and follow-ups</li><li>Sales reporting</li></ul>', '[\"Laravel\", \"Vue.js\", \"MySQL\", \"Chart.js\", \"Email integration\"]', '[\"Contact and company management\", \"Lead capture from web forms\", \"Drag-and-drop opportunity pipeline\", \"Activity timeline for calls, emails and meetings\", \"Tasks and follow-up reminders\", \"Notes and file attachments\", \"CSV contact import\", \"Role-based access for reps and managers\", \"Sales and activity reporting\", \"Customer 360° view\"]', 'https://github.com/siammahfuz/CRM-Customer-Relationship-Management', NULL, '2024-12-05', 1, 1, 4, NULL, NULL, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(5, 2, 'HRM — Human Resource Management', 'hrm-human-resource-management', NULL, 'assets/images/projects/hrm-system.jpg', 'An HR platform covering employee records, attendance, leave, payroll inputs and performance workflows.', '<p>This HRM system brings the employee lifecycle into one secure platform. HR teams can maintain accurate employee records, manage departments and designations, and run attendance and leave processes without relying on manual registers.</p><p>Managers gain visibility into team attendance, pending approvals and performance reviews, while employees can access their own profile, request leave and download payslips through a self-service portal.</p><p>The system was built with multi-branch operations in mind. Shift schedules, holidays and approval chains can be configured to match the organisation rather than forcing the organisation to match the software.</p><h3>Project scope</h3><ul><li>Employee directory and documents</li><li>Attendance and shift tracking</li><li>Leave requests and approvals</li><li>Payroll inputs and payslips</li><li>Performance and onboarding</li></ul>', '[\"Laravel\", \"Vue.js\", \"MySQL\", \"PDF generation\", \"Email/SMS\"]', '[\"Employee profiles and organisational directory\", \"Department and designation management\", \"Attendance tracking with shift support\", \"Leave request and approval workflow\", \"Payroll inputs and payslip generation\", \"Holiday and working calendar\", \"Document management\", \"Onboarding checklists\", \"Performance review workflow\", \"Employee self-service portal\"]', 'https://github.com/siammahfuz/HRM-Human-Resource-Management-System', NULL, '2025-02-20', 1, 1, 5, NULL, NULL, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(6, 2, 'Invoice Management System', 'invoice-management-system', NULL, 'assets/images/projects/invoice-system.jpg', 'Automated invoicing, payment tracking and receivables reporting for service businesses.', '<p>This invoice management platform replaces manual billing with a controlled, auditable workflow. Invoices are generated from reusable templates with line items, tax rules and sequential numbering, then delivered to clients with a clear payment status.</p><p>Finance teams can track paid, unpaid and partially paid invoices, issue credit notes and schedule reminders for overdue accounts. Clients receive a portal where they can review invoice history, download documents and settle payments online.</p><p>Reporting brings receivables ageing, revenue trends and tax summaries into one place, reducing the month-end reconciliation burden and giving leadership a reliable view of cash flow.</p><h3>Project scope</h3><ul><li>Quotation and invoice generation</li><li>Payment tracking and reminders</li><li>Client portal</li><li>Receivables and revenue reporting</li></ul>', '[\"Laravel\", \"Vue.js\", \"MySQL\", \"Stripe\", \"PDF engine\"]', '[\"Client and vendor management\", \"Quotations, invoices and credit notes\", \"Line items, tax and discount handling\", \"PDF invoice templates\", \"Payment status tracking\", \"Recurring invoices\", \"Overdue reminders\", \"Expense recording\", \"Client payment portal\", \"Receivables ageing and revenue reports\"]', 'https://github.com/siammahfuz/Invoice-Management-System', NULL, '2025-04-12', 1, 1, 6, NULL, NULL, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(7, 3, 'School Management System', 'school-management-system', NULL, 'assets/images/projects/school-system.jpg', 'A complete academic and administrative platform for admissions, attendance, exams, fees and parent communication.', '<p>This school management system was built to connect academic and administrative operations in a single platform. Admissions, class and section management, timetables, attendance, exams and fee collection all share one consistent data model.</p><p>Teachers can record attendance and marks efficiently, administrators can generate report cards and fee receipts, and parents receive a portal with visibility into their child’s progress and school notices.</p><p>The platform also supports library issue and return, transport routes and staff records, making it a practical operating system for a school rather than a narrow add-on.</p><h3>Project scope</h3><ul><li>Admissions and student records</li><li>Classes, sections and timetables</li><li>Attendance, exams and results</li><li>Fees, library and transport</li><li>Parent and student portals</li></ul>', '[\"Laravel\", \"Vue.js\", \"MySQL\", \"PDF generation\", \"SMS/Email\"]', '[\"Student admission and enrollment\", \"Class and section management\", \"Timetable and schedule builder\", \"Attendance tracking\", \"Exam scheduling and mark entry\", \"Report cards and grade generation\", \"Fee collection and receipts\", \"Teacher and staff profiles\", \"Notice board and announcements\", \"Parent and student portal\"]', 'https://github.com/siammahfuz/School-Management-System', NULL, '2025-06-18', 1, 1, 7, NULL, NULL, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `project_categories`
--

DROP TABLE IF EXISTS `project_categories`;
CREATE TABLE IF NOT EXISTS `project_categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '#0756D8',
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `project_categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_categories`
--

INSERT INTO `project_categories` (`id`, `name`, `slug`, `description`, `color`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'E-commerce', 'ecommerce', 'Online stores, marketplaces and product-led commerce platforms.', '#0756D8', 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(2, 'Business Systems', 'business-systems', 'CRM, HRM, invoicing and operational management platforms.', '#1685FF', 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(3, 'Education', 'education', 'Learning, course delivery and school management platforms.', '#0EA5A4', 3, '2026-12-05 09:46:41', '2026-12-05 09:46:41');

-- --------------------------------------------------------

--
-- Table structure for table `project_images`
--

DROP TABLE IF EXISTS `project_images`;
CREATE TABLE IF NOT EXISTS `project_images` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `project_id` bigint UNSIGNED NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caption` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `project_images_project_id_foreign` (`project_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_images`
--

INSERT INTO `project_images` (`id`, `project_id`, `image_path`, `caption`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 1, 'assets/images/projects/gallery/ecommerce-website-1.svg', 'E-Commerce Website — interface preview 1', 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(2, 1, 'assets/images/projects/gallery/ecommerce-website-2.svg', 'E-Commerce Website — interface preview 2', 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(3, 2, 'assets/images/projects/gallery/garments-products-selling-website-1.svg', 'Garments Products Selling Website — interface preview 1', 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(4, 2, 'assets/images/projects/gallery/garments-products-selling-website-2.svg', 'Garments Products Selling Website — interface preview 2', 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(5, 3, 'assets/images/projects/gallery/online-course-selling-website-1.svg', 'Online Course Selling Website — interface preview 1', 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(6, 3, 'assets/images/projects/gallery/online-course-selling-website-2.svg', 'Online Course Selling Website — interface preview 2', 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(7, 4, 'assets/images/projects/gallery/crm-customer-relationship-management-1.svg', 'CRM — Customer Relationship Management — interface preview 1', 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(8, 4, 'assets/images/projects/gallery/crm-customer-relationship-management-2.svg', 'CRM — Customer Relationship Management — interface preview 2', 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(9, 5, 'assets/images/projects/gallery/hrm-human-resource-management-1.svg', 'HRM — Human Resource Management — interface preview 1', 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(10, 5, 'assets/images/projects/gallery/hrm-human-resource-management-2.svg', 'HRM — Human Resource Management — interface preview 2', 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(11, 6, 'assets/images/projects/gallery/invoice-management-system-1.svg', 'Invoice Management System — interface preview 1', 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(12, 6, 'assets/images/projects/gallery/invoice-management-system-2.svg', 'Invoice Management System — interface preview 2', 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(13, 7, 'assets/images/projects/gallery/school-management-system-1.svg', 'School Management System — interface preview 1', 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41'),
(14, 7, 'assets/images/projects/gallery/school-management-system-2.svg', 'School Management System — interface preview 2', 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_system` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `slug`, `description`, `is_system`, `created_at`, `updated_at`) VALUES
(1, 'Super Administrator', 'super-admin', 'Full access to every part of the platform.', 1, '2026-12-05 09:46:38', '2026-12-05 09:46:38'),
(2, 'Administrator', 'admin', 'Content, communication and settings access.', 1, '2026-12-05 09:46:39', '2026-12-05 09:46:39'),
(3, 'Editor', 'editor', 'Creates and manages website content.', 1, '2026-12-05 09:46:39', '2026-12-05 09:46:39'),
(4, 'Viewer', 'viewer', 'Read-only access to inquiries and subscribers.', 1, '2026-12-05 09:46:39', '2026-12-05 09:46:39');

-- --------------------------------------------------------

--
-- Table structure for table `role_user`
--

DROP TABLE IF EXISTS `role_user`;
CREATE TABLE IF NOT EXISTS `role_user` (
  `role_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  PRIMARY KEY (`role_id`,`user_id`),
  KEY `role_user_user_id_foreign` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_user`
--

INSERT INTO `role_user` (`role_id`, `user_id`) VALUES
(1, 1),
(2, 1),
(3, 2);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
CREATE TABLE IF NOT EXISTS `services` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bi-code-slash',
  `accent` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'blue',
  `tagline` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `excerpt` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `challenges` json DEFAULT NULL,
  `solutions` json DEFAULT NULL,
  `features` json DEFAULT NULL,
  `technologies` json DEFAULT NULL,
  `faqs` json DEFAULT NULL,
  `hero_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_description` text COLLATE utf8mb4_unicode_ci,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `services_slug_unique` (`slug`),
  KEY `services_is_featured_index` (`is_featured`),
  KEY `services_is_published_index` (`is_published`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `title`, `slug`, `icon`, `accent`, `tagline`, `excerpt`, `description`, `challenges`, `solutions`, `features`, `technologies`, `faqs`, `hero_image`, `meta_title`, `meta_description`, `is_featured`, `is_published`, `sort_order`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Custom Website Development', 'custom-website-development', 'bi-globe2', 'blue', 'Corporate websites engineered for credibility, speed and growth.', 'Fast, accessible and search-ready corporate websites built around your brand, your customers and your conversion goals.', '<p>Your website is often the first real conversation a prospect has with your business. We design and engineer corporate websites that load quickly, communicate clearly and turn interest into qualified inquiries.</p><p>Every build starts with your business objectives, not a template. Our team maps the customer journey, designs a distinctive visual system and develops a maintainable Laravel foundation that your marketing team can confidently operate.</p><h3>What you get</h3><ul><li>A bespoke, mobile-first design system aligned with your brand</li><li>Search-engine-ready architecture with clean URLs and structured data</li><li>An easy content management experience for your team</li><li>Performance budgets, accessibility checks and cross-browser QA</li></ul>', '[\"An outdated website that fails to reflect the quality of the business.\", \"Slow page loads and poor mobile usability that lose prospective clients.\", \"Marketing teams unable to update content without developer support.\", \"Weak technical SEO limiting visibility in competitive markets.\"]', '[\"A conversion-focused information architecture built around buyer intent.\", \"A modern Laravel CMS so your team can publish pages, insights and case studies independently.\", \"Core Web Vitals optimisation: compressed media, lazy loading, caching and lean assets.\", \"Technical SEO foundations including schema markup, sitemaps and canonical management.\"]', '[\"Custom responsive design system\", \"Dynamic page and menu management\", \"Blog and insights module\", \"Contact and inquiry workflow\", \"SEO metadata and schema controls\", \"Analytics-ready event structure\", \"Accessibility and performance audits\", \"Deployment and handover documentation\"]', '[\"Laravel\", \"PHP 8\", \"MySQL\", \"Blade\", \"Bootstrap 5\", \"JavaScript\"]', '[{\"answer\": \"A focused corporate website typically takes 4–8 weeks from discovery to launch. Larger multi-language or multi-brand builds usually take 8–12 weeks.\", \"question\": \"How long does a corporate website take?\"}, {\"answer\": \"Yes. Every build includes an administration panel and a handover session so your team can manage pages, services, projects and posts without writing code.\", \"question\": \"Can we update the website ourselves?\"}, {\"answer\": \"We can deploy to your preferred hosting provider and offer an ongoing maintenance plan covering updates, monitoring and support.\", \"question\": \"Do you provide hosting and maintenance?\"}]', NULL, NULL, NULL, 1, 1, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(2, 'Laravel Web Application Development', 'laravel-web-application-development', 'bi-layers', 'blue', 'Secure, scalable Laravel platforms built for real operational load.', 'We architect and build production-grade Laravel applications with clean domain logic, strong security and room to scale.', '<p>Laravel is our core application framework because it combines developer velocity with the structure required for serious business software. We use it to build portals, marketplaces, internal tools and SaaS products that stay maintainable as requirements evolve.</p><p>Our approach is architecture-first: domain modelling, database design, authorization boundaries and integration contracts are defined before feature work accelerates. The result is software that is easier to test, extend and support.</p><h3>Engineering standards</h3><ul><li>Thin controllers, explicit services and testable domain logic</li><li>Database transactions for multi-step business operations</li><li>Role and permission-based authorization</li><li>Queued jobs for slow or scheduled work</li></ul>', '[\"Business logic spread across controllers and difficult to test.\", \"Legacy applications that cannot support new products or integrations.\", \"Security and authorization gaps in internally built tools.\", \"Performance bottlenecks caused by unindexed queries and N+1 loading.\"]', '[\"A clean Laravel architecture with service classes, form requests and policies.\", \"Query optimisation, indexing and caching strategies backed by profiling.\", \"Automated tests for critical workflows and protected deployment pipelines.\", \"Documented APIs and integration boundaries for future expansion.\"]', '[\"Domain-led database design\", \"Authentication and role-based access\", \"Background job processing\", \"REST API development\", \"Audit trails and activity logging\", \"Automated test coverage for critical paths\", \"Staged deployment workflow\", \"Monitoring and error tracking setup\"]', '[\"Laravel 12\", \"PHP 8.2+\", \"MySQL\", \"Redis\", \"Queue workers\", \"PHPUnit\"]', '[{\"answer\": \"Yes. We begin with a technical audit covering architecture, dependencies, security, test coverage and database health, then agree a prioritised improvement plan.\", \"question\": \"Can you take over an existing Laravel application?\"}, {\"answer\": \"We design for scale where it matters: efficient queries, caching, background processing and a deployment topology that can grow with traffic.\", \"question\": \"Will the application scale?\"}]', NULL, NULL, NULL, 1, 1, 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(3, 'Vue.js Development', 'vuejs-development', 'bi-braces', 'blue', 'Interactive front ends that feel fast, fluid and effortless.', 'Rich, component-driven interfaces powered by Vue.js and a Laravel API — fast to use and maintainable to grow.', '<p>When an application needs a truly interactive interface, we pair a Laravel backend with a Vue.js front end. This gives users instant feedback while keeping business rules securely on the server.</p><p>We build component libraries, reusable state patterns and accessible interaction models so the product feels coherent across every screen and device.</p><h3>Typical engagements</h3><ul><li>Single-page applications and dashboards</li><li>Vue components embedded in existing Blade pages</li><li>Real-time notifications and collaborative interfaces</li><li>Progressive migration of legacy front ends</li></ul>', '[\"Page reloads interrupting complex workflows.\", \"Inconsistent UI patterns across a growing product.\", \"Front-end codebases that are difficult for new developers to join.\", \"Rich interfaces that become slow on lower-end devices.\"]', '[\"A documented component library with consistent design tokens.\", \"API-driven architecture with clear request and error states.\", \"Performance profiling, code splitting and lazy-loaded routes.\", \"Accessibility and keyboard navigation baked into components.\"]', '[\"Reusable Vue component library\", \"State management with Pinia\", \"REST and JSON API integration\", \"Optimistic UI and loading states\", \"Role-aware navigation\", \"Form validation and error handling\", \"Responsive data tables and dashboards\", \"Automated component and end-to-end checks\"]', '[\"Vue.js 3\", \"Pinia\", \"Vite\", \"Axios\", \"Laravel API\", \"Tailwind or Bootstrap\"]', '[{\"answer\": \"Blade is excellent for content-led pages and server-rendered flows. Vue adds value for highly interactive dashboards and single-page experiences. We often combine both.\", \"question\": \"Should we use Vue or Blade?\"}, {\"answer\": \"Yes, including migration planning from Vue 2 to Vue 3 where the long-term benefits justify the investment.\", \"question\": \"Can you work with Vue 2?\"}]', NULL, NULL, NULL, 1, 1, 3, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(4, 'E-commerce Development', 'ecommerce-development', 'bi-bag-check', 'blue', 'Conversion-focused online stores built for scale.', 'Custom e-commerce platforms with secure checkout, inventory control, payment integration and analytics that guide growth.', '<p>We build e-commerce experiences around the realities of running a retail operation: accurate inventory, reliable payments, fast product discovery and a checkout that removes friction.</p><p>Whether you sell a focused catalogue or operate a multi-vendor marketplace, we design the commercial flows first and then engineer a platform that your operations team can run confidently.</p><h3>Commerce capabilities</h3><ul><li>Product catalogue, variants and inventory management</li><li>Cart, checkout and secure payment gateway integration</li><li>Order management, invoices and fulfilment status</li><li>Coupons, promotions and customer accounts</li></ul>', '[\"High cart abandonment caused by a complicated checkout.\", \"Manual stock updates leading to overselling and lost trust.\", \"Disconnected payments, invoicing and fulfilment processes.\", \"Product catalogues that are difficult to search and filter.\"]', '[\"A streamlined checkout with guest purchase and address management.\", \"Real-time inventory controls and low-stock alerts.\", \"Integrated payment, invoice and order lifecycle handling.\", \"Faceted search, category merchandising and performance optimisation.\"]', '[\"Product and variant management\", \"Advanced search and filters\", \"Wishlist and customer accounts\", \"Secure checkout and payments\", \"Order tracking and history\", \"Coupons and promotional pricing\", \"Reviews and ratings\", \"Sales and inventory reporting\"]', '[\"Laravel\", \"MySQL\", \"Vue.js\", \"Stripe\", \"PayPal\", \"Redis\"]', '[{\"answer\": \"We integrate Stripe, PayPal and regionally relevant gateways. The gateway is selected based on your target markets and settlement requirements.\", \"question\": \"Which payment gateways do you integrate?\"}, {\"answer\": \"Yes. We plan the migration of products, customers, orders and URLs carefully to protect search visibility and operational continuity.\", \"question\": \"Can you migrate our existing store?\"}]', NULL, NULL, NULL, 1, 1, 4, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(5, 'Mobile Application Development', 'mobile-application-development', 'bi-phone', 'blue', 'Mobile products that keep your business in your customers’ hands.', 'Cross-platform mobile applications connected securely to your Laravel backend, built for real-world reliability.', '<p>We design and build cross-platform mobile applications that extend your digital product beyond the browser. Our mobile work is grounded in the same engineering discipline as our web platforms: secure APIs, offline-aware behaviour and thoughtful interaction design.</p><p>From customer-facing commerce apps to internal field tools, we focus on the jobs users need to complete quickly and reliably on a small screen.</p><h3>Mobile services</h3><ul><li>Product strategy and feature scoping</li><li>Cross-platform application development</li><li>API design and authentication</li><li>Store submission and release management</li></ul>', '[\"Mobile interfaces that simply shrink a desktop layout.\", \"Unstable network conditions causing data loss.\", \"Insecure token handling and API exposure.\", \"Slow release cycles and difficult store submissions.\"]', '[\"Mobile-first interaction design with clear thumb-friendly flows.\", \"Offline caching and resilient synchronisation patterns.\", \"Secure authentication, token rotation and server-side validation.\", \"Structured release pipelines with beta channels and monitoring.\"]', '[\"Cross-platform codebase\", \"Push notifications\", \"Secure authentication and biometrics\", \"Offline data handling\", \"Camera and document upload\", \"Payment integration\", \"Analytics and crash reporting\", \"Store release preparation\"]', '[\"Flutter\", \"Dart\", \"Laravel API\", \"Firebase\", \"MySQL\"]', '[{\"answer\": \"We deliver Android and iOS applications from a shared cross-platform codebase, with platform-specific refinements where needed.\", \"question\": \"Which platforms do you support?\"}, {\"answer\": \"Yes. We prepare store listings, privacy declarations, screenshots and the submission process on your behalf.\", \"question\": \"Do you handle app store submission?\"}]', NULL, NULL, NULL, 0, 1, 5, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(6, 'CRM Development', 'crm-development', 'bi-people', 'blue', 'A customer view your sales team will actually use.', 'Custom CRM systems that unify leads, pipelines, communication and reporting around the way your team sells.', '<p>Off-the-shelf CRMs force your team to adapt to someone else’s process. We build CRM platforms around your actual sales motion — from lead capture and qualification to proposals, follow-ups and handover.</p><p>The result is a single source of truth for customer relationships, with automation that removes repetitive admin and reporting that gives leadership real visibility.</p><h3>Core CRM modules</h3><ul><li>Contacts, companies and lead capture</li><li>Visual sales pipelines and deal stages</li><li>Activity timelines, tasks and reminders</li><li>Quotations, reporting and role-based access</li></ul>', '[\"Leads scattered across inboxes, spreadsheets and messaging apps.\", \"No reliable visibility into pipeline value and conversion.\", \"Sales follow-ups missed because reminders are manual.\", \"Reporting that takes hours to assemble every month.\"]', '[\"Centralised lead and customer records with duplicate detection.\", \"Drag-and-drop pipelines with stage-based automation.\", \"Activity logging, task assignment and follow-up reminders.\", \"Real-time dashboards for pipeline, conversion and revenue.\"]', '[\"Contact and company management\", \"Lead capture from web forms\", \"Visual sales pipeline\", \"Activity and communication timeline\", \"Task and follow-up reminders\", \"Quotation and proposal builder\", \"Role-based permissions\", \"Segmentation and reporting\"]', '[\"Laravel\", \"MySQL\", \"Vue.js\", \"Chart.js\", \"Email API\"]', '[{\"answer\": \"Yes. We integrate transactional email, IMAP mailboxes, SMS and VoIP providers so communication is captured in the customer timeline.\", \"question\": \"Can the CRM integrate with our email and phone systems?\"}, {\"answer\": \"We provide structured CSV import, field mapping and deduplication as part of the implementation.\", \"question\": \"Can we import our existing data?\"}]', NULL, NULL, NULL, 1, 1, 6, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(7, 'ERP Development', 'erp-development', 'bi-diagram-3', 'blue', 'One operational system, end to end.', 'Integrated ERP platforms connecting finance, inventory, procurement, sales and reporting across your organisation.', '<p>Growing businesses often accumulate disconnected tools: accounting software here, inventory spreadsheets there, approvals over email. Our ERP solutions connect those operations into a coherent system with shared data and clear accountability.</p><p>We implement incrementally. High-value modules go live first, users are trained properly, and additional departments are added without destabilising day-to-day operations.</p><h3>ERP modules</h3><ul><li>Finance, invoicing and expense control</li><li>Inventory, warehouses and procurement</li><li>Sales orders, suppliers and customers</li><li>Approvals, audit trails and management reporting</li></ul>', '[\"Departments maintaining conflicting versions of the truth.\", \"Manual reconciliation between sales, stock and accounts.\", \"Approval bottlenecks that slow procurement and delivery.\", \"Limited visibility for management across business units.\"]', '[\"A shared data model with defined ownership and validation.\", \"Automated workflows for approvals, stock movements and invoicing.\", \"Role-based dashboards for operations and leadership.\", \"Phased rollout with data migration and staff training.\"]', '[\"Finance and accounting workflows\", \"Inventory and multi-warehouse support\", \"Procurement and supplier management\", \"Sales order lifecycle\", \"Approval workflows\", \"Audit trails\", \"Executive dashboards\", \"API integrations with existing tools\"]', '[\"Laravel\", \"MySQL\", \"Vue.js\", \"Redis\", \"REST APIs\"]', '[{\"answer\": \"A focused first module can go live in 8–12 weeks. Full multi-department rollouts are phased over several months to reduce operational risk.\", \"question\": \"How long does an ERP implementation take?\"}, {\"answer\": \"Yes, through documented APIs or structured exports, with reconciliation controls agreed during discovery.\", \"question\": \"Can it integrate with our accountant’s software?\"}]', NULL, NULL, NULL, 0, 1, 7, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(8, 'POS Software Development', 'pos-software-development', 'bi-cart-check', 'blue', 'Point of sale that keeps pace with your counter.', 'Reliable point-of-sale software with inventory, billing, returns and real-time sales visibility across outlets.', '<p>Retail software has to work at the speed of the queue. We build POS systems that keep checkout fast, stock accurate and owners informed — even when the internet drops.</p><p>Our platforms support single-store retailers and multi-outlet operations, with clear controls for cashiers, supervisors and management.</p><h3>POS essentials</h3><ul><li>Fast barcode and touch-based checkout</li><li>Returns, exchanges and discounts</li><li>Stock synchronisation across outlets</li><li>Shift, cash-drawer and sales reporting</li></ul>', '[\"Slow checkout experiences during peak hours.\", \"Stock discrepancies between the shop floor and system.\", \"No visibility into sales across multiple outlets.\", \"Cash and shift reconciliation handled manually.\"]', '[\"Keyboard- and barcode-first checkout flows.\", \"Real-time stock movement with outlet-level controls.\", \"Central dashboards with daily sales and stock alerts.\", \"Shift, drawer and user-level audit reporting.\"]', '[\"Barcode and quick-key checkout\", \"Multiple payment methods\", \"Returns and exchanges\", \"Inventory and purchase entries\", \"Multi-outlet support\", \"Shift and cash-drawer control\", \"Receipt printing\", \"Sales and stock reports\"]', '[\"Laravel\", \"MySQL\", \"JavaScript\", \"Thermal printer SDK\"]', '[{\"answer\": \"We implement offline-tolerant checkout with local caching and synchronisation so trading continues during connectivity interruptions.\", \"question\": \"Does the POS work offline?\"}, {\"answer\": \"Yes. We test your hardware during implementation and support standard USB and network peripherals.\", \"question\": \"Can we use existing barcode scanners and printers?\"}]', NULL, NULL, NULL, 0, 1, 8, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(9, 'HRM Software Development', 'hrm-software-development', 'bi-person-badge', 'blue', 'People operations without the paperwork.', 'Human resource platforms covering attendance, leave, payroll inputs and performance in one secure system.', '<p>HR teams spend too much time reconciling attendance sheets, leave emails and payroll spreadsheets. Our HRM systems replace that manual work with structured workflows and a dependable employee record.</p><p>We tailor modules to your policies, whether you operate a single office or multiple branches with shift-based teams.</p><h3>HRM modules</h3><ul><li>Employee directory and document management</li><li>Attendance, shifts and leave workflows</li><li>Payroll inputs, deductions and payslips</li><li>Recruitment, onboarding and performance</li></ul>', '[\"Attendance and leave data spread across manual registers.\", \"Payroll preparation requiring repeated spreadsheet work.\", \"New joiners lacking a consistent onboarding process.\", \"Employee documents difficult to find and audit.\"]', '[\"Centralised employee records with document expiry reminders.\", \"Configurable attendance, shift and leave policies.\", \"Payroll-ready reporting with allowances and deductions.\", \"Structured onboarding checklists and approval chains.\"]', '[\"Employee profiles and directory\", \"Attendance and shift tracking\", \"Leave requests and approvals\", \"Payroll inputs and payslips\", \"Recruitment and onboarding\", \"Performance reviews\", \"Employee self-service portal\", \"HR reporting and exports\"]', '[\"Laravel\", \"MySQL\", \"Vue.js\", \"PDF generation\", \"Email/SMS\"]', '[{\"answer\": \"Yes. We integrate supported biometric and access-control devices through their export or API interfaces.\", \"question\": \"Can attendance integrate with biometric devices?\"}, {\"answer\": \"We implement payroll inputs, rules and payslip generation. Statutory tax handling is scoped with your local requirements.\", \"question\": \"Is payroll calculation included?\"}]', NULL, NULL, NULL, 1, 1, 9, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(10, 'Invoice Management Systems', 'invoice-management-systems', 'bi-receipt', 'blue', 'Billing that is accurate, automated and auditable.', 'Automated invoicing, payment tracking and financial reporting that remove friction from your billing cycle.', '<p>Manual invoicing is a quiet drain on every service business: missed follow-ups, inconsistent tax handling and slow month-end reporting. We build invoice management systems that make billing repeatable and transparent.</p><p>Your team can generate invoices from templates, schedule recurring billing, track partial payments and give clients a clear view of what is outstanding.</p><h3>Billing capabilities</h3><ul><li>Invoices, quotations and credit notes</li><li>Recurring billing and payment reminders</li><li>Tax, discount and multi-currency handling</li><li>Client portal and financial reporting</li></ul>', '[\"Invoices created manually with inconsistent numbering and tax.\", \"Late payments with no structured reminder process.\", \"Client queries requiring repeated back-and-forth.\", \"Month-end reporting requiring manual reconciliation.\"]', '[\"Template-driven invoice generation with sequential numbering.\", \"Automated due-date reminders and recurring billing schedules.\", \"A client portal for invoice history, downloads and payment status.\", \"Revenue, ageing and tax reports generated from one source.\"]', '[\"Quotations and invoices\", \"Recurring billing\", \"Partial payments and credit notes\", \"Tax and multi-currency support\", \"PDF templates and branding\", \"Payment gateway links\", \"Client portal\", \"Accounts receivable ageing\"]', '[\"Laravel\", \"MySQL\", \"Vue.js\", \"Stripe\", \"PDF engine\"]', '[{\"answer\": \"Yes. Invoices, receipts and reminders can be scheduled and delivered by email, with delivery status recorded in the system.\", \"question\": \"Can invoices be sent automatically?\"}, {\"answer\": \"Yes. Currency and exchange-rate handling can be enabled for international clients.\", \"question\": \"Does it support multiple currencies?\"}]', NULL, NULL, NULL, 0, 1, 10, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(11, 'UI/UX Design', 'ui-ux-design', 'bi-palette', 'blue', 'Interfaces that earn trust and reduce effort.', 'Research-led product design, design systems and prototypes that make complex software feel simple.', '<p>Good interface design is a commercial advantage. It reduces support load, shortens onboarding and makes customers more willing to trust your product with important tasks.</p><p>We combine product thinking with visual craft: mapping user journeys, removing unnecessary steps and building a design system that stays coherent as the product grows.</p><h3>Design services</h3><ul><li>UX research and journey mapping</li><li>Wireframes and interactive prototypes</li><li>Visual design and design systems</li><li>Usability testing and design QA</li></ul>', '[\"Users abandoning complex forms and workflows.\", \"Inconsistent screens that erode trust in the product.\", \"Design decisions made without user evidence.\", \"Developers misinterpreting designs during implementation.\"]', '[\"Research-informed flows tested with realistic tasks.\", \"A component-based design system with documented states.\", \"Accessible colour, typography and interaction standards.\", \"Design QA alongside engineering to protect quality.\"]', '[\"User research and personas\", \"Information architecture\", \"Wireframes and prototypes\", \"Responsive visual design\", \"Design system and tokens\", \"Accessibility review\", \"Developer handoff documentation\", \"Usability testing\"]', '[\"Figma\", \"Design tokens\", \"Prototyping\", \"Accessibility guidelines\"]', '[{\"answer\": \"Yes. We often start with a design system and improve the highest-impact flows incrementally, reducing disruption and development cost.\", \"question\": \"Can you redesign an existing product without rebuilding everything?\"}, {\"answer\": \"Yes. Handoff includes component specifications, responsive behaviour, interaction states and accessibility notes.\", \"question\": \"Do you provide developer-ready files?\"}]', NULL, NULL, NULL, 1, 1, 11, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(12, 'SEO Services', 'seo-services', 'bi-graph-up-arrow', 'blue', 'Sustainable visibility built on technical excellence.', 'Technical SEO, content strategy and authority building that compound into durable organic growth.', '<p>Search visibility is not a one-time task. It is the result of a technically sound website, content that answers real questions and an authority profile that search engines can trust.</p><p>We begin with a candid audit, prioritise the work by commercial impact and report on outcomes that matter: qualified traffic, rankings and inquiries.</p><h3>SEO programme</h3><ul><li>Technical SEO and Core Web Vitals</li><li>Keyword research and content architecture</li><li>On-page optimisation and internal linking</li><li>Authority building and performance reporting</li></ul>', '[\"Indexation issues hiding valuable pages from search.\", \"Content that targets keywords without answering intent.\", \"Slow pages and poor mobile experience suppressing rankings.\", \"No clear reporting on organic contribution to revenue.\"]', '[\"A technical audit covering crawling, indexing, schema and speed.\", \"A prioritised content plan mapped to search intent and funnel stage.\", \"On-page and internal linking improvements executed systematically.\", \"Transparent monthly reporting tied to business outcomes.\"]', '[\"Technical SEO audit\", \"Keyword and competitor research\", \"Content strategy and briefs\", \"On-page optimisation\", \"Schema and structured data\", \"Core Web Vitals improvements\", \"Backlink and authority strategy\", \"Monthly performance reporting\"]', '[\"Google Search Console\", \"GA4\", \"Ahrefs/Semrush\", \"Schema.org\", \"Lighthouse\"]', '[{\"answer\": \"Technical improvements can show quickly, while content and authority work typically compounds over three to six months. We set realistic milestones during onboarding.\", \"question\": \"How long before SEO shows results?\"}, {\"answer\": \"No credible agency can guarantee rankings. We commit to a transparent programme, measurable improvements and honest reporting.\", \"question\": \"Do you guarantee first-page rankings?\"}]', NULL, NULL, NULL, 0, 1, 12, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(13, 'Digital Marketing', 'digital-marketing', 'bi-megaphone', 'blue', 'Demand generation that respects your budget.', 'Paid media, content and lifecycle marketing aligned to a clear funnel and measured against real business outcomes.', '<p>Marketing works when strategy, creative and measurement are connected. We build focused campaigns that reach the right audience, communicate a clear proposition and convert interest into pipeline.</p><p>Our team manages paid search, social campaigns, email lifecycle and landing page optimisation as one system rather than disconnected tactics.</p><h3>Marketing services</h3><ul><li>Campaign strategy and audience planning</li><li>Landing pages and conversion optimisation</li><li>Paid search and social management</li><li>Email lifecycle and reporting</li></ul>', '[\"Spend spread across channels without clear attribution.\", \"Landing pages that do not match the promise of the ad.\", \"Weak follow-up turning expensive leads cold.\", \"Reporting focused on vanity metrics instead of pipeline.\"]', '[\"A measurement plan with clear conversion events and attribution.\", \"Message-matched landing pages designed for conversion.\", \"Automated email nurture sequences for new inquiries.\", \"Dashboards reporting cost per qualified lead and pipeline impact.\"]', '[\"Campaign strategy\", \"Audience and keyword planning\", \"Landing page design\", \"Paid search management\", \"Paid social campaigns\", \"Email automation\", \"Conversion tracking\", \"Monthly performance reviews\"]', '[\"Google Ads\", \"Meta Ads\", \"GA4\", \"Email automation\", \"Tag Manager\"]', '[{\"answer\": \"We recommend a media budget that allows meaningful testing and a realistic conversion volume. The exact figure depends on your market and offer.\", \"question\": \"What budget do we need to start?\"}, {\"answer\": \"Yes. Campaign concepts, ad creative, landing pages and email templates can be produced by our design team.\", \"question\": \"Do you produce creative assets?\"}]', NULL, NULL, NULL, 0, 1, 13, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(14, 'Software Quality Assurance', 'software-quality-assurance', 'bi-shield-check', 'blue', 'Confidence before every release.', 'Structured manual and automated testing that protects critical workflows and reduces costly production defects.', '<p>Quality is not a final gate before launch. It is a discipline that runs through requirements, design, development and deployment. We provide independent QA that gives teams confidence to release frequently.</p><p>Our approach combines risk-based test planning, automated regression coverage and clear reporting on release readiness.</p><h3>QA services</h3><ul><li>Test strategy and risk assessment</li><li>Functional and regression testing</li><li>API and integration testing</li><li>Performance, security and accessibility checks</li></ul>', '[\"Critical defects discovered after release.\", \"Regression testing performed manually on every change.\", \"Unclear release readiness and last-minute pressure.\", \"Inconsistent quality across web and mobile platforms.\"]', '[\"Risk-based test plans focused on revenue-critical flows.\", \"Automated regression suites integrated into delivery.\", \"Clear release reports with severity and acceptance status.\", \"Cross-browser, responsive and accessibility test coverage.\"]', '[\"Test strategy and planning\", \"Functional and regression testing\", \"API testing\", \"Cross-browser checks\", \"Performance testing\", \"Accessibility review\", \"Release readiness reporting\", \"Defect tracking and triage\"]', '[\"PHPUnit\", \"Pest\", \"Cypress\", \"Postman\", \"Lighthouse\"]', '[{\"answer\": \"Yes. Independent QA is often most valuable when the delivery team benefits from an outside perspective on risk and quality.\", \"question\": \"Can you test an application built by another team?\"}, {\"answer\": \"Yes. Where automation is appropriate, we deliver maintainable test suites with documentation and CI integration.\", \"question\": \"Do you provide automated test code?\"}]', NULL, NULL, NULL, 0, 1, 14, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(15, 'API Development and Integration', 'api-development-and-integration', 'bi-plug', 'blue', 'Make your systems work as one.', 'Well-designed APIs and reliable integrations connecting your platforms, partners and payment providers.', '<p>Most digital products are ecosystems, not islands. We design APIs that are secure, documented and predictable, and we integrate third-party services without creating fragile dependencies.</p><p>Whether you need a public API for partners, an internal service layer or a connection to a payment, CRM or logistics provider, we build for clarity and resilience.</p><h3>Integration capabilities</h3><ul><li>REST API design and documentation</li><li>Authentication, rate limiting and versioning</li><li>Payment, CRM, ERP and messaging integrations</li><li>Webhook processing and retry handling</li></ul>', '[\"Systems duplicating data because they cannot communicate.\", \"Fragile integrations that fail silently.\", \"Inconsistent API contracts breaking downstream clients.\", \"Security gaps in public-facing endpoints.\"]', '[\"Contract-first API design with versioning and documentation.\", \"Token and key management with rate limiting and scopes.\", \"Idempotent webhook handling, retries and dead-letter monitoring.\", \"Integration tests that verify real payload behaviour.\"]', '[\"REST API design\", \"OpenAPI documentation\", \"Token authentication\", \"Rate limiting and throttling\", \"Webhook processing\", \"Third-party integrations\", \"Retry and failure monitoring\", \"Integration test coverage\"]', '[\"Laravel Sanctum\", \"REST\", \"OpenAPI\", \"Webhooks\", \"Queues\"]', '[{\"answer\": \"Yes, provided the vendor exposes an API, database access or a supported import format. We assess the integration options during discovery.\", \"question\": \"Can you integrate with our existing ERP?\"}, {\"answer\": \"Yes. Every integration includes endpoint documentation, authentication guidance and example requests.\", \"question\": \"Do you document the API?\"}]', NULL, NULL, NULL, 0, 1, 15, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(16, 'Custom Business Automation', 'custom-business-automation', 'bi-gear-wide-connected', 'blue', 'Remove the repetitive work holding your team back.', 'Tailored workflow automation that connects your tools, eliminates manual handoffs and keeps work moving.', '<p>Every growing business has processes held together by copy-paste, email forwards and reminders. Automation turns those fragile routines into dependable workflows with visibility and accountability.</p><p>We map the process, identify the highest-value bottlenecks and build automation that fits your existing systems rather than forcing a wholesale replacement.</p><h3>What we automate</h3><ul><li>Lead routing and follow-up sequences</li><li>Document generation and approvals</li><li>Data synchronisation between platforms</li><li>Scheduled reporting and operational alerts</li></ul>', '[\"Staff spending hours on repetitive data entry.\", \"Handoffs lost between departments or tools.\", \"Approvals delayed by email threads.\", \"Reporting that is stale by the time it is produced.\"]', '[\"Process mapping to expose bottlenecks and rework.\", \"Workflow automation with clear ownership and escalation.\", \"API-based synchronisation between existing systems.\", \"Scheduled reports and proactive operational alerts.\"]', '[\"Workflow mapping\", \"Approval chains\", \"Automated notifications\", \"Document generation\", \"Data synchronisation\", \"Scheduled reports\", \"Exception handling\", \"Audit history\"]', '[\"Laravel\", \"Queues\", \"Webhooks\", \"REST APIs\", \"MySQL\"]', '[{\"answer\": \"No. We prefer to automate around the systems you already rely on, replacing only what is genuinely holding the business back.\", \"question\": \"Do we need to replace our current software?\"}, {\"answer\": \"We agree baseline metrics before implementation — such as processing time, error rate or manual hours — and report on them after launch.\", \"question\": \"How do you measure success?\"}]', NULL, NULL, NULL, 0, 1, 16, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('02cdMXTvuijDQomvBiOLOstPswsXVpd6ORrCRCRA', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkljN2lITTRiZm9oYVJGT1pXbjljUHpiQXd3aWo1TmxDVlAzd01aUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516741),
('099C4G3in1w9lM8DsNumDCNkt0vxO4BCkDBHnnOl', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGIxRk9BUEFiVUhpNnZBM0l5ZDAzUnY3MGNLT1JyZ2N3eXQ4YmpNVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514917),
('0a0uJGnZmKDQWFBQ8ukpZS7TubBNpzCJBwf3gdkF', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFhOa1dtb3E4TmpTWVNlMGQ4T0pVWjIyQ2M1cGVoRUp2UU03dUdPUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519594),
('0cbuXjXucZfdl20DpSLPo7VG5Uo9D7QY72i0kA5J', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMlBwemlXbXE5VzIxTWFLVmlwWVFtTTh5ck5ZS3BwbmpQa3p4ekFNVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514486),
('0YUJeowotjvITi9MVx3QYTWJ3hlq6jJW8tM4pxCK', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0t5QXhmbmNVZ3g2QnJOb0ZFeXZVbDlrZHA2aVE1ZU9rYW5yVTRxQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523444),
('0ZfO9O4hTI4QZfQK36ChxayHfrhq68Gl6Bx0V0WD', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSEpZVDc3R0loNmRjdFVSRjVjcmdaSlhOQTlZVEtNNTlndWZlNGJrcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520263),
('1cXxComEEfzJ00WQEthICYyPynDiDVOfsrTzn45U', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidnBuTUhnQXA5VWZ6Z3dTWU1meHZGM1FoVHFKQjNybmg0Y3lSaUd5VCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518556),
('1GWNiaMfYKIt9oXXXwtzXZZjfWiYZGUnRaXLukVI', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzNxZ3B3NlhrWUV2Z21rNWVPWXU2SVBZZ0hrN1MyVFZWVHkzOU43bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520959),
('1HJhdqzNwNg4nB0YXvCJbjAH2b0N5v5bDigArbPj', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidTVVTWpJWDZ5QjFCak4zMlRSMHRwc1p6ZU40NEtZZ0g3bFZVMzFKUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521990),
('1iqpKgOwWTNwQNQ1lfhMQYph9np62I3z9XsmWeCH', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiajgxUmhKWVVPVDhvNXBmV3NHR1pJWFdQSXVPbXVINzB6Uk80ZUx0USI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514547),
('1JiXXBGcEiEX5zOd6QQTwx7DeVZwlnKKAnrzc5Mf', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXdIblFienI0U2pjUlFWRHAyOXVueDdWVlo5bmJuQ3BTZ0ZpdTM5aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518258),
('1LjAEbKHwSwjIiTxt0qSDtFhLg88v6KbSsr2QFrF', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmpDTjkySlhFUUVncTdSdXRFMjhxTUV4d1EwMmQweGdKSTdpMlRNbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521354),
('1lqjZ9u67Rqi0RLsqTa0C8znkCmJ1guBWw6XojQg', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZm5xYnBkS2tKcllaQUw2VVNjWE54bXk0eFhJb0M4UDJ2ZnoyM29mdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519139),
('1s4j5neIKizuAhRRxbGpZoQz2T9FGQxGETjk0H50', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXVzejBQNVVEM21KZVY2dHJZbHZpRGdCNEJXbVdJMFNLVmlPWUN5MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516527),
('1TWBLNMcHwQIP4WEMvj0GkCfSNT7gladDZc1Wu84', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicmhGd2tLMTlyUnVhY1pyeWE4T3QxWDNVdFFITWlSWGptOHVMSUxLeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519321),
('1Zu3EzvuTt6VA6nZH8lAWJ4eH0Ryw5tdNWa1XdYg', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUlpmMktUZGxneFJtSVV6ejNGclVvdnp1RVpLNlZuQVlOT1pKUlZYWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520929),
('24hfXtTGw8p0cKfZhoTwoi2dnnXqMCIMa3OvFAL7', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVhGc2FpbmtzTzg3ZmcyMkFEVDBjSm1PakhkMmNoRHV6eDNHbmR2bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515135),
('27qV1EUtD98M4xReWKs7rt5FO0AHLkApKGKpSh9N', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWWRnWmd0VUZnNkR5THNBM01taE5vUkhlSTFRalZqWjFXWEwzaE5NaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516861),
('2iymcrL1pHUdFlZFzCM5C6zdMzVY4TeUEdyGziR5', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnBUWld0ekJtTjVsZTV6N0dSOGo2YmN2bkpncFp5dnVVUlZrZVNwMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514093),
('2lsIc7GmyxhhjeRJnOtcyEeGkPA8jSzzScNnY7EP', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiQjdrT2dsR3Q4Q0VhUG0zbXBOdVFYMkZKUWhOWDQ1bzJmNjBsWVpXcCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518535),
('2mDL5pJA4kKuD2UnCjCuNtEX7Z2euQDIE0n82eDW', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOWVnMnNxajFYREJuazZYaFF2NmNwZXlWM1RvSHJJUjRQQ2NoV3hyaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517648),
('2PLnr9GGcpZiJ7V4nm5tXjtCt2O9GmIbsCY7Ii3F', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2ZQQUNEVFh5bG1lQTZOOTVqN1cyN0p5OUdYcTV6a2x4OHVBUnZ2cSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516135),
('2q4DLF5J4EE72ozgfklnjKtwvb1al9ZVjT8IYbkg', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnRCdHlOWHpZN2NCU2N3UWRrNXVpVmpqTUN6OEo2R0ZTdW1iMzNNQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514062),
('2tgc8YFvcd5IlAo3yiENB5gP8hXBbz6i8QwUF4Vp', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWhYVkViclEwYmFtdDNqd1cxSTZDSGRnY244dWwwNXVMc0c3eFV6diI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518746),
('2U2fbH7o319Jho8i593lQjUIkSbbcMJYWsp3VWOw', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNG1XZVBRREo2cDk1cEtlakpVUEJHY2FkbWFOWFhORVNPVGdjY1lrSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523553),
('2ybcJEOO5l7eYUvMCNzGpyhfOnGUl5h3p7dZBAes', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXZLNzZ5MGZhSGVsclhnb0U3STR3dGNTclpnNTUzU2o1cUV0YkZ1ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518442),
('3ErSEXo4QEaFfmkFnG9mTCV6RKqs4rYC6xa1KTJB', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUVacG1TS3QyQ1llak1odFNFQzRQbU1zYUNhUlk4bW1LWXZGVVZaViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517680),
('3JTi5w10HqVOkTQ8vemDhH23AwXfSvsKHcqaOcde', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOXA4aXJIbHhvZ1g3bzdWSDA5czZOTTNUS0hFNktVWFptcWpXa0dqWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521748),
('3K0CM6WXvhjC3gmAJZBGKnkvRowCn9KwswqKrGQL', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOFJJaW5vUFBrNHNBcDV5VGJJUG4xWWVEdEFuVkk5WWF6SHlkaWlzYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516588),
('3kDMtOonvPzAhC0wAkw7SM9PMch3MHTBNKvV2taa', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTGs1OUI1ZmVIMGNOektVdml1VEJsY0QyT2VBdVQ4QmhRYXN0RGl5RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515833),
('3Pinpg7MQjCtUlDTziionnzJZ5OLzVmrEEwshhnB', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDUxVEIyUzFSbldscjBvWUptWjB6TmZvOGM0UUV1SEN5UHBYWnRxSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520566),
('3tmSuQauUq4oB54sM7sM1EtkyhoNfHHVmqKhtymz', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHduYXl5UmpUTUw5THd6aUhUV0pPUnpHOFBjVHFqWEp0bzN0RUJRRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517526),
('4HXr55yyzBvljZMMpabtlmuuSy1IfHOzIcZ8UU6r', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQVpUeExHWExLOVgyeGxWMFJMd29qeDJEY0VYbG5XNEJNWE10R3FMTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517436),
('4nuzVvts6umQ7mfRbMOowWGyViO7EOwDLhgIdlpB', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiSHRjbE1TWU1DamM2T0pZdTRSMFdaaXJuU2ZuQzNjTldjTHExaEp6dyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518546),
('4viXfQDIsQyvHiia9KEnRBVw3MNnr1j4xyn12ClL', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFB3TzVrV0ZrY0pQbUp6Vm9xQjZId0FQS3duaWNWbnJONmhyVGVwSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516831),
('4VzReAqY7pXaWxAJ8CdZyG0J4kNrluOWLz8pnjsq', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkZJblk2S0w4ZUMwQWZSUzI2R1BwUnY5MjlCYWtoSFY4MFVZWEFpMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520051),
('58BJC7P6rg2wf9Sdwd2VJtz9oaaIGK8qDsGok5j5', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXpHTm9EcGZQeXVBTVozamNlelJYSmFwU2VWdHdpclZ2VDFRUEp5VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516982),
('5eds5FwtTosDJRKDrb6FvQQuFqhkDmIqkkm0XuaZ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGhycGg2T2hPa1ZLRHd5eW1rNWdqc0NEdmNTYlJmeEFzVkVqMEdiRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522293),
('5fPrfykjBrO4xc76x7tH7DCJQI9Ayws8U3RlJfwa', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZkJCcjdtV1dsQ2dFeXhOTHNjakpncTRJWWc0VjNoNVo2NmZieUxwbyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521779),
('5NtYWgYXFUK6biNXv1lvJ2kTu4vMEE1XGrlfMWEA', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYjVvSmZSVDVLWlh3MXVVbWQ5NUtzYmtyZGRlTVlOZ2ZzNUhFTkZoeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518349),
('5QSFZzZeZfuxqWOAzIMlsqLmRKnosAwqwZQ21Q66', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieU04NnNMVFZ0V1ZmeWhabUJESG9BbTY4c1c2YXZySDJ4VkUzb1dNeCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514244),
('5sN3OOVUxSS9iLtI3tRNMgQPVkvvu5k9J7zsIM9k', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieG5RQVNzRG5hRTB6dm5ieDZUN0kyRHh0VFQ2eUlWVmZqTjhTVEd4ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517405),
('6G9ZBo9IBdTov0X029ZuvbCQCPMXWkuxymlDhmd3', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUN2VzcxeVA4M1V2R1p2dnkwUTVmYlVEaGgzSGVVMUxrbndzdk5BViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522716),
('6GndXdjJtvZkVfpNHC25Xe3FmJ6Cxv0hIJck286S', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnJ2cHY3alZFaEY1MHgzM2kyeG5zZXM3N0lnbFpteWh3aUozaFVOWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517557),
('7cuY1vZyY5NHXgA8ZsJBTgPFH6ljcO85WS7jQKJL', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0lhR2E2Y1pDTUN3QjZFZVRYa0xMT3dyWHFtU0JQNTFSVzdKQTVNZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523291),
('7iRmZCu7kepzUAPTnKuHI8nPSCCWKnglCv6HMigN', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWtna3ZKRmpXOW1vUnRvT0Nta21NYk1rOEx2YjhPT1QyeG52aDZ3UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514516),
('7TaHpELyD89zUvFwHzTQGvxOAxBeEuAp8xxmIL0g', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZVJ4dEo1bFF3NUk3V0JpV1lHSUhiSDJwdU9zNEtFNUkyQkFzS2ZvVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520142),
('7yMaANq0EDxE588c2p5lZmPtlRGZuRwhEiB4L0yK', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSElJalg1djBDWG5QVmR4ZzgwWDBJbHdDSG9JdFNtaEttcGZpTk56SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523735),
('8D0IIqUkfie5L3g2lNwiYBGcASTD6XW14SBzj8eO', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiODZJNkNaZ2V3UzIzbmR1OTdqVWhuMVhVZFJDeEtrSTRVZjUxSEYyNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519382),
('8s9TlrV6t3JfDo6f6BxsmyjhhLfl48ujeIvrnZXa', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmZ5OWdBMFZyd1JwN3YzcDVLVmR0dXZ5Z0x3QWZnMkpFRGFUQ0pvbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514032),
('8T4L2MPQpHOHQHD03daqzWAhCtLxK8ylCZgghyem', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTViQzdFUVFlSWg3OTRtd0RkdDFkQm1YZ2ZCUmlmeGY1b1lzeVRDNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517375),
('8ZiYfB7WKAO7R8oC7pe1WQ3vd985Pp0yHujaCF8g', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSFZXeXpVS1d1UHQ1cTJHNHV0R0JpTjhUMEVVNDNEZmdmdlZHSHJTWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519018),
('98fqDASfJew2v62MZP0XRfjXJ5TE5l7Dow2hbpzP', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmptQlBPRWRyS2JzRUo5WG1sR1ZvUGo3cW1vWldDSjBrdldRa0lxNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514947),
('9Bq5Q7MZppejawVyTXKQx70WGf9CJJ48nVrYUW4J', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVnBSNWtyeGVvZEdPR2VIWHdnR2hZVU15VFJXZG9kTnJWbDJ1SzJ0dCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521870),
('9BUsEjZrON1TUspBukHwtjmVFc6wexVJ0HtCkaId', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOVRQQTZoOXhlTHpVbk9BUURZM2w5emlUa0RDNk9YcXd4UHF4azl0OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519351),
('9CySyF57lzYoqYrQwr3uiHth6eaw6xYljB66ujAn', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDRMUG54alZxcnJOcWpSdnBnVkt1NUltV01TZDlHTkNIMERadmJ6VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515043),
('9fkVolk2vFxvh3frXAEENFDqVTTEiMU73Pgt8Yyv', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQkQ5WXRNb29UbEJ0clRmbk1FVHpuZWNFYllPaW9VMHF5VmVySFp3NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796513850),
('9J2SE5RTfuF480Y4Km3mlvK0bNTvFaexulNaOEhi', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTEdUTzdoZjVobGdOMWZyQjhmUUxHN1RPVG9XbEVWMXdiNW1vWnAxRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522081),
('9QeNeCXMVPkEnY0CuabH8d5OL8UV6KuriudDbh7V', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHVuZ1RFM1JKWnZEbkdMaHN4TExmQnVEZHVkRXZOR1RDeWkzTHQzVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517315),
('a53alcYWnxlQ0GnYSO5h3tmkvNX0nRM51fRemRgL', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWlo5R2ZWbHRMaWgwbjRkUGtzWENxTW1oU0JBeWJ0OFVSVFZvQWxUTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523614),
('ae8T6475iZlvhlEJfeOjnB8gj0pzRy6fLKz016MY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidFJxZ1NOMlIwemlPVjR2bGFVd1Nhc2w4ZGJtR1lvZUkwa1RiU1ZWQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518536),
('aEldfOYWy1xVhHKcueLk1Bl2v4UCzW2KpPi5sDNu', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoieG9oa0dZZWgxcVJPbzJkVlIxTWI1bG9sWnh1NURuaXZVR29qYlFVZiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518534),
('AnXZPVhjaSuPyLjIz9pe6K1AcO4qTPVBt8nJtEFl', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUno2TExxZmxLZUdoNkswS2phbHhoR2FSUnAzYm9RR2dRRklHcTBUTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517985),
('atp9rTle34EExwkOApb5ue3dYsRJ1CvjU5e7ke76', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoidnJlYjk0RGlZZXpvNmhwRTRKRUgyT2ZpNUU0dk5RSDF4NTVzRlY3aCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518542),
('aTszi7qHCpQxhkpzLBfdV5Pru4E9dFhl3T5Byy97', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQnhUTDN0c0d1MFpGMldYUzhXRXNSN0VDeFFtOFp3NXNDWHdOQzhGNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521839),
('aUAWEervV5slAiFMTfumvLPRzi3258fqntsxrr8J', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicmo2VjRwTnJ6Z2J1WlI0dXFVZXQ1WTJGTU4yaHFYR25QV0w1VW5DVyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518549),
('auFWA68mguWcEfN2ptM706sc0yWRZRgxZeXHDlUo', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHR0QVdaNHdEUWdZaG5KZ213WmxEZGc1NHBxT21oNUdIcDJKNWJxQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514002),
('AwDOYz69gmZ7rpUL3NZRMhiA0C9yAXmFTMJE6cEW', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFFxeU0zcFFYcnVJcHk3ZW9OVTJUZ2Y2MHZGUjFQSWNKTVZLa1lRbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523261),
('baZrLyVl1IyIBJY7BDBrVLKAKiBacb6OZBw1Ujhy', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic3g0ZGNIRjBZWDZHUjZ4YmFWZ1BiUklvQUpvZXRDTGFhOU9qU2hKTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517284),
('BbQkzU7dP2hXvjyWvzPbZyM9AQm6ByHEknyH9tJO', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVp6VlJhbVZnQWh4Wks2WkhISXJtemx0ZzBycTBiTUlYcVBrc2ZRViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517345),
('bC3hgzVNHnn4uZgOpwHVBcPaeNZojA63YRJu8Dkx', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibnoyRUhtT3RSS0ZFZjZrMHNzTkkxanROZXN1aDEwc2xuUDF3M2lzMyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518531),
('BCHpW4P0YlZMVapGRo8M5FONLa29MZiWz76SgvXP', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclVsdjRlOEUyeFY4SDdXTW9HTXlTUEt4b3p0SUJRWHdCRG1tSTVEMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517801),
('BfPiRCEcM6j33IYvTKVmDxy0hRUbUf3dCGTmPXxd', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNmszYzM2Yk1Ld0N6clkxMGl1TW5RUG5hZE1PZnMxb0JZUFFkbnhveCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518550),
('BHAOpsBI1kOU2uXz4RtPMC97MH3YI4ulbzCtaiKg', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzZMTlA2S1p1cUV2bE5Ed0FkbHZ6ZnhlaU1FRk9rSWtma3J4Y3pLRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518655),
('BimbaKTv10J7dGWlFpZRUTslO5EHz8zScwrLnc0F', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzFucjRGRWJ5R0ZDSG1oZXFLdEh0bmFQeERTN0dOeEtnTHZTV3c2byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514274),
('BjHitN5XDQXYfS8Mps0mSujPcZHBUNVmwiM5onNN', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVVjRFdib3lGaUxMemdwZEdLaWRDNXRnTkpQTVpxc2FaWm5lcklmTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519716),
('Bpb8jZ4495ISoFw7uBUb3WKH48WCq0TaCw9FUix6', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOWdIVGZ2a1Y3ZDJWVlBXZDBzMkhrZUswVjJINnFMczlHZG9xNEVWeiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518532),
('bPLfPNod38PYpkwiWdI8BJXDbfmHRR5kU3WJZiCk', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUJIYTM3Qlg5T0dzalpja0FyT21SYlFObGFMTUUyZ3R0MlNTSUxHUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521263),
('bpM39IrR7bTc20qn6kdffz5Vc2hKLcwi6DzQHGHq', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2lQYjRPRm5hRkdKWTl3WmlQRGVyUk5BRFhWallVM2xQaWYweFR2byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516377),
('bsTvlV3DnT7KiPbZOHqfbgBnLwxGvepeIjFKNGGN', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUUdVYUNjOXRzN3dCdDFKYU5OV1Y3NlFoZ2RDVHE3S3k0UDU1ZEZUNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515622),
('btZVvrSvB3BbGD0EwMfNltRCTr4gIdlg7umQYtFh', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidnVsRk1UVjVkbDdoNnBKOXBIMXcycVB4UFdXZzBQcmF1a29Ga0Z1QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519990),
('BuiA8aZVH2Az6fuqGed8OHeUcOnyKCyhvfGNTEX4', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicTdKcXRGeEU5RFo0ZHhSUTBvQUxBWmFjcnIxOWdOQ25Xd1V5WDhSQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517012),
('c20ErjHiMW23lzmUx6HOrUP0Kueb9x3QnlxumpOb', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDJjdG9tbjBKSHF2NHpwR3k2a1pLdzlJTUo4QVFoOEduWDFFZGNOYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516497),
('C7OJvAARbxtgKOBBrW229BCOkRHMuCDUIaTCiZVg', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV09pOU1hVjhYUjVtUTB3YXJnMkZzNnduZlVNYjhUQVZiS2dpakVEQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518381),
('cbRoyhS4zxp0tKUTSBydLwjHhyvHa4Aa24HtWv4T', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjAzM3dNWWVEdW9MeUJrcE00V0diRmRSeXIwWTVJdzBsYWFjekNZTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523140),
('cN5qbyggeZbLCli5XyiXcDLRWdc8rePMgWXml2MV', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEdOSE1KdkNjUzdNcXBBc2wyR09zVDFaY2ZJTnZYQ2R5T3dIbEJtZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522353),
('cO6qW6mFuuiRBo6GKR0Dzm6lPuTs7Gud964UJOp9', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia3lDY09rYXdYckJjYWZSUDgxN0lhUzF3Z1E1RndTZU5lQWtubk1yMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515652),
('colWxZyRDwQCY1PNfcbDCyBYIUJP2zYzUbyRQPlq', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2VieEdsUHJGazd5Nk1EZGJVZ1NTQXpMZ3oxSHV6aUZFUmFvMTlvUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517587),
('cTCrZmFKOY9QlTFgIWCuxeTBWlDdWrsxyIuqHf8T', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiamhpd3FOd3UwMW5PenM5ZTRpT0k2TGVWTnhRdEd3Q0J6c05qelF2VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523521),
('cTDn4NzSpnMeJBLrhvYJLVPnENZ7PQrSqE6GtDYD', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEk2WDV1dG9RNGlBRkRWMFRFN2ZpV3ZsVUNuWFhKRmlHTmhoRjM4ViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514577),
('ctJYrsuE26gahUZlMCj4QzWf2ErtJvhNUDSEryp2', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicGlLTE13REFXYUlrbjhnbTRXY1JBa0pvSHZlTlpkSDZUZTZnUHJjRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518625),
('cWcKNK3yY8cW6q2fXyQ2kg5WLyhJQ7DAheFdhq2U', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiazdCWHJkclVmemFMdTVDelFVQVBib1doaGVTZVRCSzNhMng0bVJyWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518107),
('CwdwFUemXAYw9J6Qc2a2DYZ9oO1hDNhKLgkgMDPq', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWFCY2RqM0txVjY1dlJpV09xVlFXSEx0TEZNeFZpWm9NMkdlWWNHZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517224),
('cWnLW7ZTOXxpgDhRujPHgaMedncXGZV592bPMZnp', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRU5nNmxPRmtHaGNUdWJlTDJNMTVWZ2Fhb205MWR3S3Q0VzNDYTRTbSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518535),
('CxHcaFucxR6nxaimIOk3PnjczhxnIDbm6EfCHz9V', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2J1VVd6bDZXUUZDQUs4Y0tvd1JOaHBMYmdROFBEbWJ3R0JKTWgwRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796513880),
('CZbnIapPa6RH6vHADwStDfAbDij9jJJ3XvINA0eR', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTV2dkJVNEZ5NUQ4MWFSZDE5NnhCd1JJNGVRcW41SUpobFV3VWZCViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517955),
('D1wCKTlF8FEe2iHJMewIkkBpGqP5IfyOZVNomvoy', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakNRTW45MFd6cEJCWlZZTHpXa1RxRm00eXp0MWpqRDBVQ3o3REtUSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519412),
('D8rYHlXnS7cFHuHxAJZBY0P4FWPWx3WnlYDVvRJd', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGVzeEZydHB1cllqVVNpVFhXYUQ5MldOakFsS1ExeWRtZzQ1TU13VCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522414),
('ddelWm51Uv6XY2z40nkAEMZzzQ8YrZhMsme3bl5C', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic244THZHSnhrMTRxeE9uWUFLZW1ZTmh3MmoxdkowcmFVMHRGOXdadSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523384),
('dFtifq8MIG3rQ13SfBrFYmgvnkeGD9KU9d6gs20W', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzVvOEwyY0ZLR0dkSkhPTlprWkM2aFZuMFZSWkZ5bjZBdU5JN0xOMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523170),
('dG95QFLg8eVY2ZYlZOS42REUMrjgycCpvSFYk9PL', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3VITU04M0lkVjVIUlBaUjVkWkpaVkRuRG05eUE1RWZGT2d2S1A5eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522747),
('Dmsx92pE9QxHHMDdjSdaUivhaihaQNPsnxQgTWAv', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjVTMWl1c3p4bmtTeDUzd2JvOWUzb1VWbjgybjZDbG1DQnZUM2ZBNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523353),
('DToRvX5UPnyoR3FIaoQqNEwFy0sd1CWIbmchD6Wh', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVJRdDJwRGlmSzZwTXo5QUdEcWxycndaSURCaHFjQWhrUTNXRTJuVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516105),
('eas4A4D72eFLDaH47qe2Hg0os6zy3DexjPEZGY8K', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjlyVjFCVlFVbVZ3SVBQb3lNUmdxamRlMWZoVjQyc09pY3dTaW55VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519655),
('EAvG2clgChQGNhrWDLtUL9HLG4HcyIDTC5JriAne', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUGhEd3dsZEFvS0ZldHpCOXQwb0ZVamMzd0hWdzdGTzNXMDZCclpQZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515954),
('eCdBcigl6iqql1WEKmibXCpLJYyHPYGnAQ5VTI2p', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMWVHUEljRUxMSjlxR2NYTTRWZjBTaHJMeHlpOEpyNGpsYU9Pa3BPSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518685),
('eD83nGI9QEkUSGAvppoDMeZohxSk9DzMWpD9yxp1', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoianFXbTF0MmN0UERZdmtPMGRyUXhhbk5nNTR5SG1HMXpBZ0NIcnhlTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519230),
('EhlXbgrnn8U7oTnAaHRMD9g0vvhS0FWzotzE0Kv8', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid0lDMVNrWWp4cTlMYm11YTI0ZHg5UU5uU2hESHdGMndVQmlBWThjQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522172),
('Enpb5X1M7uKpkvQ6LiOjnlpJcQlDDp4Q7b2MFSjT', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidGdpYVZYcTN0d3draEhZQVlkYzFVTm5uTUdQbTByT1k0NGUzd3ZEaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516346),
('eqyy9r1wwQBXBjpn6xiiJwq1PsA6ihOaA2zz0Rvd', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXR3ZDNXRnp5NFNRdmU5YnVBU3VUbGFrR3FsWmU0NGtja0JLMkg0cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519472),
('eT9rdE9huqKFVerQ9QnJD5mRA4rwPldUy3afD6WX', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2JzMXQzM0dYZjhZSEd3Y2UwREdtaHRRdm9lSEdXRVN6N3Y0QnhvYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515256),
('EXodj2AIlZzJb8pseGuuLFvYttCB15H6TsIq8leB', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZXRtRVVkeUNhbjhqbGQyeHNwamFrRjBaRmFtWGI5N2tMREtBSjJjRiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518559),
('EyvE86C76iW4rD3IeM3YHGcs3BPbhsFGv4FzkQiP', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmRlVWlhQmhkRlJ2VTdQNnhQbVRWSDQxNFZISnUwZFJ3QkgxNjR1RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515591),
('f2YVegDXUFFdYTyNsjSHl7pHGh3Q3Kzcc9sqZSjZ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibldsTDgzV0FoSFU4MDMyaWhpUEhsWGF4MmRsTUpOa0VoRXVVMExCViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516226),
('F8wAbhjIGaZxHeMhok7P8mzn8ygKQdv9FoRWxJaR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiTXplWEtBcktBZURqVGJEZUh4ODl2Y2tQMU01VldkZEl4cUZPa0t6MCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518541),
('FaGbIYqUcmtrnOGVCNAu1l7MjR5P1fQjc2Gd8Heu', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiemtWcmU2M0VlbXpvVmNrT01QUmlLalAzOWtGYWZ6dDZTeDlwS1JoSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514765),
('FAs3jCZJg9Bmmn9vxROTBh6OAByIW0tekODFxTo7', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVzhQWVFBcUladjd0TmR1aXBDc2V5WklBSzlZVXlvd1hWTm5mdW5kciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520172),
('fHexFURHVsFBsxygKZu6xSj4McWH6DT575niPG42', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieHhhd3JUVERnYWFhMXRPM01MZ1VVSnBhdHBFVE5IR0V1ODZnNzdrWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796513910),
('FhoQU4lxOUenSseqrJlm054KQfAElPyhg9h08L3d', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTnNMSGxxOXozck1rdXU2QlhkZ2VYVjhRRE1JaGp2YVdPNHVFeXpleiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518319),
('FhTsd7mLSPrFWrDW8qiJFELcokmZOAQsa6F7qph7', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVc3am9ibGJDbGZ3UHlsVmc4MjJIRG9pNk5nTU1ZelBtTHNyMm0yUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516075),
('FKxNLisF2PEsOomaqv6uia2KmqMycVmyc9uKk4Am', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZE5NRkdCb29xYXhVSWRsVUt6OG95a3VMS2JZSTFLclJhY05iRFRXdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796523323),
('FpdKmMcWSS0iUBHA8tlac4EGGDZP7dj1CMWz3Oq4', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmk0c25NbUs5ejVWdG02TU85bjFiU1FWYmJ4VHBwQmhLZHFLbE9kaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520990),
('FSBKxUQwEWvIK5vBArfYS9KLvDfe9ewNv48lzPXm', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTZxeHJ0ekVNYnBIRldVazFDN0RjdUtqWWlQakY4QXl4OUdKRU5xaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522111),
('FtaMlhHhAKUidGuJlUDx33eenB7jdxClxiCzYmcJ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTBEMmVEdG9MclRGUFY5elo5c1o4ZzBmbGdzQzBiQk1RUWhna2FtVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518534),
('fvYZY6I0U2VY7dqknkiPoTbK8JlERmeWVoaekpZV', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3FrQ2pCcXBtZlY0VUd2d1hWdU44c2pid0NlSGg3SE1iNmttOEJZVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796513941),
('g1633gYkOJJBpKFbBGELjItnKeyFTublNwuTlmxm', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjBYVlR3aDU1NzhxcHFOUnQwNWxxekZRc3BmcnRYYVBaazJLSmF4ayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515440),
('G2ypdY61vw1GdOsASwasaNNSGO3qXN4IxpcLyf9C', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjZiTUtCNGtkYTBVbjVKTUNtQmROYnI5RjQyRjFDTnI5VnVWdEdnZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522323),
('g8dprldC4cG4NJLnGoS8JaHMZ6kq6qUnKdtAZd4z', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVRxZzZDaGRDMHlNUTA0MUZ2VUl3NGlnM29Cc0o3Mmc1d3NZdjlpbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517741);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('G9UeokBoDx9Ojf47ggU25K5K9hWnBAYKl52ZOo9s', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHRZZG1Uc3JOUUpJWkxha3pIVFpVTkxMMjc2YmVKSFVnZ2k4Wk1BZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523079),
('Ge995ePRjlZyqzIjUa8Z1P1hQrPL2duZRa0T9jPO', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVRGZDZ5M0dBbW1MMUJtMXlwek9zdzg4MzZobmNSUUJQd2hEOHcyNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517163),
('gfHoX3A3kAYXyt07aMcefHXvt1fPHM52j5CjiO4A', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclFlMzZsUlFJSUZha1NNODE3allTcEo4Z3c3RFVhZ3JJTVluc2JuQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522232),
('GhuptEwQWEhPVmQ73z8YzOgLprEJy83IgX3wbPyW', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDhMTnUyZ3ZFcnhjVGhDd3lrV0h5bU5lNHA3YXBteHB6S2dIc0xCWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521627),
('GHYjNtwoRjDAc8kGiN6jiyrV1meYkBb2DUfoTeiB', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTFpvc2hqR0Z0ZTZhdG9CQ09jcUpxNnNSSTZVM3pLMWdzR0ZjSEU2ciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520203),
('giwXEbrZrXAB66JmQtYQSkJfyrFC1OYHYd56QOzs', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVExiQWd2TGZ3U3VrUzlZS0dNS1FNdlZwYlZxazRnUEZLT21rQTFsTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514365),
('GNOovsInhteOoBhLsWk2ya2iz1dACdQBeckw8PRl', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUh6RzFwTmZTcWxZVmIxempTSWFYaFVDeDdtenRYMk9WV0tDeTA1bCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521202),
('GQODo2yhKN7YbjDdWXjkeDo24MLG20zFs4DY55sy', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2J3UjZ6NWExaUxNZGVLN2VGR1lTbGxGZHNaZ2dpR1dKcThSSFJrNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516256),
('GVNNKEm67A6CPMFcBkKURkE0kX7TUZY8giEsPvWi', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicm1xc09vNkNIY0JzY1ZiT0xvazBHTGQwRGEyaVNGcVlocDlvMzFEcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518167),
('H3PqJCbt4VBR0rgav1sQwbBKpZesoazGiKPfCFxf', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWMwU3Y2cHlPSTJsTHZ0bmRTWGlrOG81dTM3WmVQbEVsNDU2YW9SUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515165),
('h7kUIeuzpz7JUtrne1QTot6AeSqox3GWK2FVlReU', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2JtZW45UHBiY1F4Uk1IbVFLRWlySWRlWUNSaUpENnlCRFA2czN0eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522051),
('HAzhHhkfYokLr59HwvDzzQZfjBaUZZb3OVR9FnBW', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2loZ1pWZzg1aE41ZnNGZHFwT1FjNDRyT3BMMnIzTURvZlJPV0lvUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519200),
('HEgRD0KS42ndeTDkhVu2pwxH8zX9FCEo93jL4VSb', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3hOdDlXNmlaVnBhdUR5YXBBdkZoWU1ySjhzQnFWWGtCSEpDZzdRMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520717),
('HJ9K2viTokkYpcAWZo7edCjxhai49wiROnhpYA9G', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiek5QUGU1U0JCb2Q3NGhsYTZlM3ZIM2gyTmRFYTdUdk5jeWd2clJJaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523019),
('hwKLYxzx0GJJe9OOhQL9vAyDyIv1Sg0Ode3wEBFf', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNG5NeFc5OTJtT1hkOElKbEZ5NGNtcDVtWXBrS1Axd0wwdHhYQ3hJNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520596),
('HycKp7yKsHa8coyYunfyE9T8TxxCAlcEsRLWdAQl', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzJYYnpoejNRcHFNRVhNRHZWVXJiM2k5YzBiVGpWRlZaRzRNZjFWUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519746),
('HYemhMwWI5bvPKNO4DrHPIpc6OvLufmltmbYhu0x', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib2Z6ZldJdExCazFqdEFxbEd2UmZmSlR2V1M4ejY1VkphY3kxbnB2SSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515378),
('HYQDLA2BRMi4QVi3dcGAb6VbVkp2NLooxjtBw7eG', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVVNNnoya0JxS2hCa0Jhcm1sVUNiMnB3NTFOVzYwRGNHTHFhclVTbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523795),
('hzE8ksWfEXDWM2e6OUBFcIi4SnW9oWiGTwm6iQJm', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVTVtZWNPMkROdkVsa3BJSVl6SHVkVmpucFpVZU5tUmdkanBSUmdyRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515924),
('I5gh3Prs6djoEURVeebzPTaFVyNnygBSAiB3Wfj6', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoieWQyc21TZ0JLa3Fjb2ZSQ0JzUGZQaFlGb3RXTnFaNXJicGx4b2RvZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518563),
('i8US9wqI6G3arY3bj7Pc7JhxMCzZpXtoooPVMGoi', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmRLN2MxblVxRlA1UFZib3hpZWlER3VXV1NYNG5rYTk4ZmxuNTM1cSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520838),
('IbCdR0TJ8bMnmIb2wKs8J8pmsQsDEW25oCCObjbO', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUnZwWVNxTlYwQ3ZqWUVuSUpkYUE2MGdyakhIN3hzemFCc2l3anByOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522777),
('IbYr3a9SwBeXp9vnSb6kJacAp9fDVcDqphiW3vT3', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHdqaGZGRDMyYW5VcnQ5ZmZMbGF4Mm5UTHQ1b0tXa2xSMlRYdHVxZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520081),
('icrlgF8wQy49wZuSZ7NSpZcm2Zu8OK18YAF3k4Ci', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibThvRDE3Vm45VGhOcVRkUldzOEdBS1VyNlh2d1NTS2VKYXlXS2Y5TSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515803),
('iDbEPDoUjq9aRfXudCrGnKGBQFAbQFjBiy3AST60', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUZlOVVVbzJmdXFxOFdSVkpwWTBzekhaS0k1cTNxQU1SNHo1QmtwVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516801),
('ie6MMwkY70KWYujLznrZ3IIYnDPn3NUGRwJSEYf5', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNGdJTkZxV0VDWFNjT2ZwZzNxaVRVcmFnTjMyMjF2a3NkYmE5VEphaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520535),
('IFVrh1H4GyZBo1tX1liRyFKyZsP9vWo0p5TTglCY', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNVNmSjNSMnJqMkVvRHh1NHhZY3B4YzRLSG5VY3VsZEcxSmJFNm5PSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514214),
('IhZRjifTwXdbWrxzHu5SxFuqc2lavr7TGoWPTP0S', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclB0TzZOMTBOOFkzZnBjeEU3V2l6V2JvdTZ2UGowQnhVNTYwMEt6bSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520808),
('Ii1FrYerukFG7F3YY56gVIFWXgyTzUXupDESjcc4', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3ZwUnNTdmIzVnB6OTJQZ0lITmlwY21yamlNRHFlOVNYYTJMd2JzQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516165),
('iifjLun5Kovq71MWVIPy5Bjx3SGQGN2MtXUA7ZeL', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1o1MW0wYmc0YTJUUGJ4aHdOcmtBbVUxZzFra01xT3cxY3dZak1kdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519503),
('iJws6NLn2U7CU2efqladU8Z2CtAYpu2XB2kCtwOl', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQXc5VDQxZ05BN1kybE9MdTBVS1NNZmxJNk82UHc5aEV6QTdLMmdvOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521384),
('IlI7MONNBLRXHChxhxunNfP0QOdn9XcQctt0bTrU', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNXBCcXplNm94amNrR3ZJdXloWFVzNE1ZVkdzUG5sS0l0am1xWjNSNiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518555),
('iQFtGD9hQN01qfr0gt8Fb1mmug5Se6buoS52ouKK', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkdMVE5DWXdyeUNndXRYcDFGVXlpVFFhcGlCdHNUMUNBYUR4MG9BaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514669),
('IrSVivAcrf3Wob3QEpoREaAxpILw8QgkNWjjOKVi', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWVmVFBDUG9VRzZSWGowYUx6ejZycExkYk02UXVrMXEwMnZTa1VBYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516922),
('iVjriHyIJvIxJqkt5ZH0P2L0GbORTTHxb7sm14oP', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienJxTmZKWEo5bFFKbEtJMnVlWkNNbmhTRjB5SVlVNUJ6WmpSNUlxcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523826),
('IW6lWyTQt7a5FUI3vK8ZG4yZST8pSPEKbcZoxLWK', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXY0WjJ6enNjTTZnMmtkWEM3REhyak9ETjRVUXkySHdHN3RkbzF0MyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522958),
('iyzwJ0MmJrqAO9SPqs8YkFToiNJT4NfnSh3WvjGk', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1hhdVFReEZGQnh3UHZMTW5TOGJkVFA1SmNFRlZ2ODdBempSUU5BOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522686),
('J0qnwQlTTBjyklZrqpiUswviYkqFr4d9luEEQq45', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYm5aZXlaUVQ5ZUV4TlQ5RGk5V1EwS2VkVWpTTG5DQ2FNVjdvcm5tRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514395),
('Jcas2oPqHI55KZNGzMt9erQT2g4J4pXeNlbXFboz', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicDhSeEhzNUhCNnpKS2U4N3Nxd0lJYXFYaDZUSUVIZzRjVmQ5VHJzbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515012),
('jd1OV4oI1D7tRnbAGkvoWSwePP1xM5sgMuXhVZ2t', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZlMwQnd5VFd5cjhiTUh5ZE9CT3FiSmFvS2xDekUzSVNmRWNUQUNFSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519442),
('JdQxgljdWhyyoDaayBz5qqVbgkzRJH5dStiSSgbF', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzZqN3kyUGdDMEVLaXZwb3RGNmU4QTZHNkNjNnJOVTVUbFZab3JKVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521537),
('JekLbRKjB0v75G9D6DX5TOMV8xaEk0bfsIlVw8fM', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicFM0N2NCNG5odXpNRUUxRVM4MVNTc3kzazN6ZDJNZFZPeFM4Vk5xNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516467),
('JHjyYO8k3FMFboDV5ZjjsfeXIBCq4AMUIxTyVfpp', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY2lSY3Z4eE1pUkhXVGxESXdDVHFVSlJOV1BEckxoT3psbFl3T1E1UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517710),
('JmJEDRNjid8PpV6I3BC5DZg2xbHNYLQKTy5U16CT', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUpWYXd4NGFMSkZJUjRTUFh6YVhGZzlzNWt6elZUZFYxcGxGajV4ViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515561),
('jmJkXhQftOD55S1AoEy8jxekuOtyxFxOESKF75Td', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDYyYVZ3VG9BanZxZEthQW9kVG02UEdOYlA2aTMzenQ4cGt4bkxZMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519260),
('JMSFeMvAx5aiaQRuVpxTzu2pg7yH5iWpgWGQvZRy', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1VRbWM1TFphVTk0OE1ubjY3RVh1WGNnQUJwOUtTTWkxWTNxUnIwZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514456),
('JmuXk2sq33XmneSAsyCINCMXVY1XAABR0xsgZi3h', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibG1CcGNxYTRzb095cFhFMHdyUVZaQ1E2ODBNUXBWMTVKZW5rekU5byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518137),
('JpB0ThCM1VYyz0esQTgMz6rm7qQxgroESV0kA4Mi', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclZBQWRTbVRYd1lrQVpqaFMxamRpRktNWjRsMjBJTjNWYWpPbVNSdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517043),
('JRsIYxWIc0JclvYAxyamlYWByS3aqajt9rANm9Yh', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMTV0REc1MUhHd21kdHE4MzV1YXRUb2VnN01XMVo1T1BGRmVEUVFjQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521081),
('JsP80auo8vCnnbjvtvsb9iJxIrWgVPvtN9YL12TF', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMkI2ZGlzb2U5T0IwMHZlWW5iV21kdDRlTmp1ZmJOajFoaHBrdmIwSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514305),
('jt2RLhBUmHsxmBEvRomPhIlmfdstqVJvpQu6GnkW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVTVJZU9ZUDVhbjRQMXlpeXlCaEtyRnoxS1NqeEptZHZySWpsbG1uVSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518540),
('JxHNfGZDioFqUBjh1in8mqcGUe29BBgrcpGCA32Z', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR1poMkxlUWxzcldONmVGOFd6OHo3NnpiMlM1V2lNTlB6WnJPbmkyWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514183),
('JyaAZGSINp7qyz0BtXDCu8T7tT9RH71bTFji4PfF', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNEd6aWZDc0c3QWw1M2NQRUdUSkthOXB3SGo1U1Fwa0Fpak1iMWZPSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518958),
('k50O2bUqHePt3adlaVxCiSzHXUFqG93QhKy5OdVW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUGM0VEdCR3hvRU9Tek1mbEpPeGZMRURGWDhTclFtNWNVcUdDTkxOdyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518545),
('K8IOl1KFHcWPXmWuSSs0kpMOvzAGk3Ob7pRt1Wqq', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidUtLbFhiZVNjSDRoWVcwRUNrdnNHNjE0S1ZtdHhOdlhSN2NKYkZJdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522021),
('KBTtJC6evqKBGHIossa6Eb3nwVAte9dAzB7h4vtk', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYm9nclRwRjRIbFhqSWFMVlNEOW1SUmN4OFFYeHc3b1JEekZOZEFUdiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518548),
('KPPXCHVlHsjJna4EeeYuqfrodI0KPSF2vomE5YeE', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkNEMXZ3OHBaUXFPZEt0c3IxTHd5Q2dJUU1ZWmU3TU5ESHNkcHg2byI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517923),
('kUn1dpez0zpHFbRpli8RUdEhcojYLIicoWTB8PgC', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0hNTnJmUnhNV0lXZVNQZVFodDVidkpMM0JPeFFHNnBkQnlNdXlUUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522868),
('KW4upv93ha2ZrlWHT635wcal6kh0HEX9U5BrAFmb', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUmVudkpDMWc0bGhrVHdoWk9WVW5Xd2ZYTGtqSG9xWTFFOGNPTUtOaiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518530),
('KX7OJtcRERjghulRRoeVpOeb8i1MPNEAKn7tq0BO', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYTBodnJERmxtWjhyZllOWk9ldUdjSlRmazZJRmpnMG1aRlpmcUlvWiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518558),
('kZ9UBu91WScI2OXeUSz6EXjfyOKF89wtHtPcoKO7', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRzJDdzBqMldveWNFWG0zV1dtYUZ3YlpPS3ZpWU9GWTlSdGJDejBNSCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518554),
('kzF5hTZ4ss2UZGVvkafSp7pwyMAmU0HeIUWzjydo', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQjZ1d3JYWW5ScUliUXUwcm1obVBMTnVGaFlQMlBmMGlzekhRMVgxSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519960),
('L1LDAUWXQY1lnnOVNKs2KqLILLA8fA76OUvfPENV', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFc3ZDBUTVVqMXVVUGlkaW9kZkZCSDV6dzZXaW5pVUlpdERyRzV4RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515287),
('lbFbduxY6NASU2az1jrAMjm6BBEIQa7tUVQXrDDD', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkJvOU5sWFlVSDhyeEd1d0pJbFkxWFl4WVhQOTJ0UEE2d2VvbXUwVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519169),
('LLx25GwVRzElgP45atjgV5OaLkhhmj2CtZkEZR0m', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS2pvdjdkNHpCZ09KTHhhekpjckFhUjFLcE1ScW5WUkZsWlFoQ1QyRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796513972),
('LpnWV51IvKXLVFiq0jQa2f5YF1HsDgmOyqs3H1Mj', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHF4aVU3UzFBNVlFdUx6OWJwY0FQeXhuT0x5cEQ3MTBCRFMyM2c1cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523674),
('lRLdHB5MzDWTGFgORC6z0bkHfGonAmyk6iGzg74Q', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiTjhLWnVIZkpVNUhYQ3FnYTRsbGNyckpzQWxlc3NPdGxsZGFhd0xUNSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518561),
('LUL6IKzLIFFBmgK8rAEIyazqnV6OL3Tm00GemZ3V', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVMzOFkxS3JlSW0ybm9QcWZnUE9kOXk1ZlQ2Mlh1RkdhTHB2OFhFSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523856),
('lUOHnMGzh1gqivANS7gQ2eLEY3n0X2zNpEGlVQ2q', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTHNaR2RxeGZ3dXVDVTViakQzc0lrbmtlanZtaFhUVUJ3NDB4NTF1WSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514123),
('LUxNUzunu8diUGHFp7KrPZZiPyVNGbDOGmsbN7pQ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVEV2RGhUVFFPdFVFRmdxQW0ySE9CNG1pMXZKNWpaVWxuUHpFdWxDUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523049),
('lw7VlauTPqvZ9VKvKgncggHnGXZTHdhpuWtbWePr', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid3lKQ29Nc3J5UzE0TzBzRVRDUVZGTE11c0tSV011b2hRU1RCZzc1WiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515712),
('m8w8sHoXXYjCjVAaTraK20QWxEr49kNCa0DxmUwa', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYmxkWlRTelo5RG5XenZGTWY4WUpBNFU4SnYzekJXblNuZ1pzR2hYbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516316),
('mAXhPu6l58fgEvuLlNgcdzqA4Lrz3GhrzJoc2WAQ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTTZPS2Q2dGw5dnBYc0ZISktvSHpqdWpIVTNqWWVac0hBZzIyOUVSMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522898),
('MbLlROFkEL7g59kvOZqgoSvQ4Gzgokvu69fKO0CP', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTURxakNNd2RZSkhWWGFFektxVG5jc1VNSXZkMjBoM0pFVzRXYlVORCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515682),
('mbNJDn79hXWlNusVmVgvH9g5SuYr2rNOeYZ2JV2q', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1V5eGZDSTNIWnlCTWpuSE45YUdRdVRLZ3ZjVU9kMEVPNWdUMGJmVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523323),
('Mcj1GeHi973Ya0hmgjIyW1bOFHUNKHpOiQ6zqEri', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSHhjbFJQeUFqVUQyTUhiYkdXWG9QaXhTYTdMMzdnOHg0bVAzV3ZQcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517194),
('mdClntw72uSmuTIgmWgjtVQOCf6VUzdKiPbpEEph', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWdmR2RpVDFPekZtZjVBeDM3NXEzczFRUkkycTE4eW54eUlueXpCRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518988),
('mKcVg4r9n3AYA0HBVlKmubVspvikK7H2GkOn4Nnj', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejhnRUJPUWFCUWxLYks4UEh3MkVtVmI0SVZaN2t1ZTNDbUE3YjA0UCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521142),
('mPWtLyqXc4gHG7na0IfCnp8eMk4OETpp5wxwmsBH', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMW9kMVMxcXlta3p0cU1tblZ1VmJZRjdnczlmd3NkSFZqNnByQWlEcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514978),
('MsVj5htuJMgRfDPaS23VhBS95m3LqqOqUAAH9kva', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUVORk5meE1PYU5TVVZCVXB0MFNSaEhzZWw5eDBpcHhkbXRoTlh5VyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521051),
('Mz2dZa4FXt27LXMEH6XMs3VxRBmIqstP3qFKfjgu', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzZYbWdBUXFDQUFmcXRBQ0tDazl4Z25rUlpnNDFuQzVta0JTQVFidSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519869),
('Mz6tsl7kZNpWqMTAGVYUOGukHLY0sDLBcY4odCLu', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRzNuT1l3WlpxOFdUbWZtSkJPb2hyZ0xITUdEamxWWklDSmJKdktQcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521172),
('N1wmcyokFBkJVKCs0oHZ1AJTcRNu1GLNR0AY4Ly7', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjVTaTg4RGYwcFlaNmlTMFliTHF4c090MVd5bGlZSjRKRTBKQzliNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520747),
('nCoW5bsX6AGLcCyoxe7SWygoarR1dsX9a8DQ0L4S', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkVERGV5ck85SUpyU0tla0JENmVmeVRRYjJLMjV5ckNSQUR2S2xoWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514825),
('ndiKAFh2kuly1zhS1JKdjTILM506gslP8AgBFhYn', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWt3TWs1bTVrS3A2SGw1bWw4bXBPNUdZdURxVUtDTjVZQ3pQTklvMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515743),
('nhl8zsdUtXKYEuPIzP9HV4V1P0eMMoLo2Yutiz11', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekIwbDVqbG83dEd3TG14ZlBoREtzSHlUd2lSYXdPU0czTGVqV1E4SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522595),
('nmK5WumVlGdUxzAeYCrfOgPkaDfqCQFi91ByL75O', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSzlnejlTb0FFZ3BkR2dVVHJlVUlnaUl5VWdlNDlHSGtkUnhTMDg4QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518412),
('NslVdbH0Lux3Ni9eiM8hGOW1Sytc86xLbiJuFWeW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiN09ZbFZGY0ZLSXI5ZUZXQnVGVURDWnlKV3B1OWxGTUt4aFRpV0FiRyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518553),
('nX4dzHyCMRQ71IqPoILPVpVbqX0eesJeBno9z8lg', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ3Fhcm9Cc3ppc0VxUkZ3WllMUlB3TDlGRWhEVEVMdUNsVHZ3T2JxRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519899),
('nzB5b2yLOOIE6cRVUNsXW1Vh4b4vvqL7zzpw4Eyw', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHJLMWIxNHVFYjJWTFJlMUs5OWUwSFpWalhNWUFicmhURk5XWDNydyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516650),
('NZi8MBm5waNGuZuOWSEf9fAOHI7XxqkoNx8cwifU', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWjZJampIcmxCb05QV21XblQ3WHRVTTRva0hlcHQ0dWFJbW9nWjg2NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516558),
('ObB8AhHxJJ2Q2zXYSjwBujq5kbcg3ikXKAUuPqQK', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieEdYMnlRN1lEUEhsSXcwc1ZEUHF4b1dBd1dhUk1TY0ZFZXhHcHI2OSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521111),
('ofoa7dl1nPQ5BErLqbxXogHJfNynQRdjczXa45Kj', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2RPOHFtcnd4WWlnM1BlRU1pVmJpUmd2VFRrS2FUNWRWcnpVOHhyUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517103),
('Oh7NDO779UnL95sG3bcDTUXywMnGW7uxlxEP7qAv', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWF3WUlueXRnUUVnZnNXMVVudFVoSWpodlhPb1N3TFhRdjZJMnByYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518867),
('oHEY00w2C5DXtZdP50e440VyDklDWWzZQq9xFTBH', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFZtODJzNnNTcDVsWkN6SmQ5ZjdCS0dyQ3F0TWhsMk16ZDU3ZTc3QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515863),
('oi7V1UVk13964MpL6fpI2sgd9rvNQPLgjjkyx3JN', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibDdXV3REZXhMYkJIVHRvUWJaYXBNckhIN21tcmFsbm9EOGFLTUpHUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519109),
('ojNXyEWw9tCtRQJBx0uTNWUVALxl2EaFNsIu6NCn', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVlTSzZtZWZXVXRVY1dnbmlEakFjeUtuZEdQWTI4akpVN2dheTh0WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515773),
('olP5arj8qAjHqZeqq59MeUUGUGRxZUjhIXMrExlC', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUkt1Y0VqR3g5SEc1RjhQNlZ1RHpmNlJ6Q0NPUVY0ZnlTekZkOHpVQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522928),
('oMc5CgOEAkddPYX3xbPDOkzMJ16LZu7myqQzE7Gi', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDZMOEZCRGhpZ2JZd3VRTklBcnFWMFZ4Z1JJWU54MGFEd243aGxKViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516044),
('OnPL4cQNc3RJkE2SlRm844zB42aTYiH3qv2L02ox', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiclh5bGJpRjVXck5qSnNrZkpGUExydlhMTjdoazZGYWZmaTFmMFNSRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515500),
('orCgUrKFGwANlCF3AwLm1DaY6cK26bE1USlQqBxI', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaTlCVHVtZm9lV0hWQ2FTZzk3NjVVOUdhdHZwWFA3SkRoUG9DQ2NWNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521505),
('oRqCQlDqyol7E82sjdJVXFY3jXbn78aFhVAOiusT', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNW5sWkJRWU1MMXp6b3llbVNaN3Z1dXFxVDhJazFPanpBbXpTZ3BENSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523947),
('oty1aqc3jUZdBS6vXWbVKJDdkE1hWIGzebYIuovk', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMElWYzRwZVVsT1N1Nk9xcW1XSEpsQXpDRFc2OWhMUU5wVUJ2ZDhLaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519564),
('oV0Vv2OMj1ta43qyWdNY77QJd8bldACqN4hkuRkk', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1VCWHpNQjRYaHVPNWlUaW9vcmx2VUw2TTlxTGdpcm05NHVJWU5QYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521960),
('OWn2hiqf2PTqQZYq43MlYxATkslVK5MhG6HsHUc8', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2wxNDJha3RqNEF0QmxrZU5sQURPZXNwV3RMbVA0WEZPTHFjYVZvYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514734),
('OX3dsSKqfbhLOqQzlWcrw81bdpgi0gfBZIZSNIuv', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiaktzbFB4OEN3Z3h1UEtHNGdvQjd3SE9GWk1TNXBaR2FBUzJ6dHB6byI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518562),
('oyOHltxGcX0ufScr4CXDBXPZTqhPddtpuOZCVoOQ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzNnU1dvQkxzaEJ6UFZvWU9pMWdwMzIyWHh5VDFzcHFGRnNZdjUyOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518927),
('oZN45bmMT8zUWW0iK7Aq3oqZZfp1qrWo0CHz6cp1', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieFZFcmtibFNMOFNrdldIUGtHRzR5MzBQOVA5ZEl0aUZqVEM3Qk5pUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516892),
('P17zfhqmesNZGgP54PgJGPi017fw6Kt6AzHUXw5W', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRWxHUEtMYWVnNTBWMDVnM1NDTzZVeU1ObkdSNEdjUll2NUFOMm84WCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517466),
('p6ibY20lLk4Qfx1AGymAWzvh59OOF93CdsvndYKU', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNzRwb0Nid1AzbUlMRVNVdXhTRjFJV0c3NHl6UEZHejZ1SU5uMGRkYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514702),
('p6YnzhIsuwr41dYKiBSU4q9PYLoEieujTeFzV3Ab', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUNybDMxQ3FWVXRRd0VCMFoyWVFRNWVIQVVKdHIyZ2lnVnk2Mk1NSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515226),
('pbiGeSs9TxS8vjEnwr0HiSoU4Z6utdfpVKu8NLMG', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibmVqT2luV252aHY0QTRSa1BPT2RiRTl1d0ZZSWtPS0I3QUYxWllZWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523705),
('PcPxjIbYwAeLl5mzSokXxu3kaYUugf3uYJFpbCM5', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmNVckFNUTlQSnJXNkp6RHJtU1lEUFV6Q01VRE4xTmRJdGNhY3l6RyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520414),
('PHsmW4tWUSYFKWLR8UR6LJrlLqToXi6jLEzTHBZ2', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRFplWEExc3hIaHM3NDVQYlhoWHNJb3BuT29kOWgyd0ViMlI0SVhMMCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522444),
('pIeTBJEWVeJmoYKo3EydQYM5elCrFv4lveViGorJ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZWxyQWNtMEY5V0IxaUVjRlU2VEJhaDhrU0hKeDFEeUUxOUxCb3dEViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522535),
('pl7o29k5xegneFeJnYPpIXfcxa5sCPR7B91dwL5x', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFhzM3BLamtFOXJnOWJWM09EMERXVUJoQUJWUk5Eem5xVUYzc2Q0aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520384),
('PpeJyOjBVr5xkNfAfUHZOdOkzOg4VcaxrokAbeZV', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmx5QVE2eXI5emlDVjhnbGs5SXc4djY4SmRVeTg0eDZXUkl5a2JGcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522807),
('PQmnEsoj9SYVvzMy3i85h53hoEA7Sk6YRIO2HfIN', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieUdLajA3aGZqb0Y0SDk5a2pIRmNraU9OS0xoZEVLZExsMUIxUk5DQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520324),
('PyTD4CoSofwFRI0yGkSXasxTC0lTbY3DTywcZ5dG', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZE5FVDljS0lxTjl1QUFERmptRXhFZjM1UlZ3dFFocWVHbkpITldjdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521658),
('q6qzuR61I4gPvEMM1kQfAfhtagXVn6DoZ9JHiQkZ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmNHdnhhbEd6cTRwMGY0cU81Smowbzg2TXNGc2o2d1pOOU16ZUVLZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522837),
('QauhEGhShqDpzn933TEeFtPpyHsD0FYQ6jiSkrsy', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU29xNGdRYWh6WHBoN1NXd2owZXh0R2g3UkpyUk9UVEFuQ3RSSVRVViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515409),
('qF9oSUi25VMr8ShMwqMpsoaAZDLMS01TIFl3Unaj', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjl6S1hBVnJIZmV4M0hqUXIwa3hROG40VUFsbkpWSFh1ekJUdHFHRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519291),
('qgsVIfcgXB5x46voC7LC75HX0K01h1Q6WQk84qSr', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0pYM2NldE5nOXRVTXVVa2EyUUw3bUE4R05MWlAwcXJLaE1KdWZhaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518046),
('qKkBRpTNXUjbkacTyTVCVAe3BuymUINYYQM7SUF6', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNHZVZTFZbjJMVVF0bFM3NFZCc0hBVXdGSmc3QUlsRVJnOFRzcVZCTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521414),
('qkMZuqq0nRkeiBVVnyiGRy6IPFbhZ0FSI3VrQzrF', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOGNDM3hUVjlZMVQ3RUdrRTJTM2d2NEhtRmpsTXhXYWp5Q2g5WDIzZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517832),
('qN0KQGf5jlfOSgkcqnwrholJbjn8ltSFSbErITSZ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoialJ1a0FSRUxmblNLYVVJWjNZbm1WV0FkZnc0UWdWV2ZKSnFQTXVxcyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518561),
('Qp8yKD4l1jSAX4fK3zrwGFYaFGQ4QKkOjM5P2bu6', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiVTdubVRGMzZFWkNsZkl2a3pBTzlQaEw1bjBhTlBmYUZRS1BjVDhyZiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518538),
('QwaZkmjNd1jGQZY5WzlqPZMFzmKzCTfUi9DJzVjf', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3dtZlJ5enE1TXBzNFA3TVVQWFkyWW1Eb0lscGNiTmpTb0JwTzVGZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516014);
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('QYuz7aC9IQTRXrdGx8Ra5f1nxK1wV2ErdrjODv9A', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmRuZXZqVEN3aVRCY0pOUTB5cEUxakhqQzhmRDdDeGl6S3BXMmNlcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520626),
('r1LPnRbWld1uYGaooRO3mjdvPdTjCpk1uVqEyWQF', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFFKVFBOazZWVTRzNllMaW5PWlVFTWZETnY1UVU3VDlCN3ZqbnRyeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517892),
('R26pg9Yvk1CYAh0tUgsqcmz7gFEs0xFlotMOOaJY', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNDVGa3BVUER2ZjRnZ3pkM3AySXhEaUNsMGp5Wkl5TTlROW5nMTFMZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520656),
('r4hrQ29Bpb8W1OtuFzGoepYAK17Nw9oUC4HRujXv', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiRVc2d29BRWhCVURnU2V0Z2lWRktlWmxkMnhSU3Jld1l0Mlo1aG1HTCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518543),
('r4wLmyZ3L7iKM0ISfEnUqvqJflTwCH7SeME0sChq', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib3Myek1wMkF4MlFhNFdqUk9aSXlxbjJHTzd4ZnhEam5TZFlxbnhvMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517254),
('r4Ws3mWzBOOsIV7gS9eP8gAUyquUDwwxlz6sXtTF', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidWRvUkJqUTRzUDFQSFJiZU96MG5BOUFQMjZtZldpVmM1UXBMUnJYRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520687),
('R6p7ujZRoOBjeLvRyulqPA6aEwyV1Upoq4vaLbw7', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSVJlRnhCdlY3dWRTWjFrS1dVMk9CYUtCZ0RpQ0x4NXp1ZDhqbVdGMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518564),
('rcvsaoCzPxaFLSNhlaA10JbnRP3YcSLbvV1UGJrk', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVVBM0NsM1JkcTNveXlkTzJJMFY3NXVHMXhYWmFySTR0OXcxVFhDcyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516952),
('REPMuPkNm9dywL3JyLSTvU3xU6dI6Ll5zSDKiG4D', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRG9ERjROTlFqQk1STjd5Rkh2QUM5ZnNkaVkzOVN4YjNyc2Z3bjhwTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518837),
('rfB4Yt8eRNhuFPC5TxgslSB9bOAkfILExn9Up4oW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRE9sNlBUYzJYR2pkOXpCRmFTeVFudGRicFNMS3JFVUFEQlppUHRvZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796517660),
('riSfb95Oh5KW1FkSizV4ekz6MItCec8EZ4LycX53', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMW1CNzhDc3NOMzM0QnNMMTJkS1oyYmx5V0FMV2RJUlQzY2Y3WjJsZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520445),
('rjKglajtD4oa9rElsqFyt11C65v5p4l7VE41A81T', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid1IzYmk1UzRUdkhpdHNZQVF0ak5EMnJFbXJZR3VMaWVNSTFlbjl5NiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516407),
('rl4LbnBew9qEPDdoH4zeoWbOTg4CfSfQRCchvZfR', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYkJXZTcyY2NSOTE2OGlvV1ZWc1ZQUldCb1pWaUVvM3VLb29Sc2lyMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523414),
('rlt9RozWWcunvHJjBxZP3J1Gq9O5PgQ48qYrKTzR', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXBRVXdpdUw5UjExUHJJUUtMUDZ6VXZCbHJieTA2Rm9MQ0xKdWRUUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517496),
('RorP6dnmqsdQSg5TkvElRYVsHC5MtQNCCfC8SvsY', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVU1DTTlaem5tSnVQM0N3NlV1WUQ0Y0ViNTNsRER4alFuN1MxQVRPSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522989),
('rpjvAkwLOoCLNRIng4YURIQiU1AUZHYjh8haaSWW', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXYzZGNxQUFNQWM5bXZIWWdBNXJPZTRhTXNZdEQ0Um1oUmI3UHZKUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514153),
('rRV3p9Acby3eVxX7hZpR6K3z5cmgg7kPKmYQzbFp', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibWJ3aW1GenZtaVpLT3VJNWFJSFRKc0JmM2J1RUR4dmRTTkdkSU1NNSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519776),
('rVIywI6OGUJsSGQjeZSLs0wtO4NfT2RzqVNDcuXU', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkJSSGw4dHJpUGdTekJCTVMyRnFUbnBqeXM0RU80b1I5MDQ1Sm5qcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514607),
('rvpqRi2eTcnvVK9ZZMhmx64ZKJ6RGv1GBtjG295f', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOGpFWm0yQmkwS0hONWZzTDU5RGU0RmNGTHZXMjFWRVVNeURYekZyOSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518537),
('S23Z1JysIKZ3ezyOOfEcuK9vwNLQLcp09H6QVpVW', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU3Nza09ZWVRKaDdydjdFazhTcWY1b09pUmNnY1c0Sjd4VlZYTk8xMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517073),
('S55Ji4CQNvVazp5EcW0YuVSu3oPgPI6xM6IVi2Et', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZEVqcVlobWlhcTJ0RTZod2JHQVNPRmVLR0NXNzMyalZyWm5IWFlFRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521475),
('s5cpSyomfWhSgVv6RUi1OqcpBHQG1LsMWllEN89H', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWRzVlU1aThVOFhzcEM2VHJqQlVSd2tuN05Ib0hOdlp6Q2RJcUV4SyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523583),
('S68vX2AgdFYS4es3ERJSeaM2ytxRI8223yfOoZYw', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYzBQT3duTTdxOXF6N2JHZXNNOHNjbWRBNFNCd0JiWDlkUGpGNEdLOCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518552),
('S6ie5o5y7BRkEx8V1NzIoh8pFFtP4Tp5affOCT3G', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXZkaDBHYzZkVWZXaVNmeTgyNHFUbUVjUERQU3JzWWpjcU5qSGVRRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515104),
('S7FwsR55xLnvFPIbaCt5lMFmGu0KrOn23gZd3VnA', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakxoR1ZEdEFoSzNIUXg2SEl3bExnQ3VaVWhsalVIbDB2dE52WHlRQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518228),
('s9ntJPZnbsukmk2Z5aan8OwJjZz3krIBO8wqUYLb', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT1ZlSjhFM3NNV1B3R0VoZWZXOVRCQlBVZnhIa0w4Y3BEaG5LZU9CViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523917),
('sawooBNECeEORl9A3XwHWhPL43wh5RlkyEAaASrQ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHFkNlFFUW1YV1VEZUdhOU1WTnBreFpCYVgzQTJWeHpZMkxTbHFXbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519930),
('SAxcA5J5TRhenpZmECEH4GlaLdCDLA0jhPnrG4Lc', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnlxMjQ1dkFTRkJOUkdpVXlGVWdVU0lERWQwRGRZSVhmTTZoOVBjTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522656),
('sBJDoYRntIcuB7nRaLEQJZhkev0PaA0m8x1zV4hy', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYlFrNjRlUnA3cUdCUVRVamZWTFBHTTdGT0p0dFhSWnppeUs1V3NlTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521233),
('sd3Dv8VK4BqvuRRtywOumCu7hGq0Og8AhV0MFhb5', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNjZGZ0RBQkFQMERiTXg4Yjh5d3VRR1JmRnpHN0Q0WW5hbHJvTFRvQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519533),
('SFQWClpjhXgibXYUMdXKwIOaDNmaiMZOUgQOUVYY', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakhWcmt5bGxRbWR0eEwyUHJLc1Q3ZG9mdVk3MlJiZmNNMjNZSm9BTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521323),
('SkTEKxCHQ6TmqZqpEUmsSqvq3OJtrKcRN3fpAgWq', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTNZZHJPUnlwdUx2MTI5RmFzVEJOdml0VEtYVDdJTEJUcGNxTUxKdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9hZG1pbi9sb2dpbiI7czo1OiJyb3V0ZSI7czoxMToiYWRtaW4ubG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517662),
('sqFXv5XhdCJhB9jVdZPrmzOM3R0zifiINxtMRisZ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibXkzd1lUeGY3WVVxS1dVaDk1OW81aE9VYUpkdm9NM0piTXR6NzhYSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518806),
('SrfiDNW7OvJcfxXQ8P0YKO8g3Tb1Ldf6j8tDyTIG', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmozN1U0anU4SlBRVEh0a0tDMmZNaFRXcERtZlA0MEZ3ejRCWjBnRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517617),
('sUhUpVDNY85cTHD0xVd6AwqDokr6uqQb0rYXPwkG', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHUxRm1sTUwxakNReDJySEdVbFNScDExWWxicG1rZUtOUXhVcDJDcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514856),
('SxhjWSf5lgWU92d7PcIGrIlTUFz7IVj95W1h9cnA', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHJidkY1TzZKYUd3RE5Sd2VucjhCMkpEVEFiVXM3eEdGaTlGZWZhOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522202),
('sYwKGdzFQ7EzBkzV65ySmfueErUGLvGGks8qS2Bo', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmViRUZYbnBoR1RPVHhXV3E5b2ZPVXBBTDNtYW4yOTFGUTRweVpGTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518503),
('SztxkVBdHqzBvuj5pDxVKOaSAyOeBnrzlQEkcRnB', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1FUWWhiYklsWmhaSTdnUnA3MUpYVExaZEVyeWs3Y1lGYXltS1dPZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516680),
('SZVaaOcVgx06fbpbcy9hdC2CE813dFCgM1Eq781i', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTdXWUJ2WGR0QXRrd1NaQW9YcjZhY0xzYVdjdnBjNTZOVXBuREhIUCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515531),
('SZWgbTbbQHa5Cr3gObtYMHNJxKcTg4hQ4BJ0DwVn', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVpGbzdWU3ZvWkhiQlFCR09PNEVVZm1lQk5GcXZDVHdoRVQ5TlRYTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520475),
('T0ybuBvxscMZHIT75Qy3kKvYYYxMTaowj50Y1b4p', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSU1DR0RxVlFoTjYyTWJlU200RTVPVHJpYkltalJ4ZnZFQ2FkTmpKMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520505),
('T3oNwtZlV2cK21GK2uGkpWgW7YbNSgT9wzp4UjJb', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWnBzVDJ2cTFGdlNmQjhYZ2twSDNYMmllY1lKQmxlZmVGbEFJN1diUSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522384),
('t4FbjzlflHwffHLrC3OFP4r7aOVzaOOaI5tsLtP0', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZDAzeUFISmFrNVVCVWg5RlNzWlBubmw4UXpicmFLTTFtTFYxNk9jRiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518015),
('t6hiVrts5vn4YQDj8T8XOTNMXaM5EZbQ6ncghCm7', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid295aE9FYmJNZ2dxUXRlRGNoMXVxZGJpaGtycFFwMFhzRFpIazZmZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515195),
('TfBjmXAvvni6PM2ibIcOxXsE9pZUFylLI4efJnTN', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSjNlSFdGZUZuVWlsUm5Ucno1dFlwakY4YVE4ZmFPeEpiR2oxeDRIZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517133),
('tGMBGLxyTSYO8fwk5PMlKpBsLBhF9WSLKr4SFVo8', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNEZvUTZJOUJBV1JDeUxMOUpCUVNGdlBRV1BQUzAweWh5N3BGSU5DYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519839),
('tkb714ZUNyOdArbIXdiYF0gVFo6SXCUrxnHHUJkO', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRjFwUnZSQUVuWkVFUWJLbGhXdWF5dndpbnRPVzJZeTFEZW4zbkJMOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520778),
('tknfv1gbnIZfvtBw7aMJ6X13LIlYHLuicXPyauKR', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNWN2cWRqUWhsOVZwTnpVdEY2ckpWNDFBM3JlRDhWMGd3YTVBTVZNYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514887),
('Tm7ZbL1XVYYH51Ww0XkQSCF62295iEnJsvPNUTBK', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmdTTmFMb25vTUx2ejl6TVpKRU1uNzhGb3lEUzFwUkpXWjhJZk8wTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521567),
('tnPyB2cyPjCwimCk85wffEHMHBzMmeLZ1noG2eTR', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMmZLQW02UERieDFxNWFsZExkQnZsOHBtRzFiMlgyd3M2UTVQbncwTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521445),
('Tq2Is0I7MZfQG4Qwy96XiZ6ViaUQyW1kJfMZAEFG', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQmZ0VThDZzNWVGJ6OGF2UHVGZllkRjVuaU96SFJ3TndRNHhnNWhMYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520354),
('tqoWyMMkWB9gkKmwzXePQKUoOWDNxqv9l5YMlhGR', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSGxzRGNCMVEyVEMwd01ia1dLVEVZeU5GclhkM1hWb3RmaFEwVzZ6QSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519807),
('TwGzQ7xrMI9nlzkw42njr9HGVfD0ZuQs8HjQMeeH', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiUkhwOVY5S2NUSlNqQjZIU2h0UXdFQlRNSGlIWlE0VlhuWjg1dkpuQSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518526),
('twwKPbjHzGNI1vMxu1fxrNakmkiqoglXNVbB0MTh', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2RLdjRhUk9ucFhxell5T0dwTVppSFR3cXlUbHVmdWQxNmdXaU11ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523523),
('TZqgSXYlmz0XFWwKhKako4HQoQqufs9YLcTzYDt2', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXltTmV3Z0xTSEs3WFZHclZldkxoQmtpelY3ZzVCM0NYTU44S1hxTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522565),
('U0teS9sQyfxnerPAVkszbU8aGbCytYGZXvhM5i7Y', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRUpkSjVwQXFadXZ5b2Y5TzZnaWFSUW8yemxEZU9EM3liNUl4a2JYbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522263),
('UBTprCly9EMxpBw3HXQhCVyyb5pZao4GpS4MCjU8', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiNUJmYnR3NUZNVEkzZ0xHRnFEcUQyWWQwTDl2MTRna3F3UEhmaGdrdCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518551),
('uCcidGwDSi4wg0fbNw3aaHu34NFI4YD7S6imgH8U', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidDFlZERIODdEM3p2eTU5OWEwNXd4ZVhRSVZwdHpNVkdDcmpEdVd0dyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514795),
('uCEDAW5uc4MO1BoDYad8bIrJXXOFVOf7yoGArvxx', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicXRmdzI3WTR4YnFsTHYwWjd3V1VWMmd0S1JROGdmSU96UjJvcjFrYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519079),
('uCxuJ7qZJPtH0989Dm6rY1CMtnA5DcKT46LqLZvA', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiakdSMDgxQUNncnNwa2tyRThVWm14bHJSMjlsYUxxcjBKSXNCUERBaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518897),
('ueZYl2mfPwfLDw8M7mA5XyLEyfgrVfJeG8HMrEHd', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTW9QN1FySWJZdDEwTlN1TEc5bmxMcnZhYkUxcm1CWEF5RXhtb0g1ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521293),
('uLuUDU6sFBjMVMRJjGMzxK0CCgacguL5bSdCOuIp', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVFVuUmQ1SWZZaHNtRU01dnB3RWZXWk5EbDVpRnh6SUdXbmxScmJzaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521688),
('Un41KzkiwFOEIS99QkVmhMNuMocFq0pwHYRIDKYi', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkh5Z0RTSm84Z1pkV3dxdDdOS3pPQ3hzMllGY0JaZUw1RGZ5UTVjMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523886),
('UNPTYC57ZgUeeRwa9KgygoFaovCabuKYqJCtUeZO', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZXFxc0lsWWNCYU9qaE5KZkJpUTdYamtwMlY5RjM5SjJqTFI2NnJUdyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520293),
('UO23ijRBZiNG7LrL4juTutYKoy9iXwyeaXPPYoSd', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiMG1QalFWRmxpdlFsbUpFZERKMTJVVjh2WUFRMVlaZnpGOXR2TDZvZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518546),
('uSZlAbDgp3UwMama1YaPBa7dzfW6oyyY7tsHJ6bw', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmZ5aDV6Q1pJejB1RVNjckZKbGRFRmJxZFk1OG5MUnZJa1FhcVFlMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523765),
('UVPdOTSbjjj4w1k7rVXapwM8wauGKnTjiHLFWFz3', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlBOTUNYeGExZ09LZnc3SE04eHQyUXZHbGFqYm9FdUh3NFNKMDdFNCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515984),
('UWo1sm7zJZSXwmxcDP3bRAvJm0Jvr5c6qIffSYWT', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNlBSWHNJSG12OG9UczVWaFJlNUJMZXlHRWk1b1FrU3FnSUI1Y2s5RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521900),
('uxXzHpAXqGcPSkIXyJLmkwlISEG2wtOvvGfPSt3G', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYWh6S3JqUjA4TTkxVDQzYzBpWHNwbkRaM3dCRmhLSEVqcWJEODFJWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519048),
('V7teE702hwjFV8AJZOwcipl4eFpv4CknmDWLkjmb', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRDg5VjJZVDJoNXN4aXRuOFlweXlVSFlTUWhGd0ZWQWhaeTFQQkZyWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516437),
('vF9W622NqxKtxlXh05RaI8u7YqmDDmQ1P4UgDb1N', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1NCeDA2dEJhaXFiRm5NN0lpWHAxOEd2eGswYU9sSDJSbW1NemZHUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515317),
('vfeaVGkK0jcGeMyAJQFcQ93a6HjmT42JE6fcGcDl', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlBVNWNxczVUZjFIUTF5NXZWZGFIMnZVaml1b1I0dDJqdE9TOElNRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518524),
('vHrxxexSw60MfXBgE2mOkdl8ldsPL1ZKdZtrNsiW', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVHJocGpDdGkxTDUzUFBoU1VDbzFTUDlxYUFhSUd4a1FUemxXRkd6ZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519625),
('VmjJrL7Tds8Bh87u75SRlpTdYJPyZ0y42GvpOJc2', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYUFRd0xYa2RvaURIanFDNk5WeFRka3l0cXA5UktuaWJRS05ZRndvQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518197),
('VmZD50ewsiK78UHrdry7WvyKuRQ0dquvXy7s5g1f', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia0Y4ejh6aVE0cHM5TWFkdWFyMXExYXR5eFlrRkNQNW9tM0wyR1VnTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520233),
('VrrT8Zpv3yUm2a9Ceai7PyZyHlnu1APBOXzyDrzF', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidG1GdDBXd2ZJTVNiV0JmenRSd3B3WG5LbmJ4N0ZzTUVWSjhJMHlVRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523231),
('VyilZMNwOZrowFEekfiVIT20s1JOhqC2pzzZHWjr', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYm1rU05GSE5xNkgxaWttckh4ZDF3dVo3dUhRNjIyNzJGcFFxU2ZmZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516618),
('W5mE5fFFozSXsRUY4vh3KkbWnzNdjSfrqTyjXSWo', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ1F4SmFIN250SVR5ZTAwZHYxcnplS2d1WEEza3NuWTkya01PSGl4MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521809),
('w6etHBXQ85PlUhHmK1nRQklTzeU2lthPJTR1FCdU', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSUt5ZE9nVWRsTmpQMk1CMlNRZDNEN0dsSUhZY3J0VUdrV3F5WDMwcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516710),
('WDewSeCjdr8TC7KHqk2DvQaQHxkxFyf5WuFNFJrl', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3k4TDNOQ0dKQlBjdTRyMmVrblA5NXN2TXI3SDRsUVRvWmJHSzdpZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515074),
('wFIp3ZV9itw3uRcerCoDBWvWTnEXhhxMjH0C2NI2', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3hhOE9hTFl6WGtDTllkTXJ0ZlZ2OGZwV2R5Yk9mSDRVc2RGMkZzbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521930),
('wh49GCNe98yswXsUC6PIJ7rJmpgq8vnIZGPSBOl2', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoicll3QW5XS0hyeDdVMGNISXBDaUlPaVdmaWFmWlVMR1RKZ2ZDZ2JOWCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518557),
('wurvhZoB9eoGmuox0NUWDc13x8HbEuKNxpAYQVn3', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaElpQnlaRXBTaHpHRkxycnBucWJtM0Z6OER3Q2dLN1YzUmtSTXFUWCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523110),
('x6tVg8Yzflahq5ATj3Qwk6pIGmnPjx8rFeBIKctB', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaGtndDFWTFNaSmNGekR1YXVmdVRSekJWeUZPZUhTeXVucldlbjhZRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517771),
('X8ZIEuMNl71xRClMWOD17q30Ow6jnF4XtylOONGQ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVVRiMm9uM2YyN1VVT293Rk9HZEk4RG56N2VaTUYzbnJTa0Rpa242NSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518288),
('xC3qFLyXFfFibZQMtTnKHMxPndnVpzuPdBG3qHOd', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZ2xvMWF2ZEpVR1NEbVdzQWpwNWxtVlhzSHZmVVNDWml1UVhOZUZtaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520868),
('XcfUcLZxgJqhUpz3dRlW5AKh8isauCEqgnRVW6nO', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZjlmQU5RUEx0Qmk1OGhlSmlsdkVWU21tOVRlbWVhUENsMmh2WlRjOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520020),
('XCShu4qa507jd50WTHA6qBPURrQ0Y8cKbtQjGmcX', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFMzZUpPMEVwbk9kd0xTSjNqOXpydm5ib0gyVk9zRzdpcnNiZnNVRCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518076),
('xiuwUI8lJ56hbk8affdyrplifu7YqHYgkHuKnctz', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU0JaMTVsTllKcVFrYXlITGtwaUZuZWNmN0hEc0xBQjE3dTdPTUxYUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518594),
('xjcfeXZCX8PqPGjLvn6coQ0kf4clcDenMWkxo1pd', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibXNnTjBzNnJxRUxhU3doRllBU1U4NXZINzBYVnJwTTdnTTk4WDhQUyI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518533),
('XPmibTBq9xZvSuss9Ie3LkLBQVUxHK2ob3mRW07i', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiYk1jNE9RbXBWRDRMeHBoWXF2VVpGNXREd0ZWWHkxekxwa2R2aVltMSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518539),
('xuS5oTg7Cq2hwmwSQRfDxkiPUS5AptvHCWxrG1qY', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVjVReXRST1FubmxnSHYxM2padnFVMERsQmxmOERtNkFNVWQ0cGd4eiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515347),
('XX8QcZggVp0u7dJbmOITplPnrvjH29zUM8wUXm7v', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMlkzTWltSERucGQ0R01iYkU2OGdsa0ZzeWxrcTc2T3lQMXNiVUt1UyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521597),
('xXzLerUuL0qpYs0y6FBpNXjFICpl9KAfex6YfkeX', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWtybEt4MEY3NHVIVGczdXFZSDVpNTI3Vk9JZEJtTFhWWnpVY3pUZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522505),
('xZW74Is2r5Xk9BO3heKhd9vPjEv2J1q0pzMYdHO7', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiOVZJSmRrckR2OU5ESzZiOVFBMk9adloxYWltcmpieHY2ZmZtbG9BaCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518527),
('Y0b0faQZoHyKPNhSUbMELV4acIbLjzYf20vJo2RR', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEt0NlpTNUU5ZlZoSWxVUGhwd1hZWHlpanJyVXpKcXdjQXo1aW9TRSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796517862),
('y35WON8qvYK3YfJRzq8Z5kvR37mcN90a723lk9W7', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM3h3emkzVkZ4ejhKc3JPOTZHQlA2WXFGcXdUVzIzTXFUN1pWM0VVZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515894),
('Yj5Bk4J4bt90HKS28CS7V6KlX19L86bjKCxsfAAR', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR3hzbHZGRElKWDcyTlBtNXhvVTR0djljMjhubDR4ZlRUdVE0UzY0cyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796519685),
('yjv02R9FojOqPeAJWQsJrtxabAac8326xrpqBl0D', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjFCbkpWZjVWZFg3c1hrNjc5THZLb0lYYnp5SVpCN1U2SlI4WHdhSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514426),
('YKUXmwnhA2flmc14rr2B8Ui1FpVXyMdJqh57d7E7', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia2lTYU5WT01Fa2RNTFI2aGQyRDBKbGxHcFgzZnBuMGJVQ1RKeGN2aiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514637),
('yLSra4SxPZht767CGFebmoTdN6hoJQkrFxI1BpJy', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2NXZm9uZUh3ZUhwaGxaUkwwWUkyekM0OEhnUUlZdXdlMnFZbUlNSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523200),
('YmUvoS7mDYiTdqCHmZekXmLetsAJtZkb87Xvz9WZ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidndEMXNlMWNxRnNHVFNjallaNlhqZVlvN3NsbURlemJpQzVOelZrTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518776),
('YQ0AC0XlwFAgjQYhjEOj1VafWNps94toAkTkZdJm', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOEp6QjY0NzBvZkJsSmxnb3FlcU5TNDlDSGlCVzBFMUE0TjJVOWtMTCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520899),
('YzIsfqH0rg8Qf2uGC9G5uAkkPYRjDoexkHgVXHhE', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZHgwVHhvZzloQ2QzVklNZUh3ZUc4aFJxZVNZUnI0cUxDTFBXdzFJTiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522626),
('YZpYFmnIqqdskhaFK8EVvUuzLX2prWuQCgB7YRwH', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzQ1UEtDWGwxQTZMdHlLQmxGaWl6MUFydzlOYkRvVkRBclBGQ1BObiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518473),
('z0YKidMbgzGpM7G8LdJjz3FGaIhMPXdHJKX3p83f', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.10068', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoibUlTMXJZNDFsanZ3OTBYQ0o0ZklWNXNsd0hubUczREdib2I0S1VPSSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796518529),
('z5d1YWTMhMQQs8EILNaIrUphhNZfWIzMFgXwXKOC', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM1RWSkhsWndEVHgyc2FVNXlwV1NxQThMYmJpb05FVzRCbnBOSzZ6UiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521718),
('ZBzHJ1etnj7oDGnZUOXDSVfFqPZbqL5j0Rq9TRB9', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTVFiZnk0SFBxWTdaVzlTY0JCbGhtYnhveTFOOGdaaDIyWE9sbDhIMyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516771),
('Zdp60Jy9HZBOR1ZI8A4aaTmGAwJYKvUrtowoop3g', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN1hDZFBncUt2Wkp3V3ZJdG1UNURDQ0FPRTgzRWh3ZGpFVDhQeGdMWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522474),
('Zf1ff4E3HQHrZZINWfMZOluGxownaOy6HNBNeqaQ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaHJMOUVMOHloeGMyU1ZzS1BybllSVkg5dU9NUzlIQkpQWDZxYTBxMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796514335),
('Zhq7G9TftyBjJJpY5BNNgFg8ARLbGesPQMaE3qdH', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1I3a012cG5CdXlHY1F6QTA3OE0yZ1NPa2tCcEl0ZWxDM0lKc1NhciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796518716),
('zHwdx2zXcUqiG1DVk9s2MRIV07TUZJnn36QLQH8R', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUTN6c0piMnJLQkNYRWY5MjJ5bnlTSUJRNDgwTTYyQnF1Q3VyTzBVSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516286),
('ZkmT3pQSIPQjIoVECUanYJ75iYtrHWVGWLEhBBUl', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTWtGb3lBbGhJNGdLUUEwb2dXamFZTFlKdWxKaEhGOXlyU3U1dGxCVSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796520112),
('zlzSc7drLPe9l9RSEO8xxegYJdnu6dqaP1P25Thh', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXZPaHE4SWsySTY5eUwxSDhPN1U4Q0NlUVdnem5JQ3R0SnUyeVdvSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796522142),
('ZMLNCI8zbbyS1IPAk2ll6AaKEGZS2P4wvBVRBEnx', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjZ0MUh3cDgyV2h2T2t6Z2duUU9LVUZodUVrME50aXhncVlQN0FyZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796516195),
('ZoJ2ezUImomExS34HYwT9uEKh6qRJIzWRbYhHE2v', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiejBHWlJ2OXA2NFNaMTBwSDI2UU5mc2NjZEZRWW5oVGZhZG1RbldtdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796523644),
('Zp2dpzPIuaYRHR8zxinAz9393rBukMi8AiNrg7YQ', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHR1bllVR3RvTXRSUmJQa1VFTng3QjA3U2RKeDZkd1prTXV0OFVJdSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796521020),
('zsUYHjtNsJdl1p9BX9j4ZdwUfoax9fqYro2OUeYb', NULL, '127.0.0.1', 'opencode/latest/2.4.4/cli', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1JSUUZlWkNjUHA0SEo4NVh0Mm51VEVwRklBNmx6ckp0bUN0ZE9JbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9oZWFsdGgiO3M6NToicm91dGUiO3M6MTA6InBhZ2VzLnNob3ciO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796515470);

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

DROP TABLE IF EXISTS `site_settings`;
CREATE TABLE IF NOT EXISTS `site_settings` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` longtext COLLATE utf8mb4_unicode_ci,
  `group` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_settings_key_unique` (`key`),
  KEY `site_settings_group_index` (`group`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`id`, `key`, `value`, `group`, `type`, `label`, `created_at`, `updated_at`) VALUES
(1, 'company_name', 'Creative Brights Technology', 'general', 'text', 'Company name', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(2, 'company_tagline', 'Engineering Digital Excellence. Building the Future.', 'general', 'text', 'Tagline', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(3, 'company_email', 'creativebrightstechnology@gmail.com', 'general', 'email', 'Company email', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(4, 'company_phone', '+8801339908739', 'general', 'text', 'Primary phone', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(5, 'company_phone_secondary', '+8801308806509', 'general', 'text', 'Secondary phone', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(6, 'company_address', 'Dhanmondi, Dhaka, Bangladesh', 'general', 'text', 'Office address', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(7, 'company_hours', 'Sunday – Thursday, 9:00 AM – 6:00 PM (GMT+6)', 'general', 'text', 'Business hours', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(8, 'ceo_email', 'ksiam3409@gmail.com', 'general', 'text', 'CEO email', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(9, 'ceo_phone', '+8801308806509', 'general', 'text', 'CEO phone', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(10, 'whatsapp_number', '8801339908739', 'general', 'text', 'WhatsApp business number', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(11, 'notification_email', 'creativebrightstechnology@gmail.com', 'general', 'text', 'Where inquiry alerts are sent', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(12, 'footer_about', 'Creative Brights Technology is an international software development and digital solutions company. We help ambitious organisations design, build and scale digital products that create measurable business value.', 'general', 'textarea', 'Footer description', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(13, 'footer_copyright', '© 2026 Creative Brights Technology. All rights reserved.', 'general', 'text', 'Footer copyright', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(14, 'logo', 'assets/images/brand/logo-mark.png', 'branding', 'text', 'Primary logo', '2026-12-05 09:46:40', '2026-12-05 18:40:41'),
(15, 'logo_light', 'assets/images/brand/logo-mark.png', 'branding', 'text', 'Light logo', '2026-12-05 09:46:40', '2026-12-05 18:40:42'),
(16, 'favicon', 'assets/images/brand/favicon-32.png', 'branding', 'text', 'Favicon', '2026-12-05 09:46:40', '2026-12-05 18:40:42'),
(17, 'og_image', 'assets/images/brand/og-cover.jpg', 'branding', 'text', 'Default social share image', '2026-12-05 09:46:40', '2026-12-05 18:40:42'),
(18, 'seo_title_suffix', 'Creative Brights Technology', 'seo', 'text', 'Default title suffix', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(19, 'seo_description', 'Creative Brights Technology builds custom software, web applications, e-commerce platforms, CRM, ERP and digital experiences for businesses across the US, UK, Australia, Canada, Europe and Bangladesh.', 'seo', 'textarea', 'Default meta description', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(20, 'seo_keywords', 'software development company, Laravel development, custom web application, e-commerce development, CRM development, ERP development, UI UX design, SEO services, Bangladesh software company', 'seo', 'textarea', 'Default meta keywords', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(21, 'google_analytics_id', '', 'seo', 'text', 'Google Analytics measurement ID', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(22, 'google_search_console', '', 'seo', 'text', 'Search Console verification code', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(23, 'mail_mailer', 'log', 'mail', 'select', 'Mail transport', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(24, 'smtp_host', 'smtp.gmail.com', 'mail', 'text', 'SMTP host', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(25, 'smtp_port', '587', 'mail', 'text', 'SMTP port', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(26, 'smtp_username', '', 'mail', 'text', 'SMTP username', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(27, 'smtp_password', '', 'mail', 'password', 'SMTP password', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(28, 'smtp_encryption', 'tls', 'mail', 'select', 'SMTP encryption', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(29, 'mail_from_address', 'creativebrightstechnology@gmail.com', 'mail', 'email', 'From address', '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(30, 'mail_from_name', 'Creative Brights Technology', 'mail', 'text', 'From name', '2026-12-05 09:46:40', '2026-12-05 09:46:40');

-- --------------------------------------------------------

--
-- Table structure for table `social_links`
--

DROP TABLE IF EXISTS `social_links`;
CREATE TABLE IF NOT EXISTS `social_links` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `platform` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bi-link-45deg',
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_links`
--

INSERT INTO `social_links` (`id`, `platform`, `url`, `icon`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Facebook', 'https://www.facebook.com/creativebrightstechnology', 'bi-facebook', 1, 1, '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(2, 'LinkedIn', 'https://www.linkedin.com/company/creative-creative-brights-technology', 'bi-linkedin', 2, 1, '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(3, 'Instagram', 'https://www.instagram.com/creativebrightstechnology', 'bi-instagram', 3, 1, '2026-12-05 09:46:40', '2026-12-05 09:46:40'),
(4, 'GitHub', 'https://github.com/siammahfuz', 'bi-github', 4, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41');

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

DROP TABLE IF EXISTS `team_members`;
CREATE TABLE IF NOT EXISTS `team_members` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `linkedin_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `twitter_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `facebook_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `github_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_leadership` tinyint(1) NOT NULL DEFAULT '0',
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `team_members_slug_unique` (`slug`),
  KEY `team_members_is_leadership_index` (`is_leadership`),
  KEY `team_members_is_published_index` (`is_published`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `team_members`
--

INSERT INTO `team_members` (`id`, `name`, `slug`, `position`, `bio`, `photo`, `email`, `linkedin_url`, `twitter_url`, `facebook_url`, `github_url`, `is_leadership`, `is_published`, `sort_order`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Md Mahfuzur Rahman Siam', 'md-mahfuzur-rahman-siam', 'Founder, Managing Director & Chief Executive Officer', 'Leads Creative Brights Technology with responsibility for company strategy, client partnerships and the delivery of software products that create measurable business value. Works closely with clients to turn ambitious ideas into practical, well-engineered digital solutions.', 'assets/images/team/md-mahfuzur-rahman-siam.jpg', 'ksiam3409@gmail.com', 'https://www.linkedin.com/company/creative-creative-brights-technology', NULL, NULL, 'https://github.com/siammahfuz', 1, 1, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(2, 'Md Manowar Hossain', 'md-manowar-hossain', 'Director', 'Supports organisational governance and strategic direction, helping the company maintain accountable growth and strong client relationships.', NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(3, 'Most Ferdousi Begum', 'most-ferdousi-begum', 'Director', 'Contributes to company leadership and operational oversight, with a focus on sustainable delivery and organisational development.', NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 3, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(4, 'Kanto Bhattacharya', 'kanto-bhattacharya', 'Co-Founder, Web Developer', 'Works across web application development and technical delivery, translating product requirements into reliable, maintainable software.', NULL, NULL, NULL, NULL, NULL, NULL, 1, 1, 4, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(5, 'Mr. Tanbir Rahman Shovon', 'mr-tanbir-rahman-shovon', 'UI/UX Designer and Marketing Strategist', 'Connects interface design with marketing strategy so that digital products are not only usable but positioned to reach and convert the right audience.', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 5, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(6, 'Md Kabir Hassan', 'md-kabir-hassan', 'App & Web Developer', 'Builds web and mobile application features, with a focus on dependable implementation and responsive user experiences.', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 6, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(7, 'Hasanur Rahman Kabir', 'hasanur-rahman-kabir', 'App & Web Designer', 'Designs application interfaces and visual systems that keep complex products clear, consistent and pleasant to use.', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 7, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(8, 'Mostafizur Rahman', 'mostafizur-rahman', 'UI/UX Designer and Marketing Strategist', 'Combines user experience design with digital marketing thinking to help products communicate clearly and perform across channels.', NULL, NULL, NULL, NULL, NULL, NULL, 0, 1, 8, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

DROP TABLE IF EXISTS `testimonials`;
CREATE TABLE IF NOT EXISTS `testimonials` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `client_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `client_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `company` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quote` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rating` tinyint UNSIGNED NOT NULL DEFAULT '5',
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `testimonials_is_featured_index` (`is_featured`),
  KEY `testimonials_is_published_index` (`is_published`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `testimonials`
--

INSERT INTO `testimonials` (`id`, `client_name`, `client_title`, `company`, `quote`, `photo`, `rating`, `is_featured`, `is_published`, `sort_order`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'James Carter', 'CEO', 'TechNova Solutions', 'Creative Brights Technology delivered an exceptional digital solution for our company. Their professionalism and attention to detail truly stand out.', NULL, 5, 1, 1, 1, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(2, 'Sophia Williams', 'Managing Director', 'BrightWave Media', 'We saw significant improvement in our online presence after working with them. Their SEO and marketing strategy is highly effective.', NULL, 5, 1, 1, 2, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(3, 'Daniel Roberts', 'CEO', 'NextGen Innovations', 'Their CRM system streamlined our entire workflow. The team is skilled, responsive, and very easy to work with.', NULL, 5, 1, 1, 3, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(4, 'Emma Johnson', 'Founder', 'PixelCraft Studio', 'Amazing UI/UX design quality. Our customers love the new interface and engagement has increased significantly.', NULL, 5, 1, 1, 4, '2026-12-05 09:46:41', '2026-12-05 09:46:41', NULL),
(5, 'Michael Brown', 'CTO', 'CloudSync Global', 'Highly recommended for any business looking for scalable digital solutions. Their support and delivery are top-notch.', NULL, 5, 1, 1, 5, '2026-12-05 09:46:42', '2026-12-05 09:46:42', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `job_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `phone`, `job_title`, `avatar`, `is_active`, `last_login_at`, `remember_token`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Mahfuzur Rahman Siam', 'admin@creativebrightstechnology.com', '2026-12-05 09:46:39', '$2y$12$OGSW2TXo3/huIAH3vGmY.OyLPVzX10dBtReXKIlxIv5XAXJL8X3pC', '+8801308806509', 'Founder, Managing Director & CEO', NULL, 1, '2026-12-05 10:24:34', NULL, '2026-12-05 09:46:39', '2026-12-05 10:24:34', NULL),
(2, 'Content Editor', 'editor@creativebrightstechnology.com', '2026-12-05 09:46:40', '$2y$12$X6wD82FkEd9vLYUEzLtjdOSzR8J0yT/12swDXcloFbqop8s0dqoVu', NULL, 'Content Manager', NULL, 1, NULL, NULL, '2026-12-05 09:46:40', '2026-12-05 09:46:40', NULL);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD CONSTRAINT `blog_posts_blog_category_id_foreign` FOREIGN KEY (`blog_category_id`) REFERENCES `blog_categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `blog_posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `media`
--
ALTER TABLE `media`
  ADD CONSTRAINT `media_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `menu_items_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `menu_items` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `permission_role`
--
ALTER TABLE `permission_role`
  ADD CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `projects`
--
ALTER TABLE `projects`
  ADD CONSTRAINT `projects_project_category_id_foreign` FOREIGN KEY (`project_category_id`) REFERENCES `project_categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `project_images`
--
ALTER TABLE `project_images`
  ADD CONSTRAINT `project_images_project_id_foreign` FOREIGN KEY (`project_id`) REFERENCES `projects` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_user`
--
ALTER TABLE `role_user`
  ADD CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
