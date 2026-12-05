package main

import rl "vendor:raylib"

SNAKE_STARTING_POSITION :: [2]u32{0, 0}
SNAKE_COLOR :: rl.Color{0x46, 0x73, 0xE8, 0xFF}

Snake :: struct {
	position: [2]u32,
}

snake_new :: proc() -> Snake {
	return Snake{position = SNAKE_STARTING_POSITION}
}

snake_update :: proc(snake: ^Snake) {
	snake.position.x += 1
}

snake_draw :: proc(snake: Snake) {
	rl.DrawRectangle(
		i32(snake.position.x * CELL_WIDTH),
		i32(snake.position.y * CELL_HEIGHT),
		CELL_WIDTH,
		CELL_HEIGHT,
		SNAKE_COLOR,
	)
}
