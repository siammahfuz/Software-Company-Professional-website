<?php

namespace App\Support;

use Illuminate\Support\Facades\Mail;

class MailConfig
{
    /**
     * Apply database-backed SMTP settings at runtime so administrators can
     * change mail transport without editing the .env file.
     */
    public static function apply(): void
    {
        try {
            $mailer = setting('mail_mailer', config('mail.default')) ?: config('mail.default');

            config([
                'mail.default' => $mailer,
                'mail.mailers.smtp.host' => setting('smtp_host', config('mail.mailers.smtp.host')),
                'mail.mailers.smtp.port' => setting('smtp_port', config('mail.mailers.smtp.port')),
                'mail.mailers.smtp.username' => setting('smtp_username', config('mail.mailers.smtp.username')),
                'mail.mailers.smtp.password' => setting('smtp_password', config('mail.mailers.smtp.password')),
                'mail.mailers.smtp.encryption' => setting('smtp_encryption', config('mail.mailers.smtp.encryption')),
                'mail.from.address' => setting('mail_from_address', config('mail.from.address')),
                'mail.from.name' => setting('mail_from_name', config('mail.from.name')),
            ]);

            Mail::forgetMailers();
        } catch (\Throwable $e) {
            // Mail configuration must never break a request.
        }
    }

    public static function notificationAddress(): string
    {
        return setting('notification_email')
            ?: setting('company_email')
            ?: config('mail.from.address');
    }
}
