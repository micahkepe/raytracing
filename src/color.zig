const std = @import("std");

const vec3 = @import("vec3.zig");
const Vec3 = vec3.Vec3;

pub const Color = Vec3;

pub fn writeColor(w: *std.Io.Writer, pixel_color: Color) std.Io.Writer.Error!void {
    try w.print("{d:>3} {d:>3} {d:>3}\n", .{
        @as(u8, @intFromFloat(vec3.x(pixel_color) * 255.999)),
        @as(u8, @intFromFloat(vec3.y(pixel_color) * 255.999)),
        @as(u8, @intFromFloat(vec3.z(pixel_color) * 255.999)),
    });
}
