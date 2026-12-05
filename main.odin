package main

import rl "vendor:raylib"

BOARD_WIDTH :: 17
BOARD_HEIGHT :: 15
CELL_WIDTH :: 50
CELL_HEIGHT :: 50
CELL_COLOR_LIGHT :: rl.Color{119, 201, 64, 255}
CELL_COLOR_DARK :: rl.Color{95, 167, 47, 255}
SCREEN_WIDTH :: BOARD_WIDTH * CELL_WIDTH
SCREEN_HEIGHT :: BOARD_HEIGHT * CELL_HEIGHT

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

	for !rl.WindowShouldClose() {
		rl.BeginDrawing()
		defer rl.EndDrawing()
		rl.ClearBackground(rl.BLACK)
		draw_background()
	}
}
