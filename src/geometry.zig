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

    pub fn wrap(self: *Boid, width: f32, height: f32) void {
        if (self.pos.x > width) {
            self.pos.x = 0;
        }
        else if (self.pos.x < 0) {
            self.pos.x = width;
        }
        else if (self.pos.y > height) {
            self.pos.y = 0;
        }
        else if (self.pos.y < 0) {
            self.pos.y = height;
        }
    }
};
