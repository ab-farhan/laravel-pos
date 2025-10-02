<?php

namespace App\Http\Controllers;

use App\Models\Board;
use Illuminate\Http\Request;

class BoardController extends Controller
{
    public function index()
    {
        $boards = Board::latest()->get();
        return view('backend.board.index', compact('boards'));
    }
    public function edit($id)
    {
        abort_if(!auth()->user()->can('board_update'), 403);
        $board = Board::findOrFail($id);
        return view('backend.board.edit', compact('board'));
    }
    public function update(Request $request, $id)
    {
        abort_if(!auth()->user()->can('board_update'), 403);
        $request->validate([
            'name' => 'required|string|max:255',
            'hourly_price' => 'required|numeric|min:0',
            'per_game_price' => 'required|numeric|min:0',
            'half_hour_price' => 'required|numeric|min:0',
        ]);
        $board = Board::findOrFail($id);
        $board->update([
            'name' => $request->name,
            'hourly_price' => $request->hourly_price,
            'per_game_price' => $request->per_game_price,
            'half_hour_price' => $request->half_hour_price,
        ]);
        return redirect()->route('backend.admin.boards.index')->with('success', 'Boad Updated Sucessfully!');
    }
}
