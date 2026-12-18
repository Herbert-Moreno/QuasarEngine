const std = @import("std");

pub fn build(b: *std.Build) void {
  const target = b.standardTargetOptions(.{});
  const optimize = b.standardOptimizeOption(.{});
  
  const module = b.addModule("QuasarEngine", .{
    .root_source_file = b.path("./engine/main.zig"),
    .target = target,
    .optimize = optimize,
  });

  const exe = b.addExecutable(.{
    .name = "QuasarEngine",
    .root_module = module,
  });
  
  b.installArtifact(exe);

  const run_cmd = b.addRunArtifact(exe);
  run_cmd.step.dependOn(b.getInstallStep());

  const run_step = b.step("run", "Run the app");
  run_step.dependOn(&run_cmd.step);
}