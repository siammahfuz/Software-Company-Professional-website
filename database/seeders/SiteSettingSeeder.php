<?php

namespace Database\Seeders;

use App\Models\SiteSetting;
use App\Models\SocialLink;
use Illuminate\Database\Seeder;

class SiteSettingSeeder extends Seeder
{
    public function run(): void
    {
        $settings = [
            // Identity
            ['company_name', 'Creative Brights Technology', 'general', 'text', 'Company name'],
            ['company_tagline', 'Engineering Digital Excellence. Building the Future.', 'general', 'text', 'Tagline'],
            ['company_email', 'creativebrightstechnology@gmail.com', 'general', 'email', 'Company email'],
            ['company_phone', '+8801339908739', 'general', 'text', 'Primary phone'],
            ['company_phone_secondary', '+8801308806509', 'general', 'text', 'Secondary phone'],
            ['company_address', 'Dhanmondi, Dhaka, Bangladesh', 'general', 'text', 'Office address'],
            ['company_hours', 'Sunday – Thursday, 9:00 AM – 6:00 PM (GMT+6)', 'general', 'text', 'Business hours'],
            ['ceo_email', 'ksiam3409@gmail.com', 'general', 'text', 'CEO email'],
            ['ceo_phone', '+8801308806509', 'general', 'text', 'CEO phone'],
            ['whatsapp_number', '8801339908739', 'general', 'text', 'WhatsApp business number'],
            ['notification_email', 'creativebrightstechnology@gmail.com', 'general', 'text', 'Where inquiry alerts are sent'],
            ['footer_about', 'Creative Brights Technology is an international software development and digital solutions company. We help ambitious organisations design, build and scale digital products that create measurable business value.', 'general', 'textarea', 'Footer description'],
            ['footer_copyright', '© '.date('Y').' Creative Brights Technology. All rights reserved.', 'general', 'text', 'Footer copyright'],

            // Brand assets
            ['logo', 'assets/images/brand/logo-mark.png', 'branding', 'text', 'Primary logo'],
            ['logo_light', 'assets/images/brand/logo-mark.png', 'branding', 'text', 'Light logo'],
            ['favicon', 'assets/images/brand/favicon-32.png', 'branding', 'text', 'Favicon'],
            ['og_image', 'assets/images/brand/og-cover.jpg', 'branding', 'text', 'Default social share image'],

            // SEO
            ['seo_title_suffix', 'Creative Brights Technology', 'seo', 'text', 'Default title suffix'],
            ['seo_description', 'Creative Brights Technology builds custom software, web applications, e-commerce platforms, CRM, ERP and digital experiences for businesses across the US, UK, Australia, Canada, Europe and Bangladesh.', 'seo', 'textarea', 'Default meta description'],
            ['seo_keywords', 'software development company, Laravel development, custom web application, e-commerce development, CRM development, ERP development, UI UX design, SEO services, Bangladesh software company', 'seo', 'textarea', 'Default meta keywords'],
            ['google_analytics_id', '', 'seo', 'text', 'Google Analytics measurement ID'],
            ['google_search_console', '', 'seo', 'text', 'Search Console verification code'],

            // Mail
            ['mail_mailer', 'log', 'mail', 'select', 'Mail transport'],
            ['smtp_host', 'smtp.gmail.com', 'mail', 'text', 'SMTP host'],
            ['smtp_port', '587', 'mail', 'text', 'SMTP port'],
            ['smtp_username', '', 'mail', 'text', 'SMTP username'],
            ['smtp_password', '', 'mail', 'password', 'SMTP password'],
            ['smtp_encryption', 'tls', 'mail', 'select', 'SMTP encryption'],
            ['mail_from_address', 'creativebrightstechnology@gmail.com', 'mail', 'email', 'From address'],
            ['mail_from_name', 'Creative Brights Technology', 'mail', 'text', 'From name'],
        ];

        foreach ($settings as [$key, $value, $group, $type, $label]) {
            SiteSetting::updateOrCreate(
                ['key' => $key],
                compact('value', 'group', 'type', 'label')
            );
        }

        $socials = [
            ['Facebook', 'https://www.facebook.com/creativebrightstechnology', 'bi-facebook', 1],
            ['LinkedIn', 'https://www.linkedin.com/company/creative-creative-brights-technology', 'bi-linkedin', 2],
            ['Instagram', 'https://www.instagram.com/creativebrightstechnology', 'bi-instagram', 3],
            ['GitHub', 'https://github.com/siammahfuz', 'bi-github', 4],
        ];

        foreach ($socials as [$platform, $url, $icon, $order]) {
            SocialLink::updateOrCreate(
                ['platform' => $platform],
                ['url' => $url, 'icon' => $icon, 'sort_order' => $order, 'is_active' => true]
            );
        }
    }
}
