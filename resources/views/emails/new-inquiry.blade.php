<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>New website inquiry</title>
</head>
<body style="margin:0;padding:0;background:#f5f8fc;font-family:Arial,Helvetica,sans-serif;color:#10233f;">
    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#f5f8fc;padding:28px 12px;">
        <tr>
            <td align="center">
                <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="max-width:640px;background:#ffffff;border:1px solid #dbe7f5;border-radius:14px;overflow:hidden;">
                    <tr>
                        <td style="background:#071b3a;padding:24px 28px;">
                            <div style="font-size:18px;font-weight:bold;color:#ffffff;">{{ company_name() }}</div>
                            <div style="font-size:12px;color:#8ec5ff;margin-top:4px;">New website inquiry</div>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding:28px;">
                            <p style="margin:0 0 18px;font-size:15px;line-height:1.6;">
                                A new inquiry was submitted through the website contact form.
                            </p>

                            <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="font-size:14px;border-collapse:collapse;">
                                <tr>
                                    <td style="padding:8px 0;color:#6b7f99;width:150px;">Name</td>
                                    <td style="padding:8px 0;font-weight:bold;">{{ $inquiry->name }}</td>
                                </tr>
                                <tr>
                                    <td style="padding:8px 0;color:#6b7f99;">Email</td>
                                    <td style="padding:8px 0;"><a href="mailto:{{ $inquiry->email }}" style="color:#0756d8;">{{ $inquiry->email }}</a></td>
                                </tr>
                                @if ($inquiry->phone)
                                    <tr>
                                        <td style="padding:8px 0;color:#6b7f99;">Phone</td>
                                        <td style="padding:8px 0;">{{ $inquiry->phone }}</td>
                                    </tr>
                                @endif
                                @if ($inquiry->company)
                                    <tr>
                                        <td style="padding:8px 0;color:#6b7f99;">Company</td>
                                        <td style="padding:8px 0;">{{ $inquiry->company }}</td>
                                    </tr>
                                @endif
                                @if ($inquiry->service_interest)
                                    <tr>
                                        <td style="padding:8px 0;color:#6b7f99;">Service interest</td>
                                        <td style="padding:8px 0;">{{ $inquiry->service_interest }}</td>
                                    </tr>
                                @endif
                                @if ($inquiry->budget)
                                    <tr>
                                        <td style="padding:8px 0;color:#6b7f99;">Budget</td>
                                        <td style="padding:8px 0;">{{ $inquiry->budget }}</td>
                                    </tr>
                                @endif
                                <tr>
                                    <td style="padding:8px 0;color:#6b7f99;">Preferred contact</td>
                                    <td style="padding:8px 0;text-transform:capitalize;">{{ $inquiry->preferred_contact ?: 'email' }}</td>
                                </tr>
                                <tr>
                                    <td style="padding:8px 0;color:#6b7f99;">Received</td>
                                    <td style="padding:8px 0;">{{ $inquiry->created_at?->format('F j, Y \a\t H:i') }}</td>
                                </tr>
                            </table>

                            <div style="margin-top:22px;padding:18px 20px;background:#f5f8fc;border-left:4px solid #0756d8;border-radius:8px;">
                                <div style="font-size:12px;font-weight:bold;color:#10233f;text-transform:uppercase;letter-spacing:.06em;margin-bottom:8px;">Message</div>
                                <div style="font-size:14px;line-height:1.7;color:#334a68;white-space:pre-line;">{{ $inquiry->message }}</div>
                            </div>

                            <div style="margin-top:26px;">
                                <a href="{{ route('admin.messages.show', $inquiry) }}"
                                   style="display:inline-block;background:#0756d8;color:#ffffff;text-decoration:none;font-weight:bold;font-size:14px;padding:12px 22px;border-radius:9px;">
                                    View in admin
                                </a>
                                <a href="mailto:{{ $inquiry->email }}"
                                   style="display:inline-block;margin-left:8px;border:1px solid #c3d7ee;color:#0756d8;text-decoration:none;font-weight:bold;font-size:14px;padding:11px 20px;border-radius:9px;">
                                    Reply by email
                                </a>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td style="padding:18px 28px;background:#f5f8fc;border-top:1px solid #dbe7f5;font-size:11px;color:#7a8fa8;">
                            This notification was generated by {{ company_name() }}. Inquiry records are stored in the website administration area.
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</body>
</html>
