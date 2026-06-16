const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const days = .{ "day01", "day02", "day03" };

    inline for (days) |day| {
        const module = b.createModule(.{
            .root_source_file = b.path(day ++ "/solution.zig"),
            .target = target,
            .optimize = optimize,
        });
        const exe = b.addExecutable(.{
            .name = day,
            .root_module = module,
        });

        b.installArtifact(exe);
    }
}
