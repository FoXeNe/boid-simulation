const geometry_mod = @import("geometry.zig");

const rl = @import("raylib.zig");
const std = @import("std");
const Io = std.Io;

const foo = @import("foo");


pub fn main() void {
    // init
    rl.InitWindow(800, 600, "window");
    rl.SetTargetFPS(60);
    const dot: geometry_mod.Vec2 = .{
        .x = 300,
        .y = 200,
    };

    // while window is opened
    while (!rl.WindowShouldClose()) {
        rl.BeginDrawing();
        rl.DrawCircle(@intFromFloat(dot.x), @intFromFloat(dot.y), 5, rl.WHITE);
        rl.ClearBackground(rl.BLACK);
        rl.EndDrawing();
    }
}
