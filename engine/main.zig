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

    buffer.line(.init(7.0, 3.0), .init(12.0, 37.0), .BLUE);
    buffer.line(.init(62.0,53.0), .init(12.0,37.0), .GREEN);
    buffer.line(.init(62.0,53.0), .init(7.0,3.0), .YELLOW);
    buffer.line(.init(7.0,3.0), .init(62.0,53.0), .RED);

    try savePpmRgb565(init.io, "test.ppm", W, H, buffer.buffer);
}

pub fn savePpmRgb565(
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

    // Cabeçalho P6 padrão (0..255 por canal)
    try writer.print("P6\n{d} {d}\n255\n", .{ width, height });

    // Desempacota 1 pixel u16 (RGB565) em 3 bytes RGB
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