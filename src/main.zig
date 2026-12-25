const geometry_mod = @import("geometry.zig");

const rl = @import("raylib.zig");
const std = @import("std");
const Io = std.Io;

const foo = @import("foo");


pub fn main() void {
    // init
    rl.InitWindow(800, 600, "window");
    rl.SetTargetFPS(60);
    var dot: geometry_mod.Boid = .{
        .vel = .{ .x = 1, .y = 1},
        .pos = .{ .x = 200, .y = 200},
    };

    // while window is opened
    while (!rl.WindowShouldClose()) {
        rl.BeginDrawing();
        rl.ClearBackground(rl.BLACK);
        rl.DrawCircle(@intFromFloat(dot.pos.x), @intFromFloat(dot.pos.y), 5, rl.WHITE);
        rl.EndDrawing();
    }
}
