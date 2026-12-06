@extends('layouts.admin')

@section('pageTitle', 'Dashboard')
@section('pageSubtitle', 'Overview of website content and inquiries')

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><span>Admin</span> <i class="bi bi-chevron-right"></i> <span>Dashboard</span></div>
            <h1>Welcome back, {{ Str::of(auth()->user()->name)->explode(' ')->first() }}.</h1>
            <p>Here is what is happening across the website today.</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-outline-brand" href="{{ route('home') }}" target="_blank" rel="noopener"><i class="bi bi-box-arrow-up-right" aria-hidden="true"></i> Open website</a>
            @can('messages.manage')
                <a class="btn btn-brand" href="{{ route('admin.messages.index') }}"><i class="bi bi-inbox" aria-hidden="true"></i> View inquiries
                    @if ($stats['new_messages'] > 0)<span class="badge-count ms-1">{{ $stats['new_messages'] }} new</span>@endif
                </a>
            @endcan
        </div>
    </div>

    <div class="stat-grid">
        <div class="stat-card">
            <span class="stat-icon"><i class="bi bi-inbox" aria-hidden="true"></i></span>
            <div>
                <div class="stat-value">{{ number_format($stats['messages']) }}</div>
                <div class="stat-label">Total inquiries</div>
                <div class="stat-meta"><strong>{{ $stats['new_messages'] }}</strong> waiting for review</div>
            </div>
        </div>
        <div class="stat-card">
            <span class="stat-icon green"><i class="bi bi-envelope-paper" aria-hidden="true"></i></span>
            <div>
                <div class="stat-value">{{ number_format($stats['subscribers']) }}</div>
                <div class="stat-label">Active subscribers</div>
                <div class="stat-meta">Newsletter audience</div>
            </div>
        </div>
        <div class="stat-card">
            <span class="stat-icon amber"><i class="bi bi-layers" aria-hidden="true"></i></span>
            <div>
                <div class="stat-value">{{ number_format($stats['services']) }}</div>
                <div class="stat-label">Services</div>
                <div class="stat-meta">{{ $stats['projects'] }} portfolio projects</div>
            </div>
        </div>
        <div class="stat-card">
            <span class="stat-icon navy"><i class="bi bi-journal-text" aria-hidden="true"></i></span>
            <div>
                <div class="stat-value">{{ number_format($stats['posts']) }}</div>
                <div class="stat-label">Blog articles</div>
                <div class="stat-meta">{{ $stats['team'] }} team members · {{ $stats['testimonials'] }} testimonials</div>
            </div>
        </div>
    </div>

    <div class="grid-main-side">
        <div>
            <div class="panel">
                <div class="panel-head">
                    <div>
                        <h2>Inquiry activity</h2>
                        <p>Messages received over the last six months</p>
                    </div>
                    @can('messages.manage')
                        <a class="btn btn-outline-brand btn-sm" href="{{ route('admin.messages.index') }}">All inquiries <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    @endcan
                </div>
                <div class="panel-body">
                    @php $maxCount = max(1, $monthlyMessages->max('count')); @endphp
                    <div class="bar-chart">
                        @foreach ($monthlyMessages as $month)
                            <div class="bar-col">
                                <div class="bar" style="height: {{ max(6, round(($month['count'] / $maxCount) * 100)) }}%;">
                                    <span>{{ $month['count'] }}</span>
                                </div>
                                <small>{{ $month['label'] }}</small>
                            </div>
                        @endforeach
                    </div>
                </div>
            </div>

            <div class="panel">
                <div class="panel-head">
                    <div>
                        <h2>Latest inquiries</h2>
                        <p>The five most recent messages from the contact form</p>
                    </div>
                    @can('messages.manage')
                        <a class="btn btn-outline-brand btn-sm" href="{{ route('admin.messages.index') }}">Open inbox</a>
                    @endcan
                </div>
                @if ($latestMessages->isNotEmpty())
                    <div class="table-wrap">
                        <table class="admin-table">
                            <thead>
                                <tr>
                                    <th>Contact</th>
                                    <th>Interest</th>
                                    <th>Status</th>
                                    <th>Received</th>
                                    <th></th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($latestMessages as $message)
                                    <tr>
                                        <td>
                                            <span class="cell-title">{{ $message->name }}</span>
                                            <span class="cell-sub">{{ $message->email }}</span>
                                        </td>
                                        <td>{{ $message->service_interest ?: '—' }}</td>
                                        <td><span class="badge-soft badge-{{ $message->status_badge }}">{{ ucfirst($message->status) }}</span></td>
                                        <td class="small-muted">{{ $message->created_at?->diffForHumans() }}</td>
                                        <td class="text-end">
                                            @can('messages.manage')
                                                <a class="btn btn-icon" href="{{ route('admin.messages.show', $message) }}" aria-label="View inquiry from {{ $message->name }}"><i class="bi bi-eye" aria-hidden="true"></i></a>
                                            @endcan
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                @else
                    <div class="table-empty">
                        <i class="bi bi-inbox" aria-hidden="true"></i>
                        <h3>No inquiries yet</h3>
                        <p>New contact form submissions will appear here.</p>
                    </div>
                @endif
            </div>
        </div>

        <div>
            <div class="panel">
                <div class="panel-head"><h2>Inquiry status</h2></div>
                <div class="panel-body">
                    <ul class="list-clean">
                        <li>
                            <span class="li-icon" style="background:#e8f1ff;color:#0756d8;"><i class="bi bi-star" aria-hidden="true"></i></span>
                            <div class="li-body"><strong>New</strong><span>Not yet reviewed</span></div>
                            <span class="badge-soft badge-primary">{{ $statusBreakdown['new'] }}</span>
                        </li>
                        <li>
                            <span class="li-icon" style="background:#e7f6ff;color:#0b6fa4;"><i class="bi bi-eye" aria-hidden="true"></i></span>
                            <div class="li-body"><strong>Read</strong><span>Opened by the team</span></div>
                            <span class="badge-soft badge-info">{{ $statusBreakdown['read'] }}</span>
                        </li>
                        <li>
                            <span class="li-icon" style="background:#e7f9f0;color:#0b7a4d;"><i class="bi bi-reply" aria-hidden="true"></i></span>
                            <div class="li-body"><strong>Replied</strong><span>Response sent</span></div>
                            <span class="badge-soft badge-success">{{ $statusBreakdown['replied'] }}</span>
                        </li>
                        <li>
                            <span class="li-icon" style="background:#eef2f7;color:#5b6f88;"><i class="bi bi-archive" aria-hidden="true"></i></span>
                            <div class="li-body"><strong>Archived</strong><span>No further action</span></div>
                            <span class="badge-soft badge-secondary">{{ $statusBreakdown['archived'] }}</span>
                        </li>
                    </ul>
                </div>
            </div>

            <div class="panel">
                <div class="panel-head"><h2>Quick actions</h2></div>
                <div class="panel-body">
                    <div class="quick-actions">
                        @can('services.manage')
                            <a class="quick-action" href="{{ route('admin.services.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New service</a>
                        @endcan
                        @can('projects.manage')
                            <a class="quick-action" href="{{ route('admin.projects.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New project</a>
                        @endcan
                        @can('blog.manage')
                            <a class="quick-action" href="{{ route('admin.blog.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New article</a>
                        @endcan
                        @can('team.manage')
                            <a class="quick-action" href="{{ route('admin.team.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> Add team member</a>
                        @endcan
                        @can('faqs.manage')
                            <a class="quick-action" href="{{ route('admin.faqs.create') }}"><i class="bi bi-plus-lg" aria-hidden="true"></i> New FAQ</a>
                        @endcan
                        @can('settings.manage')
                            <a class="quick-action" href="{{ route('admin.settings.index') }}"><i class="bi bi-sliders" aria-hidden="true"></i> Site settings</a>
                        @endcan
                    </div>
                </div>
            </div>

            <div class="panel">
                <div class="panel-head">
                    <div>
                        <h2>Recent articles</h2>
                        <p>Latest blog activity</p>
                    </div>
                    @can('blog.manage')
                        <a class="btn btn-outline-brand btn-sm" href="{{ route('admin.blog.index') }}">All</a>
                    @endcan
                </div>
                <div class="panel-body">
                    @if ($recentPosts->isNotEmpty())
                        <ul class="list-clean">
                            @foreach ($recentPosts as $post)
                                <li>
                                    <span class="li-icon"><i class="bi bi-journal-text" aria-hidden="true"></i></span>
                                    <div class="li-body">
                                        @can('blog.manage')
                                            <a href="{{ route('admin.blog.edit', $post) }}" style="color:inherit;"><strong>{{ Str::limit($post->title, 46) }}</strong></a>
                                        @else
                                            <strong>{{ Str::limit($post->title, 46) }}</strong>
                                        @endcan
                                        <span>{{ $post->category?->name ?? 'Uncategorised' }} · {{ ucfirst($post->status) }}</span>
                                    </div>
                                </li>
                            @endforeach
                        </ul>
                    @else
                        <p class="small-muted mb-0">No articles have been created yet.</p>
                    @endif
                </div>
            </div>
        </div>
    </div>
@endsection
