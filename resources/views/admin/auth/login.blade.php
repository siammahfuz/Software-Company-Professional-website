<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <meta name="robots" content="noindex, nofollow">
    <title>Sign in — {{ company_name() }} Admin</title>
    <link rel="icon" href="{{ asset(setting('favicon', 'assets/images/brand/favicon-32.png')) }}" sizes="32x32">
    <link rel="icon" href="{{ asset('assets/images/brand/favicon.ico') }}" sizes="any">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Sora:wght@500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('assets/vendor/bootstrap/bootstrap.min.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/vendor/bootstrap-icons/bootstrap-icons.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/css/admin.css') }}?v=1.2">
</head>
<body>
    <div class="auth-body">
        <div class="auth-art">
            <img class="auth-logo" src="{{ asset(setting('logo_light', 'assets/images/brand/logo-mark.png')) }}" alt="{{ company_name() }}" width="58" height="58">
            <div>
                <span class="badge-soft badge-primary" style="background:rgba(22,133,255,.18);color:#9ed2ff;border:1px solid rgba(22,133,255,.3);">Secure administration</span>
                <h1 class="mt-3">Engineering digital excellence, behind the scenes.</h1>
                <p>Manage services, portfolio projects, insights, inquiries and site settings from one place.</p>
                <div class="auth-points">
                    <span><i class="bi bi-shield-check"></i> Role-based access control</span>
                    <span><i class="bi bi-journal-text"></i> Content and SEO management</span>
                    <span><i class="bi bi-inbox"></i> Client inquiry inbox</span>
                    <span><i class="bi bi-graph-up"></i> Activity audit trail</span>
                </div>
            </div>
            <small>&copy; {{ date('Y') }} {{ company_name() }}. Authorised users only.</small>
        </div>

        <div class="auth-form-wrap">
            <div class="auth-card">
                <div class="brand-mini">
                    @include('partials.brand')
                </div>
                <h2>Welcome back</h2>
                <p>Sign in to the {{ company_name() }} administration area.</p>

                @if ($errors->any())
                    <div class="alert alert-danger mb-3" role="alert">
                        <i class="bi bi-exclamation-triangle-fill" aria-hidden="true"></i>
                        <div>{{ $errors->first() }}</div>
                    </div>
                @endif

                @if (session('success'))
                    <div class="alert alert-success mb-3" role="status">
                        <i class="bi bi-check-circle-fill" aria-hidden="true"></i>
                        <div>{{ session('success') }}</div>
                    </div>
                @endif

                <form action="{{ route('admin.login.attempt') }}" method="POST" autocomplete="on">
                    @csrf
                    <div class="mb-3">
                        <label class="form-label" for="email">Email address</label>
                        <input class="form-control @error('email') is-invalid @enderror" id="email" type="email" name="email"
                               value="{{ old('email') }}" required autofocus autocomplete="username" placeholder="you@creativebrightstechnology.com">
                        @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
                    </div>

                    <div class="mb-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <label class="form-label" for="password">Password</label>
                        </div>
                        <div class="input-group">
                            <input class="form-control @error('password') is-invalid @enderror" id="password" type="password" name="password"
                                   required autocomplete="current-password" placeholder="Your password">
                            <button class="btn btn-outline-secondary" type="button" data-toggle-password="password" aria-label="Show password">
                                <i class="bi bi-eye"></i>
                            </button>
                            @error('password')<div class="invalid-feedback">{{ $message }}</div>@enderror
                        </div>
                    </div>

                    <div class="form-check mb-3">
                        <input class="form-check-input" id="remember" type="checkbox" name="remember" value="1">
                        <label class="form-check-label" for="remember">Keep me signed in on this device</label>
                    </div>

                    <button class="btn btn-brand" type="submit">
                        Sign in <i class="bi bi-arrow-right" aria-hidden="true"></i>
                    </button>
                </form>

                <p class="auth-help">
                    Access is restricted to authorised staff. If you need an account, contact a super administrator.<br>
                    <a href="{{ route('home') }}">&larr; Return to website</a>
                </p>
            </div>
        </div>
    </div>

    <script src="{{ asset('assets/js/admin.js') }}?v=1.1"></script>
</body>
</html>
