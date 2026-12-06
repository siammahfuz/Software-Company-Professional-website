<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Cache;
use Illuminate\Support\Facades\Schema;

class SiteSetting extends Model
{
    protected $fillable = ['key', 'value', 'group', 'type', 'label'];

    public static function get(string $key, $default = null)
    {
        try {
            if (! Schema::hasTable('site_settings')) {
                return $default;
            }

            $settings = Cache::rememberForever('site_settings.all', function () {
                return static::query()->pluck('value', 'key')->all();
            });

            return array_key_exists($key, $settings) && $settings[$key] !== null
                ? $settings[$key]
                : $default;
        } catch (\Throwable $e) {
            return $default;
        }
    }

    public static function put(string $key, $value, string $group = 'general', string $type = 'text'): void
    {
        static::updateOrCreate(
            ['key' => $key],
            ['value' => $value, 'group' => $group, 'type' => $type]
        );

        Cache::forget('site_settings.all');
    }

    public static function flush(): void
    {
        Cache::forget('site_settings.all');
    }
}
