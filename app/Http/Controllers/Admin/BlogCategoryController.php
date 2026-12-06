<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Admin\Concerns\HandlesContent;
use App\Http\Controllers\Controller;
use App\Models\BlogCategory;
use Illuminate\Http\Request;

class BlogCategoryController extends Controller
{
    use HandlesContent;

    public function index()
    {
        $categories = BlogCategory::withCount('posts')->orderBy('name')->get();

        return view('admin.blog-categories.index', compact('categories'));
    }

    public function store(Request $request)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:120'],
            'slug' => ['nullable', 'string', 'max:140', 'unique:blog_categories,slug'],
            'description' => ['nullable', 'string', 'max:255'],
            'color' => ['nullable', 'string', 'max:20'],
        ]);

        BlogCategory::create([
            'name' => $validated['name'],
            'slug' => $this->slug($validated['slug'] ?? '' ?: $validated['name'], $validated['name']),
            'description' => $validated['description'] ?? null,
            'color' => ($validated['color'] ?? null) ?: '#0756D8',
        ]);

        return back()->with('success', 'Category added.');
    }

    public function update(Request $request, BlogCategory $blogCategory)
    {
        $validated = $request->validate([
            'name' => ['required', 'string', 'max:120'],
            'slug' => ['nullable', 'string', 'max:140', 'unique:blog_categories,slug,'.$blogCategory->id],
            'description' => ['nullable', 'string', 'max:255'],
            'color' => ['nullable', 'string', 'max:20'],
        ]);

        $blogCategory->update([
            'name' => $validated['name'],
            'slug' => $this->slug($validated['slug'] ?? '' ?: $validated['name'], $validated['name']),
            'description' => $validated['description'] ?? null,
            'color' => ($validated['color'] ?? null) ?: '#0756D8',
        ]);

        return back()->with('success', 'Category updated.');
    }

    public function destroy(BlogCategory $blogCategory)
    {
        $blogCategory->delete();

        return back()->with('success', 'Category deleted. Posts are now uncategorised.');
    }
}
