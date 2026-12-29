const std = @import("std");

const rt = @import("raytracing");
const color = rt.color;

const PpmOptions = struct {
    width: u16 = 256,
    height: u16 = 256,
};

/// Writes the PPM image.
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
    const max_x: f64 = @floatFromInt(opts.width - 1);
    const max_y: f64 = @floatFromInt(opts.height - 1);

    const scanlines = progress.start("scanlines", opts.height);
    defer scanlines.end();

    for (0..opts.height) |row| {
        const y: f64 = @floatFromInt(row);
        for (0..opts.width) |col| {
            const x: f64 = @floatFromInt(col);

            const pixel_color: color.Color = .{
                x / max_x,
                y / max_y,
                0,
            };

            try color.writeColor(w, pixel_color);
        }

        scanlines.completeOne();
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
