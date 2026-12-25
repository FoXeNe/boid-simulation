const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const exe = b.addExecutable(.{
        .name = "boids",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/main.zig"),
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
    });

    // линкуем библиотеку// линкуем библиотеку
    exe.root_module.linkSystemLibrary("raylib", .{});

    b.installArtifact(exe);

    const run_step = b.step("run", "Run the app");

    const run_cmd = b.addRunArtifact(exe);
    run_step.dependOn(&run_cmd.step);

    run_cmd.step.dependOn(b.getInstallStep());

    run_cmd.addPassthruArgs();

    const boid_tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/boid.zig"),
            .target = target,
            .optimize = optimize,
        }),
    });

    const run_boid_tests = b.addRunArtifact(boid_tests);

    const exe_tests = b.addTest(.{
        .root_module = exe.root_module,
    });

    const run_exe_tests = b.addRunArtifact(exe_tests);

    const test_step = b.step("test", "Run tests");
    test_step.dependOn(&run_boid_tests.step);
    test_step.dependOn(&run_exe_tests.step);
}
