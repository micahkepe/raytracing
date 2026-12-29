const std = @import("std");
const testing = std.testing;

/// 3D vector alias with extra utilities.
pub const Vec3 = @Vector(3, f64);

pub fn x(v: Vec3) f64 {
    return v[0];
}

pub fn y(v: Vec3) f64 {
    return v[1];
}

pub fn z(v: Vec3) f64 {
    return v[2];
}

pub fn splat(t: f64) Vec3 {
    return @splat(t);
}

pub fn lengthSquared(v: Vec3) f64 {
    return dot(v, v);
}

pub fn length(v: Vec3) f64 {
    return @sqrt(lengthSquared(v));
}

pub fn dot(a: Vec3, b: Vec3) f64 {
    return @reduce(.Add, a * b);
}

pub fn cross(a: Vec3, b: Vec3) Vec3 {
    return .{
        y(a) * z(b) - z(a) * y(b),
        z(a) * x(b) - x(a) * z(b),
        x(a) * y(b) - y(a) * x(b),
    };
}

pub fn unit(v: Vec3) Vec3 {
    return v / splat(length(v));
}

test unit {
    const v: Vec3 = .{ 3, 3, 5 };
    try testing.expectApproxEqAbs(1.0, length(unit(v)), 1e-12);
}
