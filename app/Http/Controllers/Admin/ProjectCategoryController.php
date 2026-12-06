<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Admin\Concerns\HandlesContent;
use App\Http\Controllers\Controller;
use App\Models\ProjectCategory;
use Illuminate\Http\Request;

class ProjectCategoryController extends Controller
{
    use HandlesContent;

    public function index()
    {
        $categories = ProjectCategory::withCount('projects')->orderBy('sort_order')->get();

        return view('admin.project-categories.index', compact('categories'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:120'],
            'slug' => ['nullable', 'string', 'max:140', 'unique:project_categories,slug'],
            'description' => ['nullable', 'string', 'max:255'],
            'color' => ['nullable', 'string', 'max:20'],
            'sort_order' => ['nullable', 'integer', 'min:0'],
        ]);

        ProjectCategory::create([
            'name' => $validated['name'],
            'slug' => $this->slug($validated['slug'] ?? '' ?: $validated['name'], $validated['name']),
            'description' => $validated['description'] ?? null,
            'color' => ($validated['color'] ?? null) ?: '#0756D8',
            'sort_order' => (int) ($validated['sort_order'] ?? 0),
        ]);

        return back()->with('success', 'Category added.');
    }

    public function update(Request $request, ProjectCategory $projectCategory)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:120'],
            'slug' => ['nullable', 'string', 'max:140', 'unique:project_categories,slug,'.$projectCategory->id],
            'description' => ['nullable', 'string', 'max:255'],
            'color' => ['nullable', 'string', 'max:20'],
            'sort_order' => ['nullable', 'integer', 'min:0'],
        ]);

        $projectCategory->update([
            'name' => $validated['name'],
            'slug' => $this->slug($validated['slug'] ?? '' ?: $validated['name'], $validated['name']),
            'description' => $validated['description'] ?? null,
            'color' => ($validated['color'] ?? null) ?: '#0756D8',
            'sort_order' => (int) ($validated['sort_order'] ?? 0),
        ]);

        return back()->with('success', 'Category updated.');
    }

    public function destroy(ProjectCategory $projectCategory)
    {
        $projectCategory->delete();

        return back()->with('success', 'Category deleted. Its projects are now uncategorised.');
    }
}
