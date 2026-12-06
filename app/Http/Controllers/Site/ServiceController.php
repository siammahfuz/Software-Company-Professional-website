<?php

namespace App\Http\Controllers\Site;

use App\Http\Controllers\Controller;
use App\Models\Service;

class ServiceController extends Controller
{
    public function show(Service $service)
    {
        abort_unless($service->is_published, 404);

        $otherServices = Service::published()->ordered()
            ->where('id', '!=', $service->id)->take(5)->get();

        return view('services.show', [
            'service' => $service,
            'otherServices' => $otherServices,
            'seo' => [
                'title' => $service->meta_title ?: $service->title,
                'description' => $service->meta_description ?: $service->excerpt,
                'canonical' => route('services.show', $service),
                'schema' => 'service',
                'service' => $service,
            ],
        ]);
    }
}
