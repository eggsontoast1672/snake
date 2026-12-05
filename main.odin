package main

import rl "vendor:raylib"

BOARD_WIDTH :: 17
BOARD_HEIGHT :: 15
CELL_WIDTH :: 50
CELL_HEIGHT :: 50
CELL_COLOR_LIGHT :: rl.Color{0xAA, 0xD7, 0x51, 0xFF}
CELL_COLOR_DARK :: rl.Color{0xA2, 0xD1, 0x49, 0xFF}
SCREEN_WIDTH :: BOARD_WIDTH * CELL_WIDTH
SCREEN_HEIGHT :: BOARD_HEIGHT * CELL_HEIGHT

UPDATES_PER_SECOND :: 10
MILLISECONDS_PER_UPDATE :: 1000 / UPDATES_PER_SECOND

GameState :: struct {
	snake:        Snake,
	update_timer: f32,
}

game_init :: proc() -> GameState {
	return GameState{snake = snake_new(), update_timer = 0}
}

// It may seem contrived to handle input and update the game in separate functions, but there is
// actually a good reason to do this in this case. We want to be sensitive to input at all times,
// even between updates. If we do not do this, then the player would have to press keys at the exact
// frame the game updates in order for them to be processed. So instead, we handle keystrokes every
// frame, while only advancing the simulation on select frames.
game_handle_input :: proc(state: ^GameState) {
	did_direction_change := snake_handle_input(&state.snake)
	if did_direction_change {
		state.update_timer = MILLISECONDS_PER_UPDATE
	}
}

game_update :: proc(state: ^GameState) {
	snake_update(&state.snake)
}

game_draw :: proc(state: GameState) {
	draw_background()
	snake_draw(state.snake)
}

draw_background :: proc() {
	for y in 0 ..< BOARD_HEIGHT {
		for x in 0 ..< BOARD_WIDTH {
			color := (x + y) % 2 == 0 ? CELL_COLOR_LIGHT : CELL_COLOR_DARK
			rl.DrawRectangle(
				i32(x * CELL_WIDTH),
				i32(y * CELL_HEIGHT),
				CELL_WIDTH,
				CELL_HEIGHT,
				color,
			)
		}
	}
}

main :: proc() {
	rl.SetTraceLogLevel(.WARNING)
	rl.InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "Snake!")
	defer rl.CloseWindow()

	state := game_init()

	for !rl.WindowShouldClose() {
		game_handle_input(&state)

		if state.update_timer < MILLISECONDS_PER_UPDATE {
			state.update_timer += rl.GetFrameTime() * 1000
		} else {
			game_update(&state)
			state.update_timer = 0
		}

		rl.BeginDrawing()
		defer rl.EndDrawing()
		rl.ClearBackground(rl.BLACK)
		game_draw(state)
	}
}
