<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Admin\Concerns\HandlesContent;
use App\Http\Controllers\Controller;
use App\Models\Project;
use App\Models\ProjectCategory;
use App\Models\ProjectImage;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;

class ProjectController extends Controller
{
    use HandlesContent;

    public function index(Request $request)
    {
        $projects = Project::with('category')
            ->when($request->filled('q'), fn ($q) => $q->where('title', 'like', '%'.$request->query('q').'%'))
            ->when($request->filled('category'), fn ($q) => $q->where('project_category_id', $request->query('category')))
            ->orderBy('sort_order')->paginate(12)->withQueryString();

        $categories = ProjectCategory::orderBy('sort_order')->get();

        return view('admin.projects.index', compact('projects', 'categories'));
    }

    public function create()
    {
        $categories = ProjectCategory::orderBy('sort_order')->get();

        return view('admin.projects.form', [
            'project' => new Project(['is_published' => true]),
            'categories' => $categories,
        ]);
    }

    public function store(Request $request)
    {
        $data = $this->validated($request);
        $data['cover_image'] = $this->upload($request, 'cover_image', 'projects');

        $project = Project::create($data);
        $this->storeGallery($request, $project);

        return redirect()->route('admin.projects.index')->with('success', 'Project created successfully.');
    }

    public function edit(Project $project)
    {
        $project->load('images');
        $categories = ProjectCategory::orderBy('sort_order')->get();

        return view('admin.projects.form', compact('project', 'categories'));
    }

    public function update(Request $request, Project $project)
    {
        $data = $this->validated($request, $project);
        $data['cover_image'] = $this->upload($request, 'cover_image', 'projects', $project->cover_image);
        $project->update($data);
        $this->storeGallery($request, $project);

        return redirect()->route('admin.projects.index')->with('success', 'Project updated successfully.');
    }

    public function destroy(Project $project)
    {
        $project->delete();

        return redirect()->route('admin.projects.index')->with('success', 'Project moved to trash.');
    }

    public function destroyImage(Project $project, ProjectImage $image)
    {
        abort_unless($image->project_id === $project->id, 404);

        if (! str_starts_with($image->image_path, 'assets/')) {
            Storage::disk('public')->delete($image->image_path);
        }

        $image->delete();

        return back()->with('success', 'Gallery image removed.');
    }

    private function storeGallery(Request $request, Project $project): void
    {
        if (! $request->hasFile('gallery')) {
            return;
        }

        $request->validate([
            'gallery' => ['array'],
            'gallery.*' => ['image', 'mimes:jpg,jpeg,png,webp,gif', 'max:4096'],
        ]);

        $order = (int) $project->images()->max('sort_order');

        foreach ($request->file('gallery') as $file) {
            $project->images()->create([
                'image_path' => $file->store('projects/gallery', 'public'),
                'sort_order' => ++$order,
            ]);
        }
    }

    private function validated(Request $request, ?Project $project = null): array
    {
        $validated = $request->validate([
            'title' => ['required', 'string', 'max:180'],
            'slug' => ['nullable', 'string', 'max:190', 'unique:projects,slug'.($project ? ','.$project->id : '')],
            'project_category_id' => ['nullable', 'exists:project_categories,id'],
            'client_name' => ['nullable', 'string', 'max:150'],
            'short_description' => ['required', 'string', 'max:500'],
            'description' => ['required', 'string'],
            'technologies_text' => ['nullable', 'string'],
            'features_text' => ['nullable', 'string'],
            'github_url' => ['nullable', 'url', 'max:255'],
            'live_url' => ['nullable', 'url', 'max:255'],
            'completed_at' => ['nullable', 'date'],
            'meta_title' => ['nullable', 'string', 'max:190'],
            'meta_description' => ['nullable', 'string', 'max:300'],
            'sort_order' => ['nullable', 'integer', 'min:0'],
        ]);

        return [
            'title' => $validated['title'],
            'slug' => $this->slug($validated['slug'] ?? '' ?: $validated['title'], $validated['title']),
            'project_category_id' => $validated['project_category_id'] ?? null,
            'client_name' => $validated['client_name'] ?? null,
            'short_description' => $validated['short_description'],
            'description' => $validated['description'],
            'technologies' => $this->lines($validated['technologies_text'] ?? null),
            'features' => $this->lines($validated['features_text'] ?? null),
            'github_url' => $validated['github_url'] ?? null,
            'live_url' => $validated['live_url'] ?? null,
            'completed_at' => $validated['completed_at'] ?? null,
            'is_featured' => $request->boolean('is_featured'),
            'is_published' => $request->boolean('is_published'),
            'sort_order' => (int) ($validated['sort_order'] ?? 0),
            'meta_title' => $validated['meta_title'] ?? null,
            'meta_description' => $validated['meta_description'] ?? null,
        ];
    }
}
