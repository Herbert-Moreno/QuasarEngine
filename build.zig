const std = @import("std");

pub fn build(b: *std.Build) void {
  const target = b.standardTargetOptions(.{});
  const optimize = b.standardOptimizeOption(.{});
  var thread = std.Io.Threaded.init_single_threaded;
  thread.deinit();
  const io : std.Io = thread.io();
  const module = b.addModule("QuasarEngine", .{
    .target = target,
    .optimize = optimize,
    .link_libc = true,
  });
  
  var sources : std.ArrayList([]u8) = .empty;
  defer sources.clearAndFree(b.allocator);
  addCSources(&sources, "engine", b, io) catch |err| {
    std.debug.print("{}", .{err});
    @panic("error");
  };
  module.addIncludePath(b.path("./engine/"));
  module.addCSourceFiles(.{
    .files = sources.items,
    .flags = &.{
      "-std=c++26",
      "-Wall",
      "-Wextra",
    },
  });
  module.link_libcpp = true;

  const exe = b.addExecutable(.{
    .name = "QuasarEngine",
    .root_module = module,
  });
  
  b.installArtifact(exe);

  const run_cmd = b.addRunArtifact(exe);
  run_cmd.step.dependOn(b.getInstallStep());

  const run_step = b.step("run", "Run the app");
  run_step.dependOn(&run_cmd.step);

  for (sources.items) |s| {
    b.allocator.free(s);
  }
}

pub fn addCSources(sources : *std.ArrayList([]u8), directory: []const u8, b: *std.Build, io: std.Io) anyerror!void {
  const dir = try std.Io.Dir.cwd().openDir(io, directory, .{.iterate = true});

  var walker = try dir.walk(b.allocator);
  defer walker.deinit();

  const allowed_exts = [_][]const u8{ ".c", ".cpp" };

  while (try walker.next(io)) |entry| {
    const ext = std.fs.path.extension(entry.basename);
    const include_file = for (allowed_exts) |e| {
      if (std.mem.eql(u8, ext, e))
        break true;
    } else false;

    if (include_file) {
      const full = try std.fs.path.join(b.allocator, &.{ directory, entry.path });
      std.debug.print("adding: {s}\n", .{full});
      try sources.append(b.allocator, full);
    }
  }
}