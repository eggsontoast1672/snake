package main

import rl "vendor:raylib"

APPLE_START_POSITION :: rl.Vector2{12, 7}
BOARD_WIDTH :: 17
BOARD_HEIGHT :: 15
GRID_COLOR_DARK :: rl.Color{95, 167, 47, 255}
GRID_COLOR_LIGHT :: rl.Color{119, 201, 64, 255}
SNAKE_STARTING_POSITIONS :: []rl.Vector2{
	rl.Vector2{4, 7},
	rl.Vector2{3, 7},
	rl.Vector2{2, 7},
	rl.Vector2{1, 7},
}
SNAKE_COLOR :: rl.BLUE

// This can be changed in order to change how big the window is
CELL_SIZE :: 50
