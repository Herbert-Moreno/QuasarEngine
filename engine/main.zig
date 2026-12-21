const engine = @import("core/root.zig");
const std = @import("std");

pub fn main(init : std.process.Init) !void {
    const W : u16 = 64;
    const H : u16 = 64;
    var buffer : engine.DrawBuffer = try .init(init.gpa, W, H);
    defer buffer.deinit(init.gpa);

    for (0..W) |i| {
        for (0..H) |j| {
            buffer.pixel(
                @intCast(i),
                @intCast(j),
                engine.Color.BLACK,
            );
        }
    }

    const a = engine.Vector.Vec2.init(7.0, 3.0);
    const b = engine.Vector.Vec2.init(12.0, 37.0);
    const c = engine.Vector.Vec2.init(62.0, 53.0);

    const center = engine.Vector.Vec2.init(
        (a.x + b.x + c.x) / 3.0,
        (a.y + b.y + c.y) / 3.0,
    );

    const angle = 180.0 * std.math.pi / 180.0;

    buffer.triangle(
        engine.Matrix.vec_mat_ops.rotate_around(a, center, angle),
        engine.Matrix.vec_mat_ops.rotate_around(b, center, angle),
        engine.Matrix.vec_mat_ops.rotate_around(c, center, angle),
        .RED,
    );

    try savePpm(init.io, "test.ppm", W, H, buffer.buffer);
}

pub fn savePpm(
    io: std.Io,
    path: []const u8,
    width: usize,
    height: usize,
    pixels: []const u16,
) !void {
    std.debug.assert(pixels.len == width * height);

    const file = try std.Io.Dir.cwd().createFile(io, path, .{});
    defer file.close(io);

    var write_buf: [4096]u8 = undefined;
    var file_writer = file.writer(io, &write_buf);
    const writer = &file_writer.interface;

    try writer.print("P6\n{d} {d}\n255\n", .{ width, height });
    
    for (pixels) |px| {
        const r5: u16 = (px >> 11) & 0x1F;
        const g6: u16 = (px >> 5) & 0x3F;
        const b5: u16 = px & 0x1F;

        const r8: u8 = @intCast((r5 * 255 + 15) / 31);
        const g8: u8 = @intCast((g6 * 255 + 31) / 63);
        const b8: u8 = @intCast((b5 * 255 + 15) / 31);

        try writer.writeAll(&.{ r8, g8, b8 });
    }

    try writer.flush();
}