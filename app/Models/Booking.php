<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Booking extends Model
{
    use HasFactory;
    protected $fillable = ['board_id', 'customer_id', 'category', 'price', 'start_time', 'end_time', 'total_hours', 'total_amount'];

    // protected $dates = ['start_time', 'end_time'];
    protected $casts = [
        'start_time' => 'datetime',
        'end_time'   => 'datetime',
    ];
    public function board()
    {
        return $this->belongsTo(Board::class);
    }
    public function customer()
    {
        return $this->belongsTo(Customer::class);
    }
}
