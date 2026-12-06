@extends('layouts.app')

@section('content')
    <section class="page-hero">
        <div class="container">
            @include('partials.breadcrumbs', ['items' => ['Portfolio' => null]])
            <span class="eyebrow">Our work</span>
            <h1>Digital products built for real operations.</h1>
            <p>Explore selected projects from our portfolio. Each system was designed around a specific business problem, with source code published on GitHub where available.</p>
        </div>
    </section>

    <section class="section">
        <div class="container">
            <div class="filter-bar">
                <div class="filter-pills" role="group" aria-label="Filter projects by category">
                    <button class="filter-pill active" type="button" data-filter="all">All projects</button>
                    @foreach ($categories as $category)
                        <button class="filter-pill" type="button" data-filter="{{ $category->slug }}">{{ $category->name }}</button>
                    @endforeach
                </div>
                <div class="filter-search">
                    <i class="bi bi-search" aria-hidden="true"></i>
                    <label class="visually-hidden" for="projectSearch">Search projects</label>
                    <input id="projectSearch" type="search" placeholder="Search projects or technology…" data-project-search autocomplete="off">
                </div>
            </div>

            <div class="projects-grid" id="projectGrid">
                @foreach ($projects as $project)
                    <div class="project-filter-item" data-category="{{ $project->category?->slug ?? 'uncategorised' }}"
                         data-search="{{ Str::lower($project->title.' '.$project->short_description.' '.implode(' ', $project->technologies ?? []).' '.($project->category?->name ?? '')) }}">
                        @include('partials.project-card', ['project' => $project])
                    </div>
                @endforeach
            </div>

            <div class="empty-state mt-4" id="projectEmpty" hidden>
                <i class="bi bi-search" aria-hidden="true"></i>
                <h3>No projects match your search</h3>
                <p>Try a different keyword or select another category.</p>
            </div>
        </div>
    </section>

    <section class="section bg-soft">
        <div class="container">
            <div class="section-head centered reveal">
                <span class="eyebrow">How these were built</span>
                <h2>Every project starts with a real business requirement.</h2>
                <p>We do not build demos for the sake of it. Each system in this portfolio addresses a workflow, a customer journey or an operational gap.</p>
            </div>
            <div class="row g-4">
                @foreach ($services as $service)
                    <div class="col-md-4 reveal">
                        <div class="value-card h-100">
                            <i class="bi {{ $service->icon }}" aria-hidden="true"></i>
                            <h3>{{ $service->title }}</h3>
                            <p>{{ Str::limit($service->excerpt, 110) }}</p>
                            <a class="card-link mt-3 d-inline-flex" href="{{ route('services.show', $service) }}">Learn more <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                        </div>
                    </div>
                @endforeach
            </div>
        </div>
    </section>

    <section class="cta-section">
        <div class="container">
            <div class="cta-panel reveal">
                <div class="cta-content">
                    <div>
                        <span class="eyebrow eyebrow-light">Your project next</span>
                        <h2>Have a similar challenge?</h2>
                        <p>Tell us what is slowing your business down. We will help you decide whether a new system, an integration or a process change is the right answer.</p>
                    </div>
                    <div class="cta-actions">
                        <a class="btn btn-white btn-lg" href="{{ route('contact') }}#contact-form">Discuss your project <i class="bi bi-arrow-right" aria-hidden="true"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection

@push('scripts')
<script>
(function () {
    const grid = document.getElementById('projectGrid');
    if (!grid) return;
    const items = Array.from(grid.querySelectorAll('.project-filter-item'));
    const pills = Array.from(document.querySelectorAll('[data-filter]'));
    const search = document.querySelector('[data-project-search]');
    const empty = document.getElementById('projectEmpty');
    let active = 'all';

    function apply() {
        const term = (search?.value || '').trim().toLowerCase();
        let visible = 0;

        items.forEach((item) => {
            const categoryMatch = active === 'all' || item.dataset.category === active;
            const searchMatch = !term || (item.dataset.search || '').includes(term);
            const show = categoryMatch && searchMatch;
            item.style.display = show ? '' : 'none';
            if (show) visible++;
        });

        if (empty) empty.hidden = visible !== 0;
        if (grid) grid.style.display = visible === 0 ? 'none' : '';
    }

    pills.forEach((pill) => {
        pill.addEventListener('click', () => {
            pills.forEach((p) => p.classList.remove('active'));
            pill.classList.add('active');
            active = pill.dataset.filter;
            apply();
        });
    });

    if (search) search.addEventListener('input', apply);
})();
</script>
@endpush
