<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Prestation extends Model
{
    protected $fillable = [
        'demande_id',
        'prix',
        'type',
    ];

    protected $casts = [
        'prix' => 'decimal:2',
    ];

    public function demande(): BelongsTo
    {
        return $this->belongsTo(Demande::class);
    }

    public function factureLigne(): HasOne
    {
        return $this->hasOne(FactureLigne::class);
    }
}
