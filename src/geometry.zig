pub const Vec2 = struct {
    x: f32,
    y: f32,
};

pub const Boid = struct {
    pos: Vec2,
    vel: Vec2,

    pub fn move(self: *Boid, dt: f32) void {
        self.pos.x += self.vel.x * dt;
        self.pos.y += self.vel.y * dt;
    }
};
