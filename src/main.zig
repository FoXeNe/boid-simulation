const rl = @import("raylib.zig");
const geometry_mod = @import("boid.zig");

const screenWidth = 800;
const screenHeight = 600;
const vel_x: f32 = 200;
const vel_y: f32 = 200;
const pos_x: f32 = 200;
const pos_y: f32 = 200;

pub fn main() void {
    // init
    rl.InitWindow(screenWidth, screenHeight, "window");
    rl.SetTargetFPS(60);
    var boid: geometry_mod.Boid = .{
        .vel = .{ .x = vel_x, .y = vel_y},
        .pos = .{ .x = pos_x, .y = pos_y},
    };

    // while window is opened
    while (!rl.WindowShouldClose()) {
        boid.move(rl.GetFrameTime());
        boid.wrap(screenWidth, screenHeight);
        rl.BeginDrawing();
        rl.ClearBackground(rl.BLACK);
        rl.DrawCircle(@intFromFloat(boid.pos.x), @intFromFloat(boid.pos.y), 5, rl.WHITE);
        rl.EndDrawing();
    }
}
