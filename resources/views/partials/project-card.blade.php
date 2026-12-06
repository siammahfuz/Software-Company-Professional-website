@php
    $techs = collect($project->technologies ?? [])->take(4);
@endphp
<article class="project-card reveal">
    <div class="project-media">
        @if ($project->category)
            <span class="project-cat">{{ $project->category->name }}</span>
        @endif
        <img src="{{ media_url($project->cover_image) }}" alt="{{ $project->title }} interface preview" loading="lazy" width="800" height="500">
    </div>
    <div class="project-body">
        <h3><a href="{{ route('projects.show', $project) }}">{{ $project->title }}</a></h3>
        <p>{{ $project->short_description }}</p>
        <div class="tech-chips">
            @foreach ($techs as $tech)
                <span class="tech-chip">{{ $tech }}</span>
            @endforeach
        </div>
        <div class="project-foot">
            <a class="card-link" href="{{ route('projects.show', $project) }}">
                View case study <i class="bi bi-arrow-right" aria-hidden="true"></i>
            </a>
            <div class="project-links">
                @if ($project->github_url)
                    <a href="{{ $project->github_url }}" target="_blank" rel="noopener" aria-label="{{ $project->title }} on GitHub">
                        <i class="bi bi-github" aria-hidden="true"></i>
                    </a>
                @endif
                @if ($project->live_url)
                    <a href="{{ $project->live_url }}" target="_blank" rel="noopener" aria-label="{{ $project->title }} live site">
                        <i class="bi bi-box-arrow-up-right" aria-hidden="true"></i>
                    </a>
                @endif
            </div>
        </div>
    </div>
</article>
