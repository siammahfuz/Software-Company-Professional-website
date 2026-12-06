# Deploying to cPanel

This guide deploys the Laravel application to a standard cPanel host (Apache + PHP 8.2+ + MySQL) and points **creativebrightstechnology.com** at it.

The repository includes `vendor/`, so Composer is not required on the server. A ready-to-upload archive is created as:

```text
deploy/creative-brights-cpanel.zip
```

It excludes `.env`, `node_modules`, logs, caches and the local `public/storage` link.

---

## 1. Before you upload

1. Confirm the domain's nameservers point to your cPanel host, or add an `A` record for `creativebrightstechnology.com` (and `www`) pointing to the hosting IP.
2. In cPanel, open **Select PHP Version** and choose **PHP 8.2** or newer.
3. Enable these extensions: `pdo_mysql`, `mysqli`, `mbstring`, `openssl`, `fileinfo`, `ctype`, `json`, `tokenizer`, `xml`, `dom`, `curl`, `gd`, `bcmath`.
4. Recommended PHP limits: `memory_limit=256M`, `upload_max_filesize=8M`, `post_max_size=10M`, `max_execution_time=120`.
5. Confirm the hosting plan provides **Terminal** (or SSH). It is used for migrations and `storage:link`. If Terminal is unavailable, ask support to run the three commands in step 7.

---

## 2. Create the database

In cPanel → **MySQL Databases**:

1. Create a database, for example `creative_brights`. cPanel prefixes it, e.g. `myuser_creative_brights`.
2. Create a database user with a strong password.
3. Add the user to the database with **All Privileges**.
4. Note the full database name, username and password — they go into `.env`.

---

## 3. Upload the application

1. Open **File Manager**.
2. Go to `/home/USERNAME/` (one level above `public_html`).
3. Create a folder named `creativebrights`.
4. Upload `deploy/creative-brights-cpanel.zip` into that folder.
5. Right-click the archive → **Extract**.
6. Delete the zip after extraction.

Final layout:

```text
/home/USERNAME/creativebrights/        <- application (not web-accessible)
/home/USERNAME/public_html/            <- domain document root
```

---

## 4. Point the domain at the `public` folder

### Option A — change the document root (preferred)

In cPanel → **Domains** → manage `creativebrightstechnology.com` → set **Document Root** to:

```text
/home/USERNAME/creativebrights/public
```

Some hosts lock the document root for the primary domain. If the field is not editable, use Option B or ask support to set it.

### Option B — use `public_html` with an adjusted front controller

Use this only if you cannot change the document root.

1. Copy **everything inside** `creativebrights/public/` into `public_html/`.
2. Edit `public_html/index.php` and replace the two require paths near the top:

   ```php
   require __DIR__.'/../creativebrights/vendor/autoload.php';

   $app = require_once __DIR__.'/../creativebrights/bootstrap/app.php';
   ```

3. Copy `creativebrights/public/.htaccess` to `public_html/.htaccess` (it comes with the copied files).
4. Create the upload symlink (step 7) at `public_html/storage`.

---

## 5. Create `.env`

1. In File Manager, enable **Show Hidden Files**.
2. Copy `creativebrights/deploy/.env.production.example` to `creativebrights/.env`.
3. Edit `.env` and fill in:

   ```dotenv
   APP_ENV=production
   APP_DEBUG=false
   APP_URL=https://creativebrightstechnology.com

   DB_DATABASE=myuser_creative_brights
   DB_USERNAME=myuser_dbuser
   DB_PASSWORD=the-database-password

   MAIL_MAILER=smtp
   MAIL_HOST=mail.creativebrightstechnology.com   # or smtp.gmail.com
   MAIL_PORT=587
   MAIL_USERNAME=...
   MAIL_PASSWORD=...
   MAIL_ENCRYPTION=tls
   ```

4. Generate the application key. Either run this in Terminal:

   ```bash
   cd ~/creativebrights
   php artisan key:generate
   ```

   Or generate it on your local machine (`php artisan key:generate --show`), then paste the value into `APP_KEY=`.

> Never leave `APP_DEBUG=true` on a public server, and never place `.env` inside `public_html`.

---

## 6. Create writable folders

In File Manager, right-click and set permissions:

- `creativebrights/storage` → **775** (recursive)
- `creativebrights/bootstrap/cache` → **775**

The extracted archive already contains the required sub-folders. If they are missing, create:

```text
storage/app/public
storage/framework/cache/data
storage/framework/sessions
storage/framework/views
storage/logs
bootstrap/cache
```

---

## 7. Run migrations and seed content

In cPanel → **Terminal**:

```bash
cd ~/creativebrights
php artisan migrate --force
php artisan db:seed --force
php artisan storage:link
```

`APP_ENV=production` prevents the demo inquiries and demo subscribers from being seeded. This creates the real roles, admin users, settings, menus, 16 services, projects, team, testimonials, FAQs, blog posts and legal pages.

If Terminal is unavailable, create a **one-time Cron Job** with:

```bash
cd /home/USERNAME/creativebrights && /usr/local/bin/php artisan migrate --force && /usr/local/bin/php artisan db:seed --force && /usr/local/bin/php artisan storage:link
```

Set it to run once, wait for it to execute, then delete the cron entry. Check `storage/logs/laravel.log` afterwards. If `/usr/local/bin/php` is not the PHP 8.2 binary on your host, use the path shown in cPanel → **Select PHP Version** → **Current PHP version** details.

### Alternative: import your local database

1. Export `creative_brights` locally from phpMyAdmin (SQL format).
2. Import it into the cPanel database.
3. Delete the four demo inquiries and three demo subscribers in the admin area.
4. Still create the storage link.

---

## 8. Configure the application settings

Sign in at:

```text
https://creativebrightstechnology.com/admin
```

Use the seeded super administrator (`admin@creativebrightstechnology.com` / `Admin@12345`), then immediately:

1. Change the password (top-right profile menu).

> If AutoSSL has not issued a certificate yet, the login form may submit but fail to keep you signed in because `SESSION_SECURE_COOKIE=true`. Either finish step 9 (HTTPS) first, or temporarily set `SESSION_SECURE_COOKIE=false`, sign in, and switch it back to `true` once HTTPS works.
2. Open **Settings → General** and confirm company name, email, phones, address, WhatsApp number and notification email.
3. Open **Settings → Mail** and enter the real SMTP details, then send a test inquiry from the contact form.
4. Open **Settings → SEO** and add the Google Analytics 4 ID and Search Console verification if required.
5. Open **Settings → Social** and confirm each profile URL.
6. Review testimonials, team members, project links and legal pages.

---

## 9. Enable HTTPS

1. cPanel → **SSL/TLS Status** → **Run AutoSSL**.
2. Wait until the certificate covers `creativebrightstechnology.com` and `www`.
3. Force HTTPS in cPanel → **Domains** (toggle **Force HTTPS Redirect**), or with `.htaccess`:

   ```apache
   RewriteEngine On
   RewriteCond %{HTTPS} !=on
   RewriteRule ^ https://%{HTTP_HOST}%{REQUEST_URI} [L,R=301]
   ```

4. Keep `APP_URL=https://creativebrightstechnology.com` and `SESSION_SECURE_COOKIE=true`.

---

## 10. Cache for production

After `.env` and settings are final:

```bash
cd ~/creativebrights
php artisan optimize
```

That caches configuration, routes and views. Whenever you edit `.env`, run:

```bash
php artisan optimize:clear
php artisan optimize
```

If Terminal is unavailable, use a one-time cron job with the same commands.

---

## 11. Post-deployment checks

| Check | Expected |
| --- | --- |
| `https://creativebrightstechnology.com/` | Home page loads, logo and images visible |
| `/admin/login` | Login screen loads |
| Admin login | Dashboard opens |
| Contact form | Success message, inquiry appears in **Messages**, notification email arrives |
| Newsletter form | Subscriber appears in **Newsletter** |
| Upload an image in **Media** | File stores and previews publicly |
| `/sitemap.xml` | Valid XML with content URLs |
| `/robots.txt` | Allows the site, disallows `/admin` and `/login` |
| `/this-page-does-not-exist` | Branded 404 page |
| Browser padlock | Valid HTTPS certificate |

If uploaded images return 404, the `public/storage` link is missing — run `php artisan storage:link` again.

---

## 12. Updating the site later

1. Upload changed project files, keeping `.env` and `storage/` intact.
2. Run `php artisan migrate --force` if the database changed.
3. Run `php artisan optimize` to refresh caches.
4. Re-check the homepage and admin.

Never overwrite the server's `.env` or delete `storage/app/public` during an update.

---

## 13. Troubleshooting

| Symptom | Cause / fix |
| --- | --- |
| 500 error on every page | Check `storage/logs/laravel.log`; usually wrong DB credentials or missing `APP_KEY`. |
| `could not find driver` | Enable `pdo_mysql` in **Select PHP Version**, restart PHP. |
| CSS/JS or images missing | Document root is not `public`, or `APP_URL` is wrong. Fix the docroot and run `php artisan optimize:clear`. |
| Uploaded files 404 | Run `php artisan storage:link`; confirm `public/storage` exists. |
| 419 Page Expired | Sessions cannot write. Make `storage/framework/sessions` writable and confirm `SESSION_DRIVER=database` with migrations run. |
| Admin login loops back | `APP_URL` must match the real HTTPS domain; clear config cache. |
| Mail not delivered | Use the host's SMTP hostname, port 587 and correct credentials. Gmail needs an App Password. Check spam and `storage/logs/laravel.log`. |
| Blank page after upload | PHP version below 8.2 or missing extensions. Check cPanel error log. |
| `The link already exists` | Safe to ignore; the storage link is already present. |
