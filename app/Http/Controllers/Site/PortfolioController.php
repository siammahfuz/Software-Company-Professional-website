<?php

namespace App\Http\Controllers\Site;

use App\Http\Controllers\Controller;
use App\Models\Project;
use App\Models\ProjectCategory;
use App\Models\Service;

class PortfolioController extends Controller
{
    public function index()
    {
        $categories = ProjectCategory::orderBy('sort_order')->get();
        $projects = Project::published()->with('category')->orderBy('sort_order')->get();
        $services = Service::published()->ordered()->take(3)->get();

        return view('projects.index', [
            'categories' => $categories,
            'projects' => $projects,
            'services' => $services,
            'seo' => [
                'title' => 'Our Work & Portfolio',
                'description' => 'Selected projects by Creative Brights Technology: e-commerce platforms, course marketplaces, CRM, HRM, invoicing and school management systems.',
                'canonical' => route('projects.index'),
            ],
        ]);
    }

    public function show(Project $project)
    {
        abort_unless($project->is_published, 404);

        $project->load(['category', 'images']);

        $related = Project::published()
            ->where('id', '!=', $project->id)
            ->when($project->project_category_id, fn ($q) => $q->where('project_category_id', $project->project_category_id))
            ->orderBy('sort_order')
            ->take(2)
            ->get();

        if ($related->count() < 2) {
            $related = Project::published()->where('id', '!=', $project->id)
                ->orderBy('sort_order')->take(2)->get();
        }

        return view('projects.show', [
            'project' => $project,
            'related' => $related,
            'seo' => [
                'title' => $project->meta_title ?: $project->title,
                'description' => $project->meta_description ?: $project->short_description,
                'canonical' => route('projects.show', $project),
                'image' => media_url($project->cover_image),
                'type' => 'article',
                'schema' => 'project',
                'project' => $project,
            ],
        ]);
    }
}
