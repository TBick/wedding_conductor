package main

import rl "vendor:raylib"

WINDOW_WIDTH :: 1280
WINDOW_HEIGHT :: 720
WINDOW_TITLE :: "Wedding Conductor"

main :: proc() {
    rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, WINDOW_TITLE)
    defer rl.CloseWindow()

    rl.SetTargetFPS(60)

    for !rl.WindowShouldClose() {
        // Update
        // TODO: Add update logic here

        // Draw
        rl.BeginDrawing()
        defer rl.EndDrawing()

        rl.ClearBackground(rl.RAYWHITE)

        // Temporary welcome text to verify window is working
        rl.DrawText("Wedding Conductor - Prototype", 20, 20, 32, rl.DARKGRAY)
        rl.DrawText("Press ESC to exit", 20, 60, 20, rl.GRAY)
    }
}
