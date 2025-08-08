<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Concerns\HasUlids;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use OwenIt\Auditing\Contracts\Auditable;


class Personalisation extends Model implements Auditable
{
    use HasUlids, HasFactory;
    use \OwenIt\Auditing\Auditable;

    protected $guarded = ['id'];

    protected static function booted()
    {
        static::saved(function ($settings) {
            cache()->forget('system_settings');
        });
    }
}
