<?php

namespace App\Http\Controllers\Site;

use App\Http\Controllers\Controller;
use App\Mail\InquiryConfirmationMail;
use App\Mail\NewInquiryMail;
use App\Models\ContactMessage;
use App\Models\Faq;
use App\Models\Service;
use App\Support\MailConfig;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;

class ContactController extends Controller
{
    public function index()
    {
        $services = Service::published()->ordered()->get(['id', 'title', 'slug']);
        $faqs = Faq::published()->orderBy('sort_order')->take(5)->get();

        return view('contact', [
            'services' => $services,
            'faqs' => $faqs,
            'seo' => [
                'title' => 'Contact Us',
                'description' => 'Talk to Creative Brights Technology about your website, web application, CRM, ERP or digital product. Based in Dhaka, working with clients worldwide.',
                'canonical' => route('contact'),
                'schema' => 'contact',
            ],
        ]);
    }

    public function store(Request $request)
    {
        // Simple honeypot: legitimate users never fill this hidden field.
        if (filled($request->input('website'))) {
            return $this->respond($request, true, 'Thank you — your message has been received.');
        }

        $validated = $request->validate([
            'name' => ['required', 'string', 'min:2', 'max:120'],
            'email' => ['required', 'email:rfc', 'max:180'],
            'phone' => ['nullable', 'string', 'max:40'],
            'company' => ['nullable', 'string', 'max:150'],
            'service_interest' => ['nullable', 'string', 'max:150'],
            'budget' => ['nullable', 'string', 'max:60'],
            'message' => ['required', 'string', 'min:10', 'max:5000'],
            'preferred_contact' => ['nullable', 'in:email,phone,whatsapp'],
            'consent' => ['accepted'],
        ]);

        $inquiry = ContactMessage::create([
            'name' => $validated['name'],
            'email' => $validated['email'],
            'phone' => $validated['phone'] ?? null,
            'company' => $validated['company'] ?? null,
            'service_interest' => $validated['service_interest'] ?? null,
            'budget' => $validated['budget'] ?? null,
            'message' => $validated['message'],
            'preferred_contact' => $validated['preferred_contact'] ?? 'email',
            'ip_address' => $request->ip(),
            'user_agent' => substr((string) $request->userAgent(), 0, 1000),
            'status' => 'new',
        ]);

        // Sending mail must never prevent the inquiry from being stored.
        try {
            MailConfig::apply();
            Mail::to(MailConfig::notificationAddress())->send(new NewInquiryMail($inquiry));
            Mail::to($inquiry->email)->send(new InquiryConfirmationMail($inquiry));
        } catch (\Throwable $e) {
            report($e);
        }

        return $this->respond($request, true, 'Thank you, '.$validated['name'].'. Your message has been received and our team will reply within one business day.');
    }

    private function respond(Request $request, bool $success, string $message)
    {
        if ($request->expectsJson()) {
            return response()->json(['success' => $success, 'message' => $message], $success ? 200 : 422);
        }

        return redirect()->route('contact')->with('status', $message);
    }
}
