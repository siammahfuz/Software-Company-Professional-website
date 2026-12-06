@extends('layouts.admin')

@section('pageTitle', 'Inquiry')
@section('pageSubtitle', $message->name . ' · ' . $message->email)

@section('content')
    <div class="page-head">
        <div>
            <div class="breadcrumb-admin"><a href="{{ route('admin.dashboard') }}">Admin</a> <i class="bi bi-chevron-right"></i> <a href="{{ route('admin.messages.index') }}">Inquiries</a> <i class="bi bi-chevron-right"></i> <span>Message #{{ $message->id }}</span></div>
            <h1>{{ $message->name }}</h1>
            <p>{{ $message->company ?: 'Individual inquiry' }} · Received {{ $message->created_at?->format('F j, Y \a\t H:i') }}</p>
        </div>
        <div class="page-head-actions">
            <a class="btn btn-outline-brand" href="mailto:{{ $message->email }}?subject={{ urlencode('Re: Your inquiry to ' . company_name()) }}"><i class="bi bi-reply" aria-hidden="true"></i> Reply by email</a>
            <a class="btn btn-outline-brand" href="{{ route('admin.messages.index') }}"><i class="bi bi-arrow-left" aria-hidden="true"></i> Back to inbox</a>
        </div>
    </div>

    <div class="grid-main-side">
        <div>
            <div class="panel">
                <div class="panel-head">
                    <div><h2>Message</h2><p>Submitted through the website contact form.</p></div>
                    <span class="badge-soft badge-{{ $message->status_badge }}">{{ ucfirst($message->status) }}</span>
                </div>
                <div class="panel-body">
                    <div class="message-quote">{{ $message->message }}</div>
                </div>
                <div class="panel-foot">
                    <div class="d-flex flex-wrap gap-2">
                        <a class="btn btn-brand" href="mailto:{{ $message->email }}?subject={{ urlencode('Re: Your inquiry to ' . company_name()) }}"><i class="bi bi-envelope" aria-hidden="true"></i> Email {{ $message->name }}</a>
                        @if ($message->phone)
                            <a class="btn btn-outline-brand" href="tel:{{ preg_replace('/\s+/', '', $message->phone) }}"><i class="bi bi-telephone" aria-hidden="true"></i> Call</a>
                        @endif
                        @if ($message->preferred_contact === 'whatsapp' && $message->phone)
                            <a class="btn btn-outline-brand" href="https://wa.me/{{ preg_replace('/\D+/', '', $message->phone) }}" target="_blank" rel="noopener"><i class="bi bi-whatsapp" aria-hidden="true"></i> WhatsApp</a>
                        @endif
                        <span class="spacer" style="flex:1;"></span>
                        <form action="{{ route('admin.messages.destroy', $message) }}" method="POST" data-confirm="Delete this inquiry permanently?">
                            @csrf
                            @method('DELETE')
                            <button class="btn btn-danger-soft" type="submit"><i class="bi bi-trash3" aria-hidden="true"></i> Delete</button>
                        </form>
                    </div>
                </div>
            </div>

            <div class="panel">
                <div class="panel-head"><h2>Update status</h2></div>
                <div class="panel-body">
                    <form action="{{ route('admin.messages.status', $message) }}" method="POST" class="d-flex flex-wrap gap-2 align-items-end">
                        @csrf
                        @method('PATCH')
                        <div style="flex:1;min-width:200px;">
                            <label class="form-label" for="status">Inquiry status</label>
                            <select class="form-select" id="status" name="status">
                                @foreach (['new' => 'New', 'read' => 'Read', 'replied' => 'Replied', 'archived' => 'Archived'] as $value => $label)
                                    <option value="{{ $value }}" @selected($message->status === $value)>{{ $label }}</option>
                                @endforeach
                            </select>
                        </div>
                        <button class="btn btn-brand" type="submit"><i class="bi bi-check2" aria-hidden="true"></i> Save status</button>
                    </form>
                    <p class="form-hint mb-0 mt-2">Marking as replied records the current time. Read and reply events are added to the activity log.</p>
                </div>
            </div>
        </div>

        <div class="panel">
            <div class="panel-head"><h2>Contact details</h2></div>
            <div class="panel-body">
                <dl class="detail-list mb-0">
                    <div class="detail-row"><dt>Name</dt><dd>{{ $message->name }}</dd></div>
                    <div class="detail-row"><dt>Email</dt><dd><a href="mailto:{{ $message->email }}">{{ $message->email }}</a></dd></div>
                    <div class="detail-row"><dt>Phone</dt><dd>{{ $message->phone ?: '—' }}</dd></div>
                    <div class="detail-row"><dt>Company</dt><dd>{{ $message->company ?: '—' }}</dd></div>
                    <div class="detail-row"><dt>Service</dt><dd>{{ $message->service_interest ?: '—' }}</dd></div>
                    <div class="detail-row"><dt>Budget</dt><dd>{{ $message->budget ?: '—' }}</dd></div>
                    <div class="detail-row"><dt>Preferred contact</dt><dd style="text-transform:capitalize;">{{ $message->preferred_contact }}</dd></div>
                    <div class="detail-row"><dt>Received</dt><dd>{{ $message->created_at?->format('M j, Y H:i') }}</dd></div>
                    <div class="detail-row"><dt>Read at</dt><dd>{{ $message->read_at?->format('M j, Y H:i') ?? '—' }}</dd></div>
                    <div class="detail-row"><dt>Replied at</dt><dd>{{ $message->replied_at?->format('M j, Y H:i') ?? '—' }}</dd></div>
                    <div class="detail-row"><dt>IP address</dt><dd class="small-muted">{{ $message->ip_address ?: '—' }}</dd></div>
                    <div class="detail-row"><dt>User agent</dt><dd class="small-muted" style="word-break:break-word;">{{ $message->user_agent ?: '—' }}</dd></div>
                </dl>
            </div>
        </div>
    </div>
@endsection
