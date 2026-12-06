<?php

namespace Tests\Feature;

use App\Mail\InquiryConfirmationMail;
use App\Mail\NewInquiryMail;
use App\Models\ContactMessage;
use App\Models\NewsletterSubscriber;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Mail;
use Tests\TestCase;

class ContactAndNewsletterTest extends TestCase
{
    use RefreshDatabase;

    protected bool $seed = true;

    public function test_contact_form_stores_inquiry_and_sends_mail(): void
    {
        Mail::fake();

        $response = $this->postJson(route('contact.store'), [
            'name' => 'Test Client',
            'email' => 'client@example.com',
            'phone' => '+8801000000000',
            'company' => 'Acme Ltd',
            'service_interest' => 'Web Development',
            'budget' => '$5,000 - $10,000',
            'message' => 'We would like to discuss a new Laravel application for our business.',
            'preferred_contact' => 'email',
            'consent' => '1',
        ]);

        $response->assertOk()->assertJson(['success' => true]);

        $this->assertDatabaseHas('contact_messages', [
            'email' => 'client@example.com',
            'name' => 'Test Client',
            'status' => 'new',
        ]);

        Mail::assertSent(NewInquiryMail::class);
        Mail::assertSent(InquiryConfirmationMail::class);
    }

    public function test_contact_form_requires_valid_data(): void
    {
        $before = ContactMessage::count();

        $this->postJson(route('contact.store'), [])
            ->assertStatus(422)
            ->assertJsonValidationErrors(['name', 'email', 'message', 'consent']);

        $this->assertSame($before, ContactMessage::count());
    }

    public function test_honeypot_submission_is_silently_accepted_without_storing(): void
    {
        $this->postJson(route('contact.store'), [
            'website' => 'http://spam.example',
            'name' => 'Spammer',
            'email' => 'spam@example.com',
            'message' => 'Buy cheap things from our spam website right now.',
            'consent' => '1',
        ])->assertOk()->assertJson(['success' => true]);

        $this->assertDatabaseMissing('contact_messages', ['email' => 'spam@example.com']);
    }

    public function test_newsletter_subscribe_and_unsubscribe_flow(): void
    {
        $this->postJson(route('newsletter.subscribe'), ['email' => 'newsletter@example.com'])
            ->assertOk()
            ->assertJson(['success' => true]);

        $subscriber = NewsletterSubscriber::where('email', 'newsletter@example.com')->firstOrFail();
        $this->assertSame('active', $subscriber->status);
        $this->assertNotEmpty($subscriber->token);

        $this->get(route('newsletter.unsubscribe', $subscriber->token))->assertOk();

        $this->assertSame('unsubscribed', $subscriber->fresh()->status);
    }

    public function test_newsletter_rejects_invalid_email(): void
    {
        $this->postJson(route('newsletter.subscribe'), ['email' => 'not-an-email'])
            ->assertStatus(422)
            ->assertJsonValidationErrors(['email']);
    }
}
