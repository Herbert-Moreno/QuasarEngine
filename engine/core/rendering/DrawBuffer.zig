pub const DrawBuffer = @This();

buffer : []u16,
width : u16, 
height : u16,

pub fn init(alloc : std.mem.Allocator, width : u16, height : u16) !DrawBuffer {
  return .{
    .buffer = try alloc.alloc(u16, width*height),
    .width = width,
    .height = height,
  };
}
pub fn deinit(self : *DrawBuffer, alloc : std.mem.Allocator) void {
  alloc.free(self.buffer);
}

pub fn pixel(self : *DrawBuffer, x : u16, y : u16, color : Color) void {
  if (x >= self.width or y >= self.height) return;
  const pos: usize = @as(usize, y) * @as(usize, self.width) + @as(usize, x);
  self.buffer[pos] = Color.blend(color, self.buffer[pos]);
}

pub fn line(self : *DrawBuffer, a : Vector.Vec2, b : Vector.Vec2, color : Color) void {
  const steep : bool = @abs(a.x - b.x) < @abs(a.y - b.y);
  if (steep) {
    Vector.ops.swap_itself_vec2(@constCast(&a));
    Vector.ops.swap_itself_vec2(@constCast(&b));
  }
  if (a.x>b.x) {
    Vector.ops.swap_vec2(@constCast(&a), @constCast(&b));
  }
  var i: f32 = a.x;
  while (i<=b.x) {
    const t : f32 = (i-a.x) / (b.x - a.x);
    const y : u16 = @intFromFloat(@round(a.y + (b.y - a.y) * t));
    if (steep) {self.pixel(y, @intFromFloat(@round(i)), color);}
    else {self.pixel(@intFromFloat(@round(i)), y, color);}
    i += 1;
  }
}

const std = @import("std");
const root = @import("../root.zig");
const Vector = root.Vector;
const Color = root.Color;