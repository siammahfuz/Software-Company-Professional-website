<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>We received your message</title>
</head>
<body style="margin:0;padding:0;background:#f5f8fc;font-family:Arial,Helvetica,sans-serif;color:#10233f;">
    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#f5f8fc;padding:28px 12px;">
        <tr>
            <td align="center">
                <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="max-width:600px;background:#ffffff;border:1px solid #dbe7f5;border-radius:14px;overflow:hidden;">
                    <tr>
                        <td style="background:#071b3a;padding:26px 30px;">
                            <div style="font-size:19px;font-weight:bold;color:#ffffff;">{{ company_name() }}</div>
                            <div style="font-size:12px;color:#8ec5ff;margin-top:4px;">Engineering digital excellence</div>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding:30px;">
                            <h1 style="margin:0 0 14px;font-size:21px;color:#071b3a;">Thank you, {{ $inquiry->name }}.</h1>
                            <p style="margin:0 0 16px;font-size:15px;line-height:1.7;color:#334a68;">
                                We have received your message and our team will review it shortly. We usually respond within one business day.
                            </p>
                            <p style="margin:0 0 20px;font-size:15px;line-height:1.7;color:#334a68;">
                                Here is a copy of what you sent us:
                            </p>

                            <div style="padding:18px 20px;background:#f5f8fc;border-radius:10px;border:1px solid #dbe7f5;">
                                @if ($inquiry->service_interest)
                                    <p style="margin:0 0 6px;font-size:13px;color:#6b7f99;">Service interest</p>
                                    <p style="margin:0 0 14px;font-size:14px;font-weight:bold;">{{ $inquiry->service_interest }}</p>
                                @endif
                                <p style="margin:0 0 6px;font-size:13px;color:#6b7f99;">Your message</p>
                                <p style="margin:0;font-size:14px;line-height:1.7;color:#334a68;white-space:pre-line;">{{ $inquiry->message }}</p>
                            </div>

                            <p style="margin:22px 0 10px;font-size:15px;line-height:1.7;color:#334a68;">
                                If you need to add anything, simply reply to this email or contact us directly:
                            </p>
                            <ul style="margin:0 0 22px;padding-left:20px;font-size:14px;line-height:1.8;color:#334a68;">
                                <li>Email: <a href="mailto:{{ company_email() }}" style="color:#0756d8;">{{ company_email() }}</a></li>
                                <li>Phone: <a href="tel:{{ preg_replace('/\s+/', '', company_phone()) }}" style="color:#0756d8;">{{ company_phone() }}</a></li>
                                <li>Office: {{ setting('company_address', 'Dhanmondi, Dhaka, Bangladesh') }}</li>
                            </ul>

                            <a href="{{ route('home') }}"
                               style="display:inline-block;background:#0756d8;color:#ffffff;text-decoration:none;font-weight:bold;font-size:14px;padding:12px 22px;border-radius:9px;">
                                Visit our website
                            </a>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding:18px 30px;background:#f5f8fc;border-top:1px solid #dbe7f5;font-size:11px;color:#7a8fa8;line-height:1.6;">
                            You are receiving this email because you submitted an inquiry through {{ url('/') }}. This is a transactional message and is not part of our marketing newsletter.
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</body>
</html>
