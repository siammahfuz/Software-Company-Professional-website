<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Admin\Concerns\HandlesContent;
use App\Http\Controllers\Controller;
use App\Models\Service;
use Illuminate\Http\Request;

class ServiceController extends Controller
{
    use HandlesContent;

    public function index(Request $request)
    {
        $services = Service::query()
            ->when($request->filled('q'), function ($q) use ($request) {
                $term = $request->query('q');
                $q->where('title', 'like', "%{$term}%")
                    ->orWhere('excerpt', 'like', "%{$term}%");
            })
            ->orderBy('sort_order')->orderBy('title')
            ->paginate(12)->withQueryString();

        return view('admin.services.index', compact('services'));
    }

    public function create()
    {
        return view('admin.services.form', ['service' => new Service(['is_published' => true])]);
    }

    public function store(Request $request)
    {
        $data = $this->validated($request);
        $data['hero_image'] = $this->upload($request, 'hero_image', 'services');
        Service::create($data);

        return redirect()->route('admin.services.index')->with('success', 'Service created successfully.');
    }

    public function edit(Service $service)
    {
        return view('admin.services.form', compact('service'));
    }

    public function update(Request $request, Service $service)
    {
        $data = $this->validated($request, $service);
        $data['hero_image'] = $this->upload($request, 'hero_image', 'services', $service->hero_image);
        $service->update($data);

        return redirect()->route('admin.services.index')->with('success', 'Service updated successfully.');
    }

    public function destroy(Service $service)
    {
        $service->delete();

        return redirect()->route('admin.services.index')->with('success', 'Service moved to trash.');
    }

    private function validated(Request $request, ?Service $service = null): array
    {
        $validated = $request->validate([
            'title' => ['required', 'string', 'max:180'],
            'slug' => ['nullable', 'string', 'max:190', 'unique:services,slug'.($service ? ','.$service->id : '')],
            'icon' => ['nullable', 'string', 'max:60'],
            'tagline' => ['nullable', 'string', 'max:255'],
            'excerpt' => ['required', 'string', 'max:600'],
            'description' => ['required', 'string'],
            'challenges_text' => ['nullable', 'string'],
            'solutions_text' => ['nullable', 'string'],
            'features_text' => ['nullable', 'string'],
            'technologies_text' => ['nullable', 'string'],
            'faqs_text' => ['nullable', 'string'],
            'meta_title' => ['nullable', 'string', 'max:190'],
            'meta_description' => ['nullable', 'string', 'max:300'],
            'sort_order' => ['nullable', 'integer', 'min:0'],
        ]);

        return [
            'title' => $validated['title'],
            'slug' => $this->slug($validated['slug'] ?? '' ?: $validated['title'], $validated['title']),
            'icon' => ($validated['icon'] ?? null) ?: 'bi-code-slash',
            'accent' => 'blue',
            'tagline' => $validated['tagline'] ?? null,
            'excerpt' => $validated['excerpt'],
            'description' => $validated['description'],
            'challenges' => $this->lines($validated['challenges_text'] ?? null),
            'solutions' => $this->lines($validated['solutions_text'] ?? null),
            'features' => $this->lines($validated['features_text'] ?? null),
            'technologies' => $this->lines($validated['technologies_text'] ?? null),
            'faqs' => $this->faqLines($validated['faqs_text'] ?? null),
            'meta_title' => $validated['meta_title'] ?? null,
            'meta_description' => $validated['meta_description'] ?? null,
            'is_featured' => $request->boolean('is_featured'),
            'is_published' => $request->boolean('is_published'),
            'sort_order' => (int) ($validated['sort_order'] ?? 0),
        ];
    }
}
