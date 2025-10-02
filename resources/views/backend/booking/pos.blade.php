@extends('backend.master')
@section('title', 'Board Booking')
@section('content')
    {{-- <div class="container"> --}}
    {{-- --}}
    <div class="row">
        @foreach ($boards as $board)
            @php
                $latest = $board->bookings()->latest()->first();
            @endphp
            <div class="col-md-6 col-lg-4 col-xl-3 mb-4">
                <div class="card mb-3 bg-info h-100">
                    <div class="card-header">
                        <div class="card-title">
                            <h3 class="mb-0">{{ $board->name }}</h3>
                        </div>
                    </div>
                    <div class="card-body   d-flex flex-column  ">

                        <h5><strong>Game Price List:</strong> <br> </h5>
                        <ul class="pl-4">
                            <li>{{ $board->per_game_price }} per game</li>
                            <li>{{ $board->hourly_price }} per hour</li>
                            <li>{{ $board->half_hour_price }} half hour</li>
                            {{-- {{ $board->per_game_price }} per game, <br>
                                {{ $board->hourly_price }} per hour, <br>
                                {{ $board->half_hour_price }} half hour --}}
                        </ul>
                        @if ($latest && !$latest->end_time)
                            <h5 class="mt-3"><strong>Started:</strong>
                                {{ \Carbon\Carbon::parse($latest->start_time)->format('H:i a') }}
                            </h5>
                            <form action="{{ route('backend.admin.booking.end', $latest->id) }}" method="POST" class="mt-lg-3">
                                @csrf
                                <h5 class="mb-3"><strong>Customer : </strong>
                                    {{ $latest->customer->name ?? 'N/A' }}
                                </h5>
                                <h5 class="mb-3"><strong>Category : </strong>
                                    {{ ucfirst(str_replace('_', ' ', $latest->category)) }}
                                </h5>
                                <button class="btn btn-danger btn-lg btn-block mt-lg-5 "> <i class="fas fa-pause"></i> End
                                    Game </button>
                            </form>
                        @else
                            <form action="{{ route('backend.admin.booking.start', $board->id) }}" method="POST">
                                @csrf
                                <div class="form-group">
                                    <label for="customer_id" class="form-label">
                                        Customer
                                        <span class="text-danger">*</span>
                                    </label>
                                    <select class="form-control select2" style="width: 100%;" name="customer_id" required>
                                        <option value="">Select Customer</option>
                                        @foreach ($customers as $customer)
                                            <option value={{ $customer->id }} {{ $loop->last ? 'selected' : '' }}>
                                                {{ $customer->name }}
                                            </option>
                                        @endforeach
                                    </select>
                                    <div class="text-danger">
                                        @error('customer_id')
                                            {{ $message }}
                                        @enderror
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label for="customer_id" class="form-label">
                                        Customer
                                        <span class="text-danger">*</span>
                                    </label>
                                    <select class="form-control select2" style="width: 100%;" name="category" required>
                                        <option value="">Select Category</option>

                                        <option value='per_game'> {{ __('Per Game') }} </option>
                                        <option value='half_hour'> {{ __('Half Hour') }} </option>
                                        <option value='hourly'> {{ __('Hourly') }} </option>

                                    </select>
                                    <div class="text-danger">
                                        @error('category')
                                            {{ $message }}
                                        @enderror
                                    </div>
                                </div>
                                <button class="btn btn-primary btn-block btn-lg"><i class="fas fa-play"></i> Start
                                    Game</button>
                            </form>
                        @endif
                    </div>
                </div>
            </div>
        @endforeach

    </div>

    {{-- </div> --}}
@endsection
