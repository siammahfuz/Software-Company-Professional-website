<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\ActivityLog;
use App\Models\ContactMessage;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\StreamedResponse;

class MessageController extends Controller
{
    public function index(Request $request)
    {
        $messages = ContactMessage::query()
            ->when($request->filled('status'), fn ($q) => $q->where('status', $request->query('status')))
            ->when($request->filled('q'), function ($q) use ($request) {
                $term = $request->query('q');
                $q->where(function ($inner) use ($term) {
                    $inner->where('name', 'like', "%{$term}%")
                        ->orWhere('email', 'like', "%{$term}%")
                        ->orWhere('company', 'like', "%{$term}%")
                        ->orWhere('message', 'like', "%{$term}%");
                });
            })
            ->latest()->paginate(15)->withQueryString();

        $counts = [
            'all' => ContactMessage::count(),
            'new' => ContactMessage::where('status', 'new')->count(),
            'read' => ContactMessage::where('status', 'read')->count(),
            'replied' => ContactMessage::where('status', 'replied')->count(),
            'archived' => ContactMessage::where('status', 'archived')->count(),
        ];

        return view('admin.messages.index', compact('messages', 'counts'));
    }

    public function show(ContactMessage $message)
    {
        if ($message->status === 'new') {
            $message->update(['status' => 'read', 'read_at' => now()]);
        }

        return view('admin.messages.show', compact('message'));
    }

    public function updateStatus(Request $request, ContactMessage $message)
    {
        $validated = $request->validate([
            'status' => ['required', 'in:new,read,replied,archived'],
        ]);

        $message->update([
            'status' => $validated['status'],
            'read_at' => $message->read_at ?? now(),
            'replied_at' => $validated['status'] === 'replied' ? now() : $message->replied_at,
        ]);

        ActivityLog::record('message.status', 'Changed inquiry status to '.$validated['status'], $message);

        return back()->with('success', 'Inquiry marked as '.$validated['status'].'.');
    }

    public function destroy(ContactMessage $message)
    {
        $message->delete();

        ActivityLog::record('message.deleted', 'Deleted an inquiry from '.$message->email);

        return redirect()->route('admin.messages.index')->with('success', 'Inquiry moved to trash.');
    }

    public function export(Request $request): StreamedResponse
    {
        $query = ContactMessage::query()
            ->when($request->filled('status'), fn ($q) => $q->where('status', $request->query('status')))
            ->latest();

        $filename = 'inquiries-'.now()->format('Y-m-d-His').'.csv';

        return response()->streamDownload(function () use ($query) {
            $out = fopen('php://output', 'w');
            fwrite($out, "\xEF\xBB\xBF");
            fputcsv($out, ['ID', 'Name', 'Email', 'Phone', 'Company', 'Service', 'Budget', 'Preferred contact', 'Message', 'Status', 'Received']);

            $query->chunk(200, function ($messages) use ($out) {
                foreach ($messages as $message) {
                    fputcsv($out, [
                        $message->id,
                        $message->name,
                        $message->email,
                        $message->phone,
                        $message->company,
                        $message->service_interest,
                        $message->budget,
                        $message->preferred_contact,
                        str_replace(["\r", "\n"], ' ', $message->message),
                        $message->status,
                        $message->created_at?->format('Y-m-d H:i'),
                    ]);
                }
            });

            fclose($out);
        }, $filename, ['Content-Type' => 'text/csv']);
    }
}
