@extends('layouts.admin')

@section('pageTitle', 'Settings')
@section('pageSubtitle', 'Site identity, SEO, mail and social links')

@php
    $groupMeta = [
        'general' => ['label' => 'General', 'icon' => 'bi-gear'],
        'branding' => ['label' => 'Branding', 'icon' => 'bi-palette'],
        'seo' => ['label' => 'SEO', 'icon' => 'bi-search'],
        'mail' => ['label' => 'Email / SMTP', 'icon' => 'bi-envelope-at'],
    ];
    $firstGroup = $settings->keys()->first();
@endphp

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <span>Settings</span></div>
            <h1>Site settings</h1>
            <p>Changes take effect on the public website immediately after saving.</p>
        </div>
    </div>

    <form action="{{ route('admin.settings.update') }}" method="POST">
        @csrf
        @method('PUT')

        <div class="panel">
            <div class="panel-head" style="padding-bottom:0;border-bottom:0;">
                <div class="settings-tabs w-100" role="tablist">
                    @foreach ($settings as $group => $items)
                        @php $meta = $groupMeta[$group] ?? ['label' => ucfirst($group), 'icon' => 'bi-sliders']; @endphp
                        <button class="{{ $group === $firstGroup ? 'active' : '' }}" type="button" data-settings-tab="pane-{{ $group }}">
                            <i class="bi {{ $meta['icon'] }}" aria-hidden="true"></i> {{ $meta['label'] }}
                        </button>
                    @endforeach
                </div>
            </div>

            <div class="panel-body">
                @foreach ($settings as $group => $items)
                    <div class="settings-pane {{ $group === $firstGroup ? 'active' : '' }}" id="pane-{{ $group }}">
                        <div class="settings-group">
                            <h3>{{ $groupMeta[$group]['label'] ?? ucfirst($group) }} settings</h3>
                            <div class="form-grid">
                                @foreach ($items as $item)
                                    @php
                                        $value = old('settings.' . $item->key, $item->value);
                                        $wide = in_array($item->type, ['textarea'], true) || in_array($item->key, ['footer_about', 'seo_description', 'seo_keywords', 'company_address'], true);
                                    @endphp
                                    <div class="{{ $wide ? 'span-2' : '' }}">
                                        <label class="form-label" for="setting-{{ $item->key }}">{{ $item->label ?: $item->key }}</label>

                                        @if ($item->type === 'textarea')
                                            <textarea class="form-control" id="setting-{{ $item->key }}" name="settings[{{ $item->key }}]" rows="4">{{ $value }}</textarea>
                                        @elseif ($item->type === 'select')
                                            <select class="form-select" id="setting-{{ $item->key }}" name="settings[{{ $item->key }}]">
                                                @if ($item->key === 'mail_mailer')
                                                    @foreach (['log' => 'Log (development)', 'smtp' => 'SMTP', 'sendmail' => 'Sendmail'] as $optionValue => $optionLabel)
                                                        <option value="{{ $optionValue }}" @selected($value === $optionValue)>{{ $optionLabel }}</option>
                                                    @endforeach
                                                @elseif ($item->key === 'smtp_encryption')
                                                    @foreach (['tls' => 'TLS', 'ssl' => 'SSL', 'none' => 'None'] as $optionValue => $optionLabel)
                                                        <option value="{{ $optionValue }}" @selected($value === $optionValue)>{{ $optionLabel }}</option>
                                                    @endforeach
                                                @else
                                                    <option value="{{ $value }}">{{ $value }}</option>
                                                @endif
                                            </select>
                                        @elseif ($item->type === 'password')
                                            <input class="form-control" id="setting-{{ $item->key }}" type="password" name="settings[{{ $item->key }}]" value="" autocomplete="new-password" placeholder="{{ $item->value ? '•••••••• (leave blank to keep current)' : 'Not set' }}">
                                            <div class="form-text">Stored values are never displayed. Leave blank to keep the current password.</div>
                                        @else
                                            <input class="form-control" id="setting-{{ $item->key }}" type="{{ $item->type === 'email' ? 'email' : 'text' }}" name="settings[{{ $item->key }}]" value="{{ $value }}">
                                        @endif

                                        <div class="form-text">{{ $item->key }}@if ($item->type !== 'password' && $item->key === 'company_hours') · Displayed on the contact page @endif</div>
                                    </div>
                                @endforeach
                            </div>
                        </div>

                        @if ($group === 'mail')
                            <div class="notice-box mt-4">
                                <i class="bi bi-info-circle" aria-hidden="true"></i>
                                Set the transport to SMTP and provide valid credentials to send inquiry notifications. In local development, the <code>log</code> transport writes emails to <code>storage/logs/laravel.log</code> instead of sending them.
                            </div>
                        @endif
                    </div>
                @endforeach
            </div>

            <div class="panel-foot">
                <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> Save settings</button>
            </div>
        </div>
    </form>

    <div class="panel">
        <div class="panel-head">
            <div><h2>Social links</h2><p>Displayed in the website header, footer and contact page.</p></div>
        </div>
        <div class="panel-body">
            @forelse ($socials as $social)
                <div class="social-row">
                    <span class="brand-icon"><i class="bi {{ $social->icon ?: 'bi-link-45deg' }}" aria-hidden="true"></i></span>
                    <form class="d-flex flex-wrap align-items-center gap-2 flex-grow-1" action="{{ route('admin.settings.social.update', $social) }}" method="POST">
                        @csrf
                        @method('PUT')
                        <div style="min-width:150px;flex:0 0 160px;">
                            <label class="visually-hidden" for="platform{{ $social->id }}">Platform</label>
                            <input class="form-control" id="platform{{ $social->id }}" type="text" name="platform" value="{{ $social->platform }}" required>
                        </div>
                        <div style="min-width:220px;flex:1;">
                            <label class="visually-hidden" for="url{{ $social->id }}">URL</label>
                            <input class="form-control" id="url{{ $social->id }}" type="url" name="url" value="{{ $social->url }}" required>
                        </div>
                        <div style="flex:0 0 130px;">
                            <label class="visually-hidden" for="icon{{ $social->id }}">Icon class</label>
                            <input class="form-control" id="icon{{ $social->id }}" type="text" name="icon" value="{{ $social->icon }}">
                        </div>
                        <div style="flex:0 0 80px;">
                            <label class="visually-hidden" for="order{{ $social->id }}">Order</label>
                            <input class="form-control" id="order{{ $social->id }}" type="number" name="sort_order" value="{{ $social->sort_order }}" min="0">
                        </div>
                        <div class="form-check">
                            <input class="form-check-input" id="active{{ $social->id }}" type="checkbox" name="is_active" value="1" @checked($social->is_active)>
                            <label class="form-check-label" for="active{{ $social->id }}">Active</label>
                        </div>
                        <button class="btn btn-outline-brand btn-sm" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> Save</button>
                    </form>
                    <form action="{{ route('admin.settings.social.destroy', $social) }}" method="POST" data-confirm="Remove the {{ $social->platform }} link?">
                        @csrf
                        @method('DELETE')
                        <button class="btn btn-icon danger" type="submit" aria-label="Delete {{ $social->platform }}"><i class="bi bi-trash3" aria-hidden="true"></i></button>
                    </form>
                </div>
            @empty
                <p class="small-muted">No social links yet. Add one below.</p>
            @endforelse
        </div>
        <div class="panel-foot">
            <form action="{{ route('admin.settings.social.store') }}" method="POST" class="d-flex flex-wrap align-items-end gap-2">
                @csrf
                <div style="flex:0 0 160px;">
                    <label class="form-label" for="newPlatform">Platform</label>
                    <input class="form-control @error('platform') is-invalid @enderror" id="newPlatform" type="text" name="platform" value="{{ old('platform') }}" placeholder="LinkedIn" required>
                    @error('platform')<div class="invalid-feedback">{{ $message }}</div>@enderror
                </div>
                <div style="min-width:240px;flex:1;">
                    <label class="form-label" for="newUrl">URL</label>
                    <input class="form-control @error('url') is-invalid @enderror" id="newUrl" type="url" name="url" value="{{ old('url') }}" placeholder="https://..." required>
                    @error('url')<div class="invalid-feedback">{{ $message }}</div>@enderror
                </div>
                <div style="flex:0 0 130px;">
                    <label class="form-label" for="newIcon">Icon class</label>
                    <input class="form-control" id="newIcon" type="text" name="icon" value="{{ old('icon', 'bi-link-45deg') }}">
                </div>
                <div style="flex:0 0 90px;">
                    <label class="form-label" for="newOrder">Order</label>
                    <input class="form-control" id="newOrder" type="number" name="sort_order" value="{{ old('sort_order', 0) }}" min="0">
                </div>
                <button class="btn btn-brand" type="submit"><i class="bi bi-plus-lg" aria-hidden="true"></i> Add link</button>
            </form>
        </div>
    </div>
@endsection
