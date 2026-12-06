<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\SiteSetting;
use App\Models\SocialLink;
use Illuminate\Http\Request;

class SettingController extends Controller
{
    public function index()
    {
        $settings = SiteSetting::orderBy('group')->orderBy('id')->get()->groupBy('group');
        $socials = SocialLink::orderBy('sort_order')->get();

        return view('admin.settings.index', compact('settings', 'socials'));
    }

    public function update(Request $request)
    {
        $input = $request->input('settings', []);
        $allowed = SiteSetting::pluck('type', 'key')->all();
        $updated = 0;

        foreach ($allowed as $key => $type) {
            if (! array_key_exists($key, $input)) {
                continue;
            }

            $value = $input[$key];

            if ($type === 'password' && blank($value)) {
                continue;
            }

            if (is_array($value)) {
                $value = implode(',', $value);
            }

            SiteSetting::put($key, $value);
            $updated++;
        }

        SiteSetting::flush();
        \App\Models\ActivityLog::record('settings.updated', 'Updated site settings ('.$updated.' values)');

        return redirect()->route('admin.settings.index')->with('success', 'Settings saved successfully.');
    }

    public function storeSocial(Request $request)
    {
        $validated = $request->validate([
            'platform' => ['required', 'string', 'max:80'],
            'url' => ['required', 'url', 'max:255'],
            'icon' => ['nullable', 'string', 'max:60'],
            'sort_order' => ['nullable', 'integer', 'min:0'],
        ]);

        SocialLink::create([
            'platform' => $validated['platform'],
            'url' => $validated['url'],
            'icon' => ($validated['icon'] ?? null) ?: 'bi-link-45deg',
            'sort_order' => (int) ($validated['sort_order'] ?? 0),
            'is_active' => true,
        ]);

        return back()->with('success', 'Social link added.');
    }

    public function updateSocial(Request $request, SocialLink $social)
    {
        $validated = $request->validate([
            'platform' => ['required', 'string', 'max:80'],
            'url' => ['required', 'url', 'max:255'],
            'icon' => ['nullable', 'string', 'max:60'],
            'sort_order' => ['nullable', 'integer', 'min:0'],
        ]);

        $social->update([
            'platform' => $validated['platform'],
            'url' => $validated['url'],
            'icon' => ($validated['icon'] ?? null) ?: 'bi-link-45deg',
            'sort_order' => (int) ($validated['sort_order'] ?? 0),
            'is_active' => $request->boolean('is_active'),
        ]);

        return back()->with('success', 'Social link updated.');
    }

    public function destroySocial(SocialLink $social)
    {
        $social->delete();

        return back()->with('success', 'Social link removed.');
    }
}
