const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const mod = b.addModule("gl", .{
        .root_source_file = b.path("src/gl.zig"),
        .target = target,
        .optimize = optimize,
    });

    switch (target.result.os.tag) {
        .windows => mod.linkSystemLibrary("opengl32", .{}),
        .macos => mod.linkFramework("OpenGL", .{}),
        .linux, .freebsd, .netbsd, .openbsd, .dragonfly => mod.linkSystemLibrary("GL", .{}),
        else => {
            std.log.warn("can't link system OpenGL library for os={s}", .{@tagName(target.result.os.tag)});
        },
    }
    _ = b.addLibrary(.{
        .name = "gl",
        .linkage = .static,
        .root_module = mod,
    });
}
