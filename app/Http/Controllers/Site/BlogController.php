<?php

namespace App\Http\Controllers\Site;

use App\Http\Controllers\Controller;
use App\Models\BlogCategory;
use App\Models\BlogPost;
use Illuminate\Http\Request;

class BlogController extends Controller
{
    public function index(Request $request)
    {
        $categories = BlogCategory::withCount(['posts' => fn ($q) => $q->published()])->get();

        $query = BlogPost::published()->with(['category', 'author']);

        if ($request->filled('category')) {
            $query->whereHas('category', fn ($q) => $q->where('slug', $request->query('category')));
        }

        if ($request->filled('q')) {
            $term = trim((string) $request->query('q'));
            $query->where(function ($q) use ($term) {
                $q->where('title', 'like', "%{$term}%")
                    ->orWhere('excerpt', 'like', "%{$term}%")
                    ->orWhere('body', 'like', "%{$term}%");
            });
        }

        $featured = null;
        if (! $request->filled('category') && ! $request->filled('q')) {
            $featured = BlogPost::published()->with(['category', 'author'])
                ->where('is_featured', true)->latest('published_at')->first();
        }

        $posts = $query->when($featured, fn ($q) => $q->where('id', '!=', $featured->id))
            ->latest('published_at')->paginate(6)->withQueryString();

        return view('blog.index', [
            'posts' => $posts,
            'featured' => $featured,
            'categories' => $categories,
            'seo' => [
                'title' => 'Insights & Articles',
                'description' => 'Practical articles on web development, business automation, UI/UX design and digital growth from the Creative Brights Technology team.',
                'canonical' => route('blog.index'),
            ],
        ]);
    }

    public function show(BlogPost $post)
    {
        abort_unless($post->status === 'published' && $post->published_at && $post->published_at->isPast(), 404);

        $post->increment('views');
        $post->load(['category', 'author']);

        $related = BlogPost::published()->with('category')
            ->where('id', '!=', $post->id)
            ->when($post->blog_category_id, fn ($q) => $q->where('blog_category_id', $post->blog_category_id))
            ->latest('published_at')->take(3)->get();

        return view('blog.show', [
            'post' => $post,
            'related' => $related,
            'seo' => [
                'title' => $post->meta_title ?: $post->title,
                'description' => $post->meta_description ?: $post->excerpt,
                'canonical' => route('blog.show', $post),
                'image' => media_url($post->featured_image),
                'type' => 'article',
                'schema' => 'article',
                'post' => $post,
            ],
        ]);
    }
}
