<?php

namespace App\Http\Controllers;

use App\Models\Board;
use App\Models\Booking;
use App\Models\Customer;
use Illuminate\Http\Request;
use Mike42\Escpos\PrintConnectors\FilePrintConnector;
use Mike42\Escpos\PrintConnectors\WindowsPrintConnector;
use Mike42\Escpos\Printer;
use Illuminate\Pagination\LengthAwarePaginator;

class BookingController extends Controller
{
    public function index(Request $request)
    {

        $lastHundred = Booking::latest()->take(100)->get();

        // current page number
        $page = request()->get('page', 1);

        // how many per page
        $perPage = 20;

        // slice the collection
        $paginatedBookings = new LengthAwarePaginator(
            $lastHundred->forPage($page, $perPage),
            $lastHundred->count(),
            $perPage,
            $page,
            ['path' => request()->url(), 'query' => request()->query()]
        );

        $bookings = $paginatedBookings;

        // $bookings = Booking::with('customer')->latest()->take(100)->get();
        return view('backend.booking.index', compact('bookings'));
    }
    public function pos()
    {
        $boards = Board::with(['bookings' => function ($q) {
            $q->latest()->limit(1);
        }])->get();
        $customers = Customer::latest()->get();
        return view('backend.booking.pos', compact('boards', 'customers'));
    }


    public function start(Request $request, $boardId)
    {
        $request->validate([
            'customer_id' => 'required|exists:customers,id',
            'category' => 'required|in:hourly,per_game,half_hour',
        ]);

        Booking::create([
            'board_id' => $boardId,
            'category' => $request->category,
            'customer_id' => $request->customer_id,
            'start_time' => now(),
        ]);

        return redirect()->back()->with('success', 'Booking started');
    }

    public function end($bookingId)
    {
        $booking = Booking::findOrFail($bookingId);
        $endTime = now();

        $diffInMinutes = $booking->start_time->diffInMinutes($endTime);
        $hours = floor($diffInMinutes / 60);
        $minutes = $diffInMinutes % 60;

        // Format like 1.45
        $formattedHours = $hours . '.' . str_pad($minutes, 2, '0', STR_PAD_LEFT);

        $decimalHours = $diffInMinutes / 60;
        // $rate = $booking->board->price;
        if ($booking->category === 'hourly') {
            $rate = $booking->board->hourly_price;
            $total = $decimalHours * $rate;
        } elseif ($booking->category === 'half_hour') {
            $rate = $booking->board->half_hour_price;
            $total =  $rate;
        } elseif ($booking->category === 'per_game') {
            $rate = $booking->board->per_game_price;
            $total = $rate;
        }


        $booking->update([
            'end_time'     => $endTime,
            'price' => $rate,
            'total_hours'  => $formattedHours,
            'total_amount' => round($total, 2),
        ]);
        $maxWidth = readConfig('receiptMaxwidth') ?? '300px';



        return view('backend.booking.receipt', compact('booking', 'maxWidth'));
    }
}
