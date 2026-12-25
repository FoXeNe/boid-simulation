const geometry = @import("geometry.zig");

const rl = @import("raylib.zig");
const std = @import("std");
const Io = std.Io;

const foo = @import("foo");


pub fn main() void {
    // init
    rl.InitWindow(800, 600, "window");
    rl.SetTargetFPS(60);

    // while window is opened
    while (!rl.WindowShouldClose()) {
        rl.BeginDrawing();
        rl.ClearBackground(rl.BLACK);
        rl.EndDrawing();
    }
}
