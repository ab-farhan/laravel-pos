<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Board extends Model
{
    use HasFactory;
    protected $fillable = ['name', 'hourly_price', 'per_game_price', 'half_hour_price'];

    public function bookings()
    {
        return $this->hasMany(Booking::class);
    }
}
