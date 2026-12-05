const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const module = b.createModule(.{
        .root_source_file = b.path("day03/solution.zig"),
        .target = target,
        .optimize = optimize,
    });
    const exe = b.addExecutable(.{
        .name = "solution",
        .root_module = module,
    });

    b.installArtifact(exe);

    const run_exe = b.addRunArtifact(exe);

    const run_step = b.step("run", "Run the application");
    run_step.dependOn(&run_exe.step);
}
// ****Previous build setup****
//    const days = .{ "day01", "day02", "day03" };
//
//    inline for (days) |day| {
//        const module = b.createModule(.{
//            .root_source_file = b.path(day ++ "/solution.zig"),
//            .target = target,
//            .optimize = optimize,
////        });
//        const exe = b.addExecutable(.{
//            .name = day,
//            .root_module = module,
//        });
//
//       b.installArtifact(exe);
//  }
