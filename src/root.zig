pub const std = @import("std");

pub const vec3 = @import("vec3.zig");
pub const Vec3 = vec3.Vec3;
pub const color = @import("color.zig");

test {
    std.testing.refAllDecls(@This());
}
