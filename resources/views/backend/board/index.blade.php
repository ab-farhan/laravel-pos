@extends('backend.master')

@section('title', 'Boards')

@section('content')
    <div class="card">

        {{-- @can('category_create')
            <div class="mt-n5 mb-3 d-flex justify-content-end">
                <a href="{{ route('backend.admin.categories.create') }}" class="btn bg-primary">
                    <i class="fas fa-plus-circle"></i>
                    Add New
                </a>
            </div>
        @endcan --}}
        <div class="card-body p-2 p-md-4 pt-0">
            <div class="row g-4">
                <div class="col-md-12">
                    <div class="card-body table-responsive p-0" id="table_data">
                        <table id="datatables" class="table table-hover">
                            <thead>
                                <tr>

                                    <th>Name</th>
                                    <th>Per Game Price</th>
                                    <th>Half Hour Price</th>
                                    <th>Hourly Price</th>
                                    {{-- <th>Status</th> --}}
                                    <th data-orderable="false">Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($boards as $board)
                                    <tr>


                                        <td> {{ $board->name }}</td>
                                        <td> {{ $board->per_game_price }}</td>
                                        <td> {{ $board->half_hour_price }}</td>
                                        <td> {{ $board->hourly_price }}</td>
                                        <td>
                                            <a href="{{ route('backend.admin.boards.edit', $board->id) }}"
                                                class="btn btn-primary btn-sm"><i class="fas fa-edit"></i> Edit</a>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection
