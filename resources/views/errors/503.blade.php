<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="robots" content="noindex, nofollow">
    <title>Briefly unavailable | Creative Brights Technology</title>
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
            background: #f5f8fc;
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
        .brand { display: inline-block; margin-bottom: 18px; font-weight: 800; color: #071b3a; }
        .code { font-size: clamp(3.5rem, 12vw, 6rem); font-weight: 800; line-height: 1; color: #0756d8; }
        h1 { margin: 16px 0 12px; font-size: clamp(1.4rem, 4vw, 1.9rem); }
        p { margin: 0 auto 28px; max-width: 44ch; color: #52627a; line-height: 1.7; }
        a { display: inline-block; padding: 12px 22px; border-radius: 10px; font-weight: 700; text-decoration: none; background: #0756d8; color: #fff; }
    </style>
</head>
<body>
    <main class="card">
        <span class="brand">Creative Brights Technology</span>
        <div class="code">503</div>
        <h1>We will be back shortly.</h1>
        <p>The site is temporarily unavailable for scheduled maintenance. Please try again in a few minutes.</p>
        <a href="{{ url('/') }}">Try again</a>
    </main>
</body>
</html>
