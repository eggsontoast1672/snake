package main

import rl "vendor:raylib"

SNAKE_STARTING_POSITION :: [2]u32{0, 0}
SNAKE_COLOR :: rl.Color{0x46, 0x73, 0xE8, 0xFF}

Direction :: enum {
	Up,
	Down,
	Left,
	Right,
}

Snake :: struct {
	position:  [2]u32,
	direction: Direction,
}

snake_new :: proc() -> Snake {
	return Snake{position = SNAKE_STARTING_POSITION, direction = .Right}
}

snake_handle_input :: proc(snake: ^Snake) -> bool {
	did_direction_change := false

	if rl.IsKeyPressed(.UP) {snake.direction = .Up; did_direction_change = true}
	if rl.IsKeyPressed(.DOWN) {snake.direction = .Down; did_direction_change = true}
	if rl.IsKeyPressed(.LEFT) {snake.direction = .Left; did_direction_change = true}
	if rl.IsKeyPressed(.RIGHT) {snake.direction = .Right; did_direction_change = true}

	return did_direction_change
}

snake_update :: proc(snake: ^Snake) {
	switch snake.direction {
	case .Up:
		snake.position.y -= 1
	case .Down:
		snake.position.y += 1
	case .Left:
		snake.position.x -= 1
	case .Right:
		snake.position.x += 1
	}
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
