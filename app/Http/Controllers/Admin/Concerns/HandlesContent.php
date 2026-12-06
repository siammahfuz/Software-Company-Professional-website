<?php

namespace App\Http\Controllers\Admin\Concerns;

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

trait HandlesContent
{
    protected function upload(Request $request, string $field, string $folder, ?string $existing = null): ?string
    {
        if (! $request->hasFile($field)) {
            return $existing;
        }

        $request->validate([
            $field => ['nullable', 'image', 'mimes:jpg,jpeg,png,webp,gif', 'max:4096'],
        ]);

        if ($existing && ! str_starts_with($existing, 'assets/') && Storage::disk('public')->exists($existing)) {
            Storage::disk('public')->delete($existing);
        }

        return $request->file($field)->store($folder, 'public');
    }

    protected function lines(?string $value): array
    {
        if (blank($value)) {
            return [];
        }

        return collect(preg_split('/\r\n|\r|\n/', $value))
            ->map(fn ($line) => trim($line))
            ->filter()
            ->values()
            ->all();
    }

    protected function faqLines(?string $value): array
    {
        return collect($this->lines($value))->map(function ($line) {
            $parts = explode('|', $line, 2);

            return [
                'question' => trim($parts[0] ?? ''),
                'answer' => trim($parts[1] ?? ''),
            ];
        })->filter(fn ($faq) => $faq['question'] !== '')->values()->all();
    }

    protected function faqsToLines(?array $faqs): string
    {
        return collect($faqs ?? [])->map(function ($faq) {
            return ($faq['question'] ?? '').' | '.($faq['answer'] ?? '');
        })->implode("\n");
    }

    protected function slug(string $value, ?string $fallback = null): string
    {
        return Str::slug($value) ?: Str::slug($fallback ?? Str::random(8));
    }
}
