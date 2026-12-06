<<<<<<< HEAD
# Creative Brights Technology - Corporate Website & CMS

A complete Laravel 12 corporate website and administration system for **Creative Brights Technology**, built for WAMP on Windows with MySQL.

The public site presents the company, its 16 services, portfolio, team, process, FAQs and insights. The `/admin` area provides a role-based CMS for every content type, the contact inbox, newsletter subscribers, site settings, users and roles.

- **Framework:** Laravel 12.75.0
- **PHP:** 8.2.26 (PHP 8.2+ required)
- **Database:** MySQL 8/9 (`utf8mb4`, InnoDB)
- **Frontend:** Blade, Bootstrap 5.3.8, Bootstrap Icons 1.13.1, custom CSS/JS
- **Asset pipeline:** direct files in `public/assets` - no Vite or npm build required
- **Tests:** PHPUnit / Laravel feature tests

---

## 1. Local URLs

When served with `php artisan serve`:

| Area | URL |
| --- | --- |
| Public website | http://127.0.0.1:8000 |
| Administration | http://127.0.0.1:8000/admin |
| Admin login | http://127.0.0.1:8000/admin/login |

When served through a WAMP virtual host, replace the host with your configured domain, for example `http://creativebrights.test`.

### Seeded administrator accounts

| Role | Email | Password |
| --- | --- | --- |
| Super Administrator | `admin@creativebrightstechnology.com` | `Admin@12345` |
| Editor | `editor@creativebrightstechnology.com` | `Editor@12345` |

> Change both passwords immediately after handover. The editor account can manage content but cannot access settings, users, roles, messages, subscribers or the activity log.

---

## 2. What is included

### Public website

- Home, About, Process, Team, FAQ, Services index, Portfolio, Blog, Contact
- 16 individual service pages with features, technologies, process and FAQs
- Portfolio with category filters, technology filters and search
- Project detail pages with gallery, technologies and GitHub links
- Blog index with search and category filtering, article pages with reading time, related posts and social sharing
- Legal pages: Privacy Policy, Terms & Conditions, Cookie Policy
- Newsletter subscription and token-based unsubscribe
- Custom 404 page
- WhatsApp floating button driven by a setting
- Contact form with validation, consent, honeypot and rate limiting
- Responsive layout, mobile navigation, accessible focus states and reduced-motion support

### Administration (`/admin`)

- Dashboard with content counts, recent inquiries, recent activity and quick actions
- Full CRUD for services, projects, project categories, team members, testimonials, FAQs, blog posts, blog categories and CMS pages
- Project gallery image management and media library
- Contact inbox with status workflow (`new`, `read`, `replied`, `archived`), search, status filters, detail view, delete and CSV export
- Newsletter subscriber list, search, delete and CSV export
- Settings groups: General, Branding, SEO, Mail/SMTP and Social links
- User management with role assignment, active/inactive status and password reset
- Role and permission management
- Activity log for administrative actions
- Profile editing with optional password change
- Responsive sidebar, topbar, tables, filters and forms

### SEO

- Dynamic page titles, meta descriptions, canonical URLs, Open Graph and Twitter Card tags
- Organization, BreadcrumbList, Service, BlogPosting, FAQPage and CreativeWork schema
- `sitemap.xml` built from published content
- Dynamic `robots.txt` pointing at the sitemap and excluding `/admin` and `/login`
- `noindex, nofollow` on error pages
- Optional Google Analytics 4 tag and Search Console verification from Settings
- Descriptive image alt text and lazy loading on content images
- Clean, human-readable slugs

### Security

- CSRF protection on all state-changing requests
- Server-side validation for every form
- Hashed passwords (`hashed` cast)
- Session-based admin authentication with inactive-account termination
- Role-based access control via permissions and Gate checks
- No public registration route
- Login throttling (`5` attempts per minute), contact throttling (`6` per minute) and newsletter throttling (`10` per minute)
- Contact form honeypot
- Server-side HTML sanitisation for all administrator rich text; `<script>`, `<style>`, `<iframe>`, inline event handlers and `javascript:` URLs are stripped before rendering
- Upload validation: JPG, PNG, WebP and GIF only (SVG deliberately blocked to avoid stored XSS), max 4 MB
- Uploaded files stored on the `public` disk below `storage/app/public`, not in executable public paths
- Soft deletes on content records where recovery matters
- Activity logging for sensitive admin actions

---

## 3. Requirements

- Windows with WAMP (Apache + PHP 8.2+ + MySQL)
- PHP extensions: `pdo_mysql`, `mbstring`, `openssl`, `fileinfo`, `ctype`, `json`, `tokenizer`, `xml`, `curl`
- Composer 2
- MySQL 8 or 9
- Apache `mod_rewrite` enabled and `AllowOverride All` for the project directory

Check PHP from a terminal:

```powershell
php -v
php -m
composer --version
```

If `php` is not on your PATH, use the full WAMP path, for example:

```powershell
C:\wamp64\bin\php\php8.2.26\php.exe artisan --version
```

---

## 4. Installation

The project is already installed in this environment. These steps reproduce it from a clean copy.

### 4.1 Place the project

Keep the project at `F:\Creative Brights New Website`, or copy it into your WAMP web root, for example `C:\wamp64\www\creative-brights`.

### 4.2 Install PHP dependencies

```powershell
composer install
```

### 4.3 Create the environment file

```powershell
copy .env.example .env
php artisan key:generate
```

Edit `.env`:

```dotenv
APP_NAME="Creative Brights Technology"
APP_ENV=local
APP_DEBUG=true
APP_URL=http://localhost:8000

DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=creative_brights
DB_USERNAME=root
DB_PASSWORD=
DB_ENGINE=InnoDB

FILESYSTEM_DISK=public
SESSION_DRIVER=database
CACHE_STORE=database
QUEUE_CONNECTION=database

MAIL_MAILER=log
MAIL_FROM_ADDRESS="creativebrightstechnology@gmail.com"
MAIL_FROM_NAME="${APP_NAME}"
```

`DB_ENGINE=InnoDB` is required. The migrations define foreign keys, and MySQL installations that default to MyISAM will fail without it.

### 4.4 Create the database

In phpMyAdmin or MySQL:

```sql
CREATE DATABASE creative_brights
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
```

Then run migrations and seeders:

```powershell
php artisan migrate:fresh --seed
```

If you are updating an existing installation and want to keep data, run only:

```powershell
php artisan migrate
```

### 4.5 Create the public storage link

```powershell
php artisan storage:link
```

On Windows this creates a junction from `public/storage` to `storage/app/public`. Uploaded images will not display without it.

### 4.6 Clear caches after configuration changes

```powershell
php artisan config:clear
php artisan route:clear
php artisan view:clear
```

### 4.7 Run the site

Development server:

```powershell
php artisan serve
```

Then open `http://127.0.0.1:8000`.

---

## 5. Running under WAMP/Apache

The document root must point to the **`public`** directory, never the project root.

### Option A: Apache virtual host (recommended)

1. Enable `mod_rewrite` in WAMP.
2. Add a hosts entry as Administrator:

   ```text
   127.0.0.1    creativebrights.test
   ```

   File: `C:\Windows\System32\drivers\etc\hosts`

3. Add a virtual host in `C:\wamp64\bin\apache\apache2.4.x\conf\extra\httpd-vhosts.conf`:

   ```apache
   <VirtualHost *:80>
       ServerName creativebrights.test
       DocumentRoot "F:/Creative Brights New Website/public"

       <Directory "F:/Creative Brights New Website/public">
           Options FollowSymLinks
           AllowOverride All
           Require all granted
       </Directory>

       ErrorLog "logs/creativebrights-error.log"
       CustomLog "logs/creativebrights-access.log" combined
   </VirtualHost>
   ```

4. Restart Apache.
5. Set `APP_URL=http://creativebrights.test` in `.env`, then:

   ```powershell
   php artisan config:clear
   ```

### Option B: Subdirectory URL

If the project is inside `C:\wamp64\www\creative-brights`, the public site is available at:

```text
http://localhost/creative-brights/public
```

and the admin at:

```text
http://localhost/creative-brights/public/admin
```

A virtual host is preferable because asset and canonical URLs are cleaner.

---

## 6. Seeded content

The `DatabaseSeeder` loads:

- 4 roles and 14 permissions
- 2 administrator accounts
- Site settings and social links
- Header and footer menu records
- 16 services with features, technologies and service FAQs
- 7 projects, project categories and gallery previews
- 8 team members
- 5 testimonials
- 12 FAQs
- 6 blog posts and blog categories
- Privacy, Terms and Cookie pages
- Sample contact inquiries and newsletter subscribers for admin testing

To reseed without dropping tables:

```powershell
php artisan db:seed
```

To rebuild the development database from scratch:

```powershell
php artisan migrate:fresh --seed
```

> `migrate:fresh` deletes all data. Never run it against production.

---

## 7. Admin guide

### Dashboard

Shows published and draft content counts, unread inquiries, subscribers, recent messages, recent activity and quick links.

### Content

- **Services:** title, icon, colour, tagline, excerpt, rich description, challenges, solutions, features, technologies, FAQs, featured flag, publish state, sort order, featured image and SEO fields.
- **Projects:** category, client name, summary, description, technologies, features, GitHub/live URLs, completion date, featured and publish flags, featured image, gallery uploads and SEO fields.
- **Team:** name, position, bio, contact/social links, leadership flag, photo, publish state and sort order.
- **Testimonials:** client name, title, company, quote, rating, featured and publish flags.
- **FAQs:** category, question, answer, publish state and sort order.
- **Blog:** category, author, title, excerpt, body, featured image, status (`draft`/`published`), publish date, featured flag and SEO fields.
- **Pages:** title, slug, body, publish state, footer visibility and SEO fields.
- **Media:** upload JPG/PNG/WebP/GIF up to 4 MB, copy public URLs, delete files.

Long lists can be searched and filtered. Slugs are generated automatically when left blank.

Long-form fields (service and project descriptions, blog bodies and CMS pages) use a built-in lightweight rich text editor with bold, italic, underline, headings, lists, blockquotes and links. Content is sanitised on output, so unsafe markup cannot be stored as an XSS vector.

### Inquiries

Open **Messages** to review contact submissions. Status values can be set to new, read, replied or archived. Export the current inbox to CSV from the toolbar.

### Newsletter

Open **Newsletter** to search subscribers, remove addresses and export the list to CSV.

### Settings

- **General:** company name, tagline, email, phones, address, business hours, WhatsApp number, notification email and footer copy.
- **Branding:** logo, light logo, favicon and default social share image paths.
- **SEO:** title suffix, default description, keywords, Google Analytics 4 measurement ID and Search Console verification code.
- **Mail:** mailer, SMTP host, port, username, password, encryption, from address and from name.
- **Social:** add, edit, deactivate or delete social links.

Leaving the SMTP password blank while saving keeps the existing password unchanged.

### Users and roles

Users can hold multiple roles. Permissions are grouped as content, communication and system. The super administrator bypasses permission checks. The last super administrator cannot be deleted, and users cannot delete their own account.

---

## 8. Mail and SMTP

The default `MAIL_MAILER=log` writes emails to `storage/logs/laravel.log`, which is safe for local testing.

To send real mail:

1. Open **Admin -> Settings -> Mail**.
2. Set **Mail transport** to `smtp`.
3. Enter host, port, username, password and encryption.
4. Save.

Gmail example:

```text
Mail transport: smtp
SMTP host:      smtp.gmail.com
SMTP port:      587
Encryption:     tls
Username:       your-address@gmail.com
Password:       Gmail App Password (not your normal password)
From address:   your-address@gmail.com
```

The contact form sends:

- An admin notification to the **notification email** setting
- A confirmation email to the visitor

If mail fails, the inquiry is still stored in the database; the visitor sees a successful submission message. Check `storage/logs/laravel.log` and the outbound SMTP credentials.

After changing `.env` mail values, run `php artisan config:clear`.

---

## 9. WhatsApp and social links

- **WhatsApp:** set `whatsapp_number` under Settings -> General. Use digits with country code and no `+`, spaces or dashes, for example `8801339908739`.
- **Social links:** manage them under Settings -> Social. They feed the footer and the Organization `sameAs` schema.

---

## 10. Automated tests

The test suite uses a separate MySQL database so it never touches development or production data.

### Create the test database once

```sql
CREATE DATABASE creative_brights_test
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
```

`phpunit.xml` already overrides:

```xml
<env name="DB_CONNECTION" value="mysql"/>
<env name="DB_DATABASE" value="creative_brights_test"/>
<env name="DB_ENGINE" value="InnoDB"/>
<env name="MAIL_MAILER" value="array"/>
```

Run the suite:

```powershell
php artisan test
```

Coverage includes:

- Public pages, service/project/blog detail pages, 404, sitemap and robots
- Contact form validation, storage, consent and honeypot
- Newsletter subscribe and unsubscribe
- Admin login, inactive accounts and guest redirects
- Every admin screen rendering
- Service, project, blog, page, team, testimonial, FAQ, user and role CRUD
- Media upload validation, storage and deletion
- Settings updates, message status changes and CSV exports
- Editor-role authorization boundaries

Expected result in this build: **42 tests, 191 assertions, all passing**.

> Tests use `RefreshDatabase`, which drops and recreates tables in the configured test database. Never point `DB_DATABASE` in `phpunit.xml` at a live database.

---

## 11. Project structure

```text
app/
  Http/Controllers/Site/       Public controllers
  Http/Controllers/Admin/      Admin controllers
  Http/Middleware/             Admin auth and active-user checks
  Mail/                        Inquiry notification and confirmation mail
  Models/                      Eloquent models
  Support/helpers.php          setting(), company_*(), media_url(), seo_title()
  Support/MailConfig.php       Runtime SMTP configuration from settings

database/
  migrations/                  Schema
  seeders/                     Roles, content, settings and demo leads
  factories/                   Model factories for tests

public/
  assets/css/site.css          Public design system
  assets/css/admin.css         Admin design system
  assets/js/site.js            Public interactions
  assets/js/admin.js           Admin interactions
  assets/images/               Brand, project, blog and team images
  assets/vendor/               Bootstrap and Bootstrap Icons

resources/views/
  layouts/app.blade.php        Public layout
  layouts/admin.blade.php      Admin layout
  partials/                    Header, footer, SEO, cards
  home.blade.php               Home page
  services/ projects/ blog/    Public content pages
  pages/ newsletter/ errors/   CMS, unsubscribe and error pages
  admin/                       All admin screens
  emails/                      Mail templates

routes/
  web.php                      Public routes and admin include
  admin.php                    Admin routes, middleware and permissions

tests/Feature/                 Public, contact, auth, screens, CRUD, authorization
```

---

## 12. Content review before launch

The site uses real company information from the public Creative Brights Technology website, but several items require the company's confirmation.

- **Testimonials:** the five seeded testimonials (James Carter, Sophia Williams, Daniel Roberts, Emma Johnson and Michael Brown) were imported from the public company website. Confirm the company has permission to publish them and that the wording is current. This is also noted in `database/seeders/TestimonialSeeder.php`.
- **Project links:** the public site does not publish live project URLs. `live_url` is intentionally left empty; only GitHub links that exist on the public site are used. Add live URLs only when the company supplies them.
- **Team details:** names and roles come from the public site. Verify titles, photos and social links before launch.
- **Statistics:** service, project and team counts are calculated from published content. The six client markets reflect the markets named in the company's public copy.
- **Awards, certifications and client logos:** none were invented. Add them only with verified source material.
- **Brand assets:** the primary logo mark, favicons and 1200×630 social share image were generated from the company logo supplied from the Google Business profile (259×284 source). For print or large-format use, replace it with a higher-resolution PNG or vector via **Settings → Branding** and regenerate the favicons if needed.
- **Legal pages:** Privacy, Terms and Cookie content are practical templates. Have them reviewed for the company's jurisdiction and actual data practices.
- **Placeholders to complete in admin:**
  - Google Analytics 4 measurement ID
  - Google Search Console verification code
  - SMTP username/password and confirmed sender address
  - Notification email recipient
  - Social profile URLs
  - Team photos for members other than the founder, if available
  - Live project URLs, if available

Remove the seeded sample inquiries and subscribers from the admin area before launch if they are not wanted.

---

## 13. Troubleshooting

| Problem | Fix |
| --- | --- |
| `could not find driver` | Enable `pdo_mysql` and `mysqli` in WAMP PHP extensions, then restart Apache. |
| Foreign key error during migration | Set `DB_ENGINE=InnoDB` in `.env`, run `php artisan config:clear`, then `php artisan migrate:fresh --seed`. |
| `Specified key was too long` | Confirm MySQL uses `utf8mb4` and InnoDB. The shipped migrations use compatible index lengths. |
| CSS/JS missing | Confirm the site is served from `public`, not the project root. Check `APP_URL` and run `php artisan config:clear`. |
| Uploaded images return 404 | Run `php artisan storage:link` and confirm `public/storage` exists as a junction/symlink. |
| 404 on every page except `/` | Enable `mod_rewrite` and set `AllowOverride All` on the project directory. |
| 403 in admin after login | The account is inactive or its role lacks the required permission. Sign in as a super administrator and check Users/Roles. |
| 419 Page Expired | The session table/driver is misconfigured. Confirm `SESSION_DRIVER=database`, run migrations, clear browser cookies. |
| Mail not delivered | Check Settings -> Mail and `.env`. With `MAIL_MAILER=log`, messages go to `storage/logs/laravel.log`. Gmail requires an App Password. |
| Changes to `.env` have no effect | Run `php artisan config:clear`. If config was cached, run `php artisan config:cache` again after clearing. |
| Blade changes not visible | Run `php artisan view:clear`. |
| Tests dropped the wrong database | Fix `DB_DATABASE` in `phpunit.xml`; it must be `creative_brights_test`. |
| `php` is not recognized | Use the full WAMP PHP path or add `C:\wamp64\bin\php\php8.2.26` to PATH. |
| WAMP shows "Forbidden" | The vhost `Directory` block needs `Require all granted` and the correct `DocumentRoot`. |
| Emoji or special characters fail | Keep database/table collation `utf8mb4_unicode_ci` and `DB_CHARSET=utf8mb4`. |

---

## 14. Going live checklist

1. Set `APP_ENV=production`, `APP_DEBUG=false` and the real HTTPS `APP_URL`.
2. Create a dedicated MySQL user with least privilege; do not ship `root` with a blank password.
3. Change both seeded passwords and remove unused accounts.
4. Configure real SMTP credentials and send a test inquiry.
5. Confirm the notification email, WhatsApp number and social URLs.
6. Review testimonials, team data, project links and legal pages.
7. Remove sample inquiries/subscribers.
8. Add Google Analytics and Search Console values if required.
9. Run `php artisan migrate --force` on first deployment only.
10. Run `php artisan storage:link` and verify uploads.
11. Warm caches:
    ```powershell
    php artisan config:cache
    php artisan route:cache
    php artisan view:cache
    ```
12. Confirm `https://your-domain/sitemap.xml` and `/robots.txt` are reachable.
13. Block direct access to `.env`, `storage/logs` and the project root.
14. Set up database and upload backups.
15. Re-run `php artisan test` against the test database before deployment.

---

## 15. Notes for maintainers

- Public CSS and JS are loaded directly from `public/assets`. There is no Vite build step in production; `package.json` is retained only as an optional asset source.
- Add new public single-segment routes **before** the `/{slug}` fallback in `routes/web.php`, otherwise the CMS fallback will capture them.
- Admin routes use `can:<permission>` middleware. Any new permission slug must also be added to `RolePermissionSeeder`.
- `media_url()` resolves absolute URLs, `assets/...` paths and storage paths. Use it rather than hard-coding `storage/`.
- `SiteSetting` values are cached forever and flushed whenever settings are updated.
- The contact form field named `website` is a honeypot and must remain empty.
- Uploads intentionally reject SVG. If SVG support is ever required, sanitise files before serving them.
=======
# Creative Brights Technology – Professional Software Company Website

A modern, responsive, and professional software company website developed for **Creative Brights Technology**. The platform showcases company services, expertise, portfolio, projects, and business information with an attractive UI and user-friendly experience.

## 🚀 Features

- Modern and Professional Homepage
- Responsive Design (Desktop, Tablet & Mobile)
- About Us & Company Profile
- Software Development Services
- Website & Web Application Development
- Laravel & Vue.js Solutions
- Mobile Application Development
- UI/UX Design Services
- eCommerce Development
- SEO & Digital Marketing
- Portfolio & Project Showcase
- Contact & Inquiry System
- Professional Navigation and Footer
- Dynamic Content Management

## 🛠️ Technology Stack

- **Backend:** PHP / Laravel
- **Frontend:** HTML5, CSS3, JavaScript, Bootstrap
- **Database:** MySQL
- **UI/UX:** Responsive Modern Design
- **Development Environment:** WAMP Server

## 🎯 Our Services

- Custom Website Development
- Software Development
- Laravel & Vue.js Development
- eCommerce Solutions
- Mobile App Development
- UI/UX Design
- Search Engine Optimization (SEO)
- Digital Marketing
- Business Automation Solutions

## ⚙️ Installation

1. Clone the repository:

   ```bash
   git clone YOUR_REPOSITORY_URL
   ```

2. Navigate to the project directory:

   ```bash
   cd creative-brights-website
   ```

3. Install dependencies:

   ```bash
   composer install
   ```

4. Create your environment file:

   ```bash
   cp .env.example .env
   ```

5. Generate the application key:

   ```bash
   php artisan key:generate
   ```

6. Configure your MySQL database in the `.env` file.

7. Run database migrations:

   ```bash
   php artisan migrate
   ```

8. Start the development server:

   ```bash
   php artisan serve
   ```

## 🌐 Official Website

https://creativebrightstechnology.com/

## 📩 Contact Information

**Creative Brights Technology**

- Website: https://creativebrightstechnology.com/
- Email: creativebrightstechnology@gmail.com
- Phone: 01339908739

## 📄 License

Copyright © 2026 Creative Brights Technology. All rights reserved.

---

**Building Digital Excellence Through Innovation & Technology.**
>>>>>>> 2033de9b6a14058cd829e76fd729bea1a32b7daa
