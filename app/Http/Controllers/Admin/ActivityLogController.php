<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use Illuminate\Http\Request;

class ActivityLogController extends Controller
{
    public function index(Request $request)
    {
        $logs = ActivityLog::with('user')
            ->when($request->filled('q'), function ($q) use ($request) {
                $term = $request->query('q');
                $q->where('action', 'like', "%{$term}%")
                    ->orWhere('description', 'like', "%{$term}%");
            })
            ->latest()->paginate(25)->withQueryString();

        return view('admin.activity.index', compact('logs'));
    }
}
