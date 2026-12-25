const rl = @import("raylib.zig");
const std = @import("std");
const Io = std.Io;

const foo = @import("foo");


pub fn main() void {
    rl.InitWindow(256, 256, "window");
    while (!rl.WindowShouldClose()) {
        rl.BeginDrawing();
        rl.ClearBackground(rl.BLACK);
        rl.EndDrawing();
    }
    rl.CloseWindow();
}
