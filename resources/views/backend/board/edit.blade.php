@extends('backend.master')

@section('title', 'Edit Board')

@section('content')
    <div class="card">
        <div class="card-body">
            <form action="{{ route('backend.admin.boards.update', $board->id) }}" method="post" class="accountForm"
                enctype="multipart/form-data">
                @method('PUT')
                @csrf
                <div class="card-body">
                    <div class="row">
                        <div class="mb-3 col-md-6">
                            <label for="title" class="form-label">
                                Name
                                <span class="text-danger">*</span>
                            </label>
                            <input type="text" class="form-control" placeholder="Enter name" name="name"
                                value="{{ $board->name }}" required>
                        </div>

                        <div class="mb-3 col-md-6">
                            <label for="title" class="form-label">
                                Per Game Price
                                <span class="text-danger">*</span>
                            </label>
                            <input type="text" class="form-control" placeholder="Enter per game price"
                                name="per_game_price" value="{{ $board->per_game_price }}" required>
                            <div class="text-danger">
                                @error('per_game_price')
                                    {{ $message }}
                                @enderror
                            </div>
                        </div>

                        <div class="mb-3 col-md-6">
                            <label for="title" class="form-label">
                                Hafl Hour Price
                                <span class="text-danger">*</span>
                            </label>
                            <input type="text" class="form-control" placeholder="Enter half houly price"
                                name="half_hour_price" value="{{ $board->half_hour_price }}" required>
                            <div class="text-danger">
                                @error('half_hour_price')
                                    {{ $message }}
                                @enderror
                            </div>
                        </div>

                        <div class="mb-3 col-md-6">
                            <label for="title" class="form-label">
                                Hourly Price
                                <span class="text-danger">*</span>
                            </label>
                            <input type="text" class="form-control" placeholder="Enter houly price" name="hourly_price"
                                value="{{ $board->hourly_price }}" required>
                            <div class="text-danger">
                                @error('hourly_price')
                                    {{ $message }}
                                @enderror
                            </div>
                        </div>

                    </div>
                    <div class="row">
                        <div class="col-md-12 text-center mt-3">
                            <button type="submit" class="btn bg-primary">Update</button>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>
@endsection
