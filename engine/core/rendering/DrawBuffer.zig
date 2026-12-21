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

pub fn pixel(self : *DrawBuffer, x : u32, y : u32, color : Color) void {
  if (x >= self.width or y >= self.height) return;
  const pos: usize = @as(usize, y) * @as(usize, self.width) + @as(usize, x);
  self.buffer[pos] = Color.blend(color, self.buffer[pos]);
}

pub fn line(self : *DrawBuffer, a : Vector.Vec2, b : Vector.Vec2, color : Color) void {
  var a_ = a;
  var b_ = b;

  const steep : bool = @abs(a.x - b.x) < @abs(a.y - b.y);
  if (steep) {
    Vector.ops.swap_itself_vec2(&a_);
    Vector.ops.swap_itself_vec2(&b_);
  }
  if (a_.x>b_.x) {
    Vector.ops.swap_vec2(&a_, &b_);
  }
  var i: f32 = a_.x;
  while (i<=b_.x) : (i += 1) {
    const t : f32 = (i-a_.x) / (b_.x - a_.x);
    const y_i : i32 = @intFromFloat(@round(a_.y + (b_.y - a_.y) * t));
    const i_i : i32 = @intFromFloat(@round(i));
    if (y_i < 0 or i_i < 0) continue;
    if (y_i >= self.height or i_i >= self.width) continue;
    if (steep) {self.pixel(@intCast(y_i), @intCast(i_i), color);}
    else {self.pixel(@intCast(i_i), @intCast(y_i), color);}
  }
}

pub fn signed_triangle_area(a : Vector.Vec2, b : Vector.Vec2, c : Vector.Vec2) f32 {
  return 0.5 * ((b.x - a.x)*(c.y - a.y) - (b.y - a.y)*(c.x - a.x));
}

pub fn triangle(self : *DrawBuffer, a : Vector.Vec2, b : Vector.Vec2, c : Vector.Vec2, color : Color) void {
  self.line(a, b, color);
  self.line(a, c, color);
  self.line(c, b, color);
  
  const bbminx = @min(@min(a.x, b.x), c.x);
  const bbminy = @min(@min(a.y, b.y), c.y);
  const bbmaxx = @max(@max(a.x, b.x), c.x);
  const bbmaxy = @max(@max(a.y, b.y), c.y);
  const total_area = signed_triangle_area(a, b, c);
  if (total_area == 0.0) return;

  var x = bbminx;
  while (x<=bbmaxx) : (x += 1) {
    var y = bbminy;
    while (y<=bbmaxy) : (y += 1) {
      const sign: f32 = if (total_area > 0) 1.0 else -1.0;
      const inv_area: f32 = sign / @abs(total_area);

      const alpha = signed_triangle_area(.init(x, y), b, c) * inv_area;
      const beta  = signed_triangle_area(.init(x, y), c, a) * inv_area;
      const gamma = signed_triangle_area(.init(x, y), a, b) * inv_area;
      if (alpha<0 or beta<0 or gamma<0) continue;
      const y_i : i32 = @intFromFloat(@round(y));
      const x_i : i32 = @intFromFloat(@round(x));
      if (y_i < 0 or x_i < 0) continue;
      if (y_i >= self.height or x_i >= self.width) continue;
      self.pixel(@intCast(x_i), @intCast(y_i), color);
    }
  }
}

const std = @import("std");
const root = @import("../root.zig");
const Vector = root.Vector;
const Color = root.Color;