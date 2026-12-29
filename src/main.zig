const std = @import("std");

const PpmOptions = struct {
    width: u16 = 256,
    height: u16 = 256,
};

/// Writes the PPM image and then flushes the writer.
///
/// See <https://en.wikipedia.org/wiki/Netpbm#PPM_example>.
fn writePpm(
    w: *std.Io.Writer,
    opts: PpmOptions,
    progress: std.Progress.Node,
) std.Io.Writer.Error!void {
    std.debug.assert(opts.width > 1 and opts.height > 1);

    // magic + meta
    try w.print("P3\n", .{});
    try w.print("{d} {d}\n", .{ opts.width, opts.height });
    try w.print("255\n", .{});

    // data
    const max_x: f32 = @floatFromInt(opts.width - 1);
    const max_y: f32 = @floatFromInt(opts.height - 1);

    const scanelines = progress.start("scanlines", opts.height);
    defer scanelines.end();

    for (0..opts.height) |row| {
        const y: f32 = @floatFromInt(row);
        for (0..opts.width) |col| {
            const x: f32 = @floatFromInt(col);

            const r: u8 = @intFromFloat((x / max_x) * 255.999);
            const g: u8 = @intFromFloat((y / max_y) * 255.999);
            const b: u8 = 0;

            try w.print("{d:>3} {d:>3} {d:>3}\n", .{ r, g, b });
        }

        scanelines.completeOne();
    }
}

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    var buf: [4096]u8 = undefined;
    var stdout_writer = std.Io.File.stdout().writer(io, &buf);
    const stdout = &stdout_writer.interface;

    const progress = std.Progress.start(io, .{ .root_name = "ray" });
    defer progress.end();

    const ppm_opts: PpmOptions = .{};

    try writePpm(stdout, ppm_opts, progress);
    try stdout.flush();
}
