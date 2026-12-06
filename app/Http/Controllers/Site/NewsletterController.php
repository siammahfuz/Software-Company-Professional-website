<?php

namespace App\Http\Controllers\Site;

use App\Http\Controllers\Controller;
use App\Models\NewsletterSubscriber;
use Illuminate\Http\Request;

class NewsletterController extends Controller
{
    public function subscribe(Request $request)
    {
        $validated = $request->validate([
            'email' => ['required', 'email:rfc', 'max:180'],
        ]);

        $subscriber = NewsletterSubscriber::where('email', $validated['email'])->first();

        if ($subscriber) {
            if ($subscriber->status === 'unsubscribed') {
                $subscriber->update([
                    'status' => 'active',
                    'unsubscribed_at' => null,
                    'subscribed_at' => now(),
                    'ip_address' => $request->ip(),
                ]);
            }

            return $this->respond($request, 'You are already subscribed. Thank you!');
        }

        NewsletterSubscriber::create([
            'email' => $validated['email'],
            'status' => 'active',
            'ip_address' => $request->ip(),
            'subscribed_at' => now(),
        ]);

        return $this->respond($request, 'You are subscribed. Thank you for joining our newsletter.');
    }

    public function unsubscribe(string $token)
    {
        $subscriber = NewsletterSubscriber::where('token', $token)->first();

        if ($subscriber) {
            $subscriber->update([
                'status' => 'unsubscribed',
                'unsubscribed_at' => now(),
            ]);
        }

        return view('newsletter.unsubscribed', ['email' => $subscriber?->email]);
    }

    private function respond(Request $request, string $message)
    {
        if ($request->expectsJson()) {
            return response()->json(['success' => true, 'message' => $message]);
        }

        return back()->with('status', $message);
    }
}
