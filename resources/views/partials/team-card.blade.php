@php
    $photo = $member->photo ? media_url($member->photo) : null;
@endphp
<article class="team-card {{ $member->is_leadership ? 'is-lead' : '' }} reveal">
    <div class="team-photo">
        @if ($member->is_leadership)
            <span class="team-flag">Leadership</span>
        @endif
        @if ($photo)
            <img src="{{ $photo }}" alt="{{ $member->name }}, {{ $member->position }}" loading="lazy" width="400" height="400">
        @else
            <span class="team-initials" aria-hidden="true">{{ $member->initials }}</span>
        @endif
    </div>
    <div class="team-body">
        <h3>{{ $member->name }}</h3>
        <span class="team-role">{{ $member->position }}</span>
        <div class="team-socials">
            @if ($member->linkedin_url)
                <a href="{{ $member->linkedin_url }}" target="_blank" rel="noopener" aria-label="{{ $member->name }} on LinkedIn"><i class="bi bi-linkedin" aria-hidden="true"></i></a>
            @endif
            @if ($member->github_url)
                <a href="{{ $member->github_url }}" target="_blank" rel="noopener" aria-label="{{ $member->name }} on GitHub"><i class="bi bi-github" aria-hidden="true"></i></a>
            @endif
            @if ($member->twitter_url)
                <a href="{{ $member->twitter_url }}" target="_blank" rel="noopener" aria-label="{{ $member->name }} on X"><i class="bi bi-twitter-x" aria-hidden="true"></i></a>
            @endif
            @if ($member->email)
                <a href="mailto:{{ $member->email }}" aria-label="Email {{ $member->name }}"><i class="bi bi-envelope" aria-hidden="true"></i></a>
            @endif
        </div>
    </div>
</article>
