package main

SCREEN_WIDTH :: BOARD_WIDTH * CELL_SIZE
SCREEN_HEIGHT :: BOARD_HEIGHT * CELL_SIZE

/**
 * TODO: Implement dying.
 */
main :: proc() {
	rl.InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "Snake!")
	defer rl.CloseWindow()

	snake := snake_new()
	apple := apple_new()
	score := 0

	ctx.set_target_fps(10)

	for !rl.WindowShouldClose() {
		// === UPDATE ===
		snake_update(&snake)

		if snake.is_dead() {
			snake = snake_new()
			apple = apple_new()
			score = 0
		}

		if snake.is_touching(&apple) {
			for {
				apple.randomize_position()
				if !snake.is_touching(&apple) {
					break
				}
			}

			snake.increase_length()

			score += 1

			fmt.println("Score: {}", score)
		}

		// === DRAW ===
		rl.BeginDrawing()
		defer rl.EndDrawing()
		rl.ClearBackground(rl.BLACK)
		draw_background()
		apple_draw()
		snake_draw()
	}
}

color_from_rgb :: proc(r: u8, g: u8, b: u8) -> Color {
	return Color { r, g, b, 255 }
}
