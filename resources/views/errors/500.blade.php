<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="robots" content="noindex, nofollow">
    <title>Something went wrong | Creative Brights Technology</title>
    <style>
        :root { color-scheme: light; }
        * { box-sizing: border-box; }
        body {
            margin: 0;
            min-height: 100vh;
            display: grid;
            place-items: center;
            padding: 32px;
            font-family: "Segoe UI", Arial, sans-serif;
            color: #10233f;
            background:
                radial-gradient(circle at 15% 15%, rgba(22, 133, 255, .18), transparent 35%),
                radial-gradient(circle at 85% 80%, rgba(7, 86, 216, .14), transparent 35%),
                #f5f8fc;
        }
        .card {
            width: min(620px, 100%);
            padding: clamp(32px, 6vw, 56px);
            text-align: center;
            background: #fff;
            border: 1px solid #dbe7f6;
            border-radius: 24px;
            box-shadow: 0 24px 70px rgba(7, 27, 58, .12);
        }
        .brand { display: inline-block; margin-bottom: 18px; font-weight: 800; letter-spacing: .02em; color: #071b3a; }
        .code { font-size: clamp(3.5rem, 12vw, 6rem); font-weight: 800; line-height: 1; color: #0756d8; }
        h1 { margin: 16px 0 12px; font-size: clamp(1.4rem, 4vw, 1.9rem); }
        p { margin: 0 auto 28px; max-width: 44ch; color: #52627a; line-height: 1.7; }
        .actions { display: flex; flex-wrap: wrap; gap: 12px; justify-content: center; }
        a {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 12px 22px;
            border-radius: 10px;
            font-weight: 700;
            text-decoration: none;
            background: #0756d8;
            color: #fff;
        }
        a.secondary { background: #eaf3ff; color: #0756d8; }
    </style>
</head>
<body>
    <main class="card">
        <span class="brand">Creative Brights Technology</span>
        <div class="code">500</div>
        <h1>Something went wrong.</h1>
        <p>An unexpected error occurred while processing your request. Please try again. If the problem continues, contact us directly.</p>
        <div class="actions">
            <a href="{{ url('/') }}">Return home</a>
            <a class="secondary" href="mailto:{{ config('mail.from.address', 'creativebrightstechnology@gmail.com') }}">Email support</a>
        </div>
    </main>
</body>
</html>
