// /dev/null/build.zig
const std = @import("std");

const cflags = &[_][]const u8{
    "-fno-sanitize=undefined",
    "-std=c++17",
};

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const exe = b.addExecutable(.{
        .name = "zig_with_chess-library_cpp",
        .root_source_file = b.path("src/main.zig"),
        .target = target,
        .optimize = optimize,
    });

    exe.linkSystemLibrary("c");
    exe.linkSystemLibrary("c++");

    // --- C++ Wrapper Library ---

    // Add the C++ source file and specify the C++ standard.
    // chess.hpp uses features that require at least C++17.
    exe.addCSourceFile(.{
        .file = b.path("src/chess_wrapper.cpp"),
        .flags = cflags,
    });

    // Provide the include path for chess.hpp to the C++ compiler.
    // Adjust this path if your chess-library is in a different location.
    // exe.addIncludePath(b.path("../chess-library/include"));

    // Provide the include path for chess_wrapper.h for the C++ file itself.
    exe.addIncludePath(b.path("src"));

    const run_exe = b.addRunArtifact(exe);

    const run_step = b.step("run", "Run the application");
    run_step.dependOn(&run_exe.step);

    b.installArtifact(exe);

    const main_tests = b.addTest(.{
        .root_source_file = b.path("src/chess_wrapper_test.zig"),
        .target = target,
        .optimize = optimize,
    });

    // Add the same configuration to tests as the main executable
    main_tests.linkSystemLibrary("c");
    main_tests.linkSystemLibrary("c++");
    main_tests.addCSourceFile(.{
        .file = b.path("src/chess_wrapper.cpp"),
        .flags = cflags,
    });
    main_tests.addIncludePath(b.path("src"));

    const run_main_tests = b.addRunArtifact(main_tests);
    const test_step = b.step("test", "Run library tests");
    test_step.dependOn(&run_main_tests.step);
}
