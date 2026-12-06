<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Admin\Concerns\HandlesContent;
use App\Http\Controllers\Controller;
use App\Models\BlogCategory;
use App\Models\BlogPost;
use Illuminate\Http\Request;
use Illuminate\Support\Str;

class BlogPostController extends Controller
{
    use HandlesContent;

    public function index(Request $request)
    {
        $posts = BlogPost::with(['category', 'author'])
            ->when($request->filled('q'), fn ($q) => $q->where('title', 'like', '%'.$request->query('q').'%'))
            ->when($request->filled('status'), fn ($q) => $q->where('status', $request->query('status')))
            ->latest()->paginate(12)->withQueryString();

        return view('admin.blog.index', compact('posts'));
    }

    public function create()
    {
        $categories = BlogCategory::orderBy('name')->get();

        return view('admin.blog.form', [
            'post' => new BlogPost(['status' => 'draft']),
            'categories' => $categories,
        ]);
    }

    public function store(Request $request)
    {
        $data = $this->validated($request);
        $data['featured_image'] = $this->upload($request, 'featured_image', 'blog');
        $data['user_id'] = auth()->id();
        BlogPost::create($data);

        return redirect()->route('admin.blog.index')->with('success', 'Article created.');
    }

    public function edit(BlogPost $post)
    {
        $categories = BlogCategory::orderBy('name')->get();

        return view('admin.blog.form', compact('post', 'categories'));
    }

    public function update(Request $request, BlogPost $post)
    {
        $data = $this->validated($request, $post);
        $data['featured_image'] = $this->upload($request, 'featured_image', 'blog', $post->featured_image);
        $post->update($data);

        return redirect()->route('admin.blog.index')->with('success', 'Article updated.');
    }

    public function destroy(BlogPost $post)
    {
        $post->delete();

        return redirect()->route('admin.blog.index')->with('success', 'Article moved to trash.');
    }

    private function validated(Request $request, ?BlogPost $post = null): array
    {
        $validated = $request->validate([
            'title' => ['required', 'string', 'max:190'],
            'slug' => ['nullable', 'string', 'max:200', 'unique:blog_posts,slug'.($post ? ','.$post->id : '')],
            'blog_category_id' => ['nullable', 'exists:blog_categories,id'],
            'excerpt' => ['required', 'string', 'max:600'],
            'body' => ['required', 'string'],
            'status' => ['required', 'in:draft,published'],
            'published_at' => ['nullable', 'date'],
            'meta_title' => ['nullable', 'string', 'max:190'],
            'meta_description' => ['nullable', 'string', 'max:300'],
        ]);

        $publishedAt = $validated['published_at'] ?? null;
        if ($validated['status'] === 'published' && blank($publishedAt)) {
            $publishedAt = $post?->published_at ?? now();
        }

        return [
            'title' => $validated['title'],
            'slug' => $this->slug($validated['slug'] ?? '' ?: $validated['title'], $validated['title']),
            'blog_category_id' => $validated['blog_category_id'] ?? null,
            'excerpt' => $validated['excerpt'],
            'body' => $validated['body'],
            'status' => $validated['status'],
            'published_at' => $validated['status'] === 'published' ? $publishedAt : null,
            'meta_title' => $validated['meta_title'] ?? null,
            'meta_description' => $validated['meta_description'] ?? null,
            'is_featured' => $request->boolean('is_featured'),
        ];
    }
}
