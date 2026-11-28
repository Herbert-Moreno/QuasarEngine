const std = @import("std");

pub fn build(b: *std.Build) void {
  const target = b.standardTargetOptions(.{});
  const optimize = b.standardOptimizeOption(.{});

  const module = b.addModule("QuasarEngine", .{
    .target = target,
    .optimize = optimize,
    .link_libc = true,
  });

  module.addCSourceFile(.{
    .file = b.path("./engine/main.cpp"),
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
}