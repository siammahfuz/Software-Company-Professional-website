<?php

namespace Database\Seeders;

use App\Models\Page;
use Illuminate\Database\Seeder;

class PageSeeder extends Seeder
{
    public function run(): void
    {
        $privacy = '<p>Creative Brights Technology (“we”, “us” or “our”) respects your privacy. This policy explains what information we collect through this website, why we collect it and how we protect it.</p>
<h2>1. Information we collect</h2>
<p>We collect information you voluntarily provide through our contact forms, newsletter subscription and project inquiry forms. This may include your name, email address, telephone number, company name, service interest, budget range, preferred contact method and the details of your message.</p>
<p>We also collect limited technical information automatically, such as browser type, device type, approximate location derived from IP address, referring pages and pages visited. This information helps us understand how the website is used and improve its performance.</p>
<h2>2. How we use information</h2>
<ul><li>To respond to inquiries and provide requested information or proposals.</li><li>To deliver services and manage our working relationship with clients.</li><li>To send newsletters and updates where you have opted in.</li><li>To improve website performance, security and user experience.</li><li>To comply with legal and accounting obligations.</li></ul>
<h2>3. Lawful basis</h2>
<p>Where applicable, we process personal data on the basis of your consent, our legitimate interest in operating and improving our business, the performance of a contract, or compliance with a legal obligation.</p>
<h2>4. Sharing information</h2>
<p>We do not sell personal information. We may share information with trusted service providers who help us operate the website and deliver services — for example hosting, email delivery and analytics providers — under appropriate confidentiality and data-processing arrangements. We may also disclose information where required by law.</p>
<h2>5. Data retention</h2>
<p>Inquiry records are retained only as long as necessary for the purpose they were collected, for an ongoing business relationship, or to meet legal and accounting requirements. Newsletter records are retained until you unsubscribe or request deletion.</p>
<h2>6. Your rights</h2>
<p>Depending on your location, you may have the right to access, correct, delete, restrict or object to the processing of your personal information, and to request a portable copy. To exercise these rights, contact us at creativebrightstechnology@gmail.com.</p>
<h2>7. Security</h2>
<p>We use administrative and technical safeguards including encrypted connections, access controls, password hashing and regular software updates. No online transmission is completely secure, but we work to protect your information appropriately.</p>
<h2>8. International transfers</h2>
<p>We may use service providers located outside your country. Where this occurs, we take reasonable steps to ensure appropriate safeguards are in place.</p>
<h2>9. Children</h2>
<p>Our services are intended for businesses and professional users. We do not knowingly collect personal information from children.</p>
<h2>10. Changes to this policy</h2>
<p>We may update this policy from time to time. The revised version will be published on this page with an updated effective date.</p>
<h2>11. Contact</h2>
<p>Questions about this policy can be sent to creativebrightstechnology@gmail.com or by post to Dhanmondi, Dhaka, Bangladesh.</p>';

        $terms = '<p>These Terms and Conditions govern your use of the Creative Brights Technology website and the information, materials and services made available through it. By using this website, you agree to these terms.</p>
<h2>1. About us</h2>
<p>Creative Brights Technology is a software development and digital solutions company based in Dhanmondi, Dhaka, Bangladesh. You can contact us at creativebrightstechnology@gmail.com.</p>
<h2>2. Website use</h2>
<p>You may use this website for lawful purposes connected with evaluating or engaging our services. You must not attempt to gain unauthorised access to the website, interfere with its operation, introduce malicious code, scrape content at scale or use it in a way that infringes the rights of others.</p>
<h2>3. Intellectual property</h2>
<p>Unless otherwise stated, the content, design, graphics, code and branding on this website are owned by or licensed to Creative Brights Technology. You may not reproduce, distribute or create derivative works without written permission. Client project information is presented for portfolio purposes and remains subject to the relevant client agreements.</p>
<h2>4. Service engagements</h2>
<p>Information on this website is for general marketing purposes and does not constitute a binding offer. Any engagement for services is governed by a separate written proposal, statement of work or contract, which will prevail over general website content.</p>
<h2>5. Proposals and pricing</h2>
<p>Indicative pricing, timelines or budget ranges shown on the website are not commitments. Final scope, pricing and delivery dates are confirmed in a written proposal after discovery.</p>
<h2>6. Third-party links</h2>
<p>This website may contain links to third-party sites. We do not control those sites and are not responsible for their content, availability or privacy practices.</p>
<h2>7. Disclaimer</h2>
<p>We aim to keep website content accurate and current, but we make no warranty that it is complete, error-free or suitable for any particular purpose. To the extent permitted by law, we disclaim liability for indirect or consequential loss arising from use of this website.</p>
<h2>8. Limitation of liability</h2>
<p>Nothing in these terms limits liability that cannot be limited by law. Subject to that, our total liability arising from use of this website will not exceed the amount paid by you for the specific service giving rise to the claim.</p>
<h2>9. Privacy</h2>
<p>Our collection and use of personal information is described in our Privacy Policy and Cookie Policy.</p>
<h2>10. Governing law</h2>
<p>These terms are governed by the laws of Bangladesh. Any dispute will be subject to the jurisdiction of the courts of Dhaka, Bangladesh, unless a separate written agreement provides otherwise.</p>
<h2>11. Changes</h2>
<p>We may revise these terms from time to time. Continued use of the website after changes are published constitutes acceptance of the revised terms.</p>';

        $cookies = '<p>This Cookie Policy explains how Creative Brights Technology uses cookies and similar technologies on this website.</p>
<h2>1. What are cookies?</h2>
<p>Cookies are small text files stored on your device when you visit a website. They help the website remember your actions and preferences over time, keep secure sessions working and provide anonymised usage information.</p>
<h2>2. Cookies we use</h2>
<ul><li><strong>Essential cookies:</strong> required for the website to function securely, including session management and CSRF protection. These cannot be disabled through this website.</li><li><strong>Analytics cookies:</strong> used, where enabled, to understand how visitors use the site so we can improve content and performance. These are only set when an analytics service has been configured.</li><li><strong>Preference cookies:</strong> may remember choices such as dismissed notices or interface preferences.</li></ul>
<h2>3. Managing cookies</h2>
<p>You can control or delete cookies through your browser settings. Blocking essential cookies may prevent parts of the website from working properly. To opt out of analytics collection, use the browser controls or any consent mechanism provided on the site.</p>
<h2>4. Third-party services</h2>
<p>If we enable third-party analytics, embedded video or social media features, those providers may set their own cookies. Their use of information is governed by their respective privacy policies.</p>
<h2>5. Changes to this policy</h2>
<p>We may update this Cookie Policy when our use of cookies changes. The updated version will be posted on this page.</p>
<h2>6. Contact</h2>
<p>For questions about this policy, contact us at creativebrightstechnology@gmail.com.</p>';

        $pages = [
            ['Privacy Policy', 'privacy-policy', $privacy, 'How Creative Brights Technology collects, uses and protects your personal information.'],
            ['Terms and Conditions', 'terms-and-conditions', $terms, 'The terms that govern use of the Creative Brights Technology website and services.'],
            ['Cookie Policy', 'cookie-policy', $cookies, 'How Creative Brights Technology uses cookies and how you can manage them.'],
        ];

        foreach ($pages as [$title, $slug, $content, $meta]) {
            Page::updateOrCreate(
                ['slug' => $slug],
                [
                    'title' => $title,
                    'content' => $content,
                    'meta_title' => $title,
                    'meta_description' => $meta,
                    'is_published' => true,
                    'show_in_footer' => true,
                ]
            );
        }
    }
}
