<?php

namespace Database\Seeders;

use App\Models\Board;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class BoardSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        Board::insert([
            ['name' => 'Board 1', 'hourly_price' => 180, 'per_game_price' => 60, 'half_hour_price' => 100],
            ['name' => 'Board 2', 'hourly_price' => 180, 'per_game_price' => 60, 'half_hour_price' => 100],
            ['name' => 'Board 3', 'hourly_price' => 180, 'per_game_price' => 60, 'half_hour_price' => 100],
            ['name' => 'Board 4', 'hourly_price' => 180, 'per_game_price' => 60, 'half_hour_price' => 100],
        ]);
    }
}
