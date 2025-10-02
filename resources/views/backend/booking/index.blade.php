@extends('backend.master')

@section('title', 'Boards')

@section('content')
    <div class="card">


        <div class="card-body p-2 p-md-4 pt-0">
            <div class="row g-4">
                <div class="col-md-12">
                    <div class="card-body table-responsive p-0" id="table_data">
                        <table id="datatables" class="table table-hover">
                            <thead>
                                <tr>

                                    <th>Customer Name</th>
                                    <th>Board </th>
                                    <th>Category</th>
                                    <th> Price</th>
                                    <th>Time</th>
                                    <th>Hours</th>
                                    <th>Total Amount</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($bookings as $booking)
                                    <tr>


                                        <td> {{ $booking->customer->name }}</td>
                                        <td> {{ $booking->board->name }}</td>
                                        <td> {{ ucfirst(str_replace('_', ' ', $booking->category)) }}</td>
                                        <td> {{ $booking->price }}</td>
                                        <td>
                                            @if (is_null($booking->end_time))
                                                <span class="badge bg-warning">Playing</span>
                                            @else
                                                {{ $booking->start_time->format('H:i a').' - '. $booking->end_time->format('H:i a') }}
                                            @endif
                                        </td>
                                        <td> {{ $booking->total_hours }}</td>
                                        <td> {{ $booking->total_amount }}</td>

                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        @if ($bookings->hasPages())
            <div class="card-footer clearfix">
                {{ $bookings->links() }}
            </div>
        @endif
    </div>
@endsection
