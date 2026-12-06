<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class ContactMessage extends Model
{
    use HasFactory, SoftDeletes;

    protected $fillable = [
        'name', 'email', 'phone', 'company', 'service_interest', 'budget',
        'message', 'preferred_contact', 'status', 'ip_address', 'user_agent',
        'read_at', 'replied_at',
    ];

    protected function casts(): array
    {
        return [
            'read_at' => 'datetime',
            'replied_at' => 'datetime',
        ];
    }

    public function getStatusBadgeAttribute(): string
    {
        return match ($this->status) {
            'new' => 'primary',
            'read' => 'info',
            'replied' => 'success',
            'archived' => 'secondary',
            default => 'secondary',
        };
    }
}
