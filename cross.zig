const std = @import("std");

pub fn main() void {
    std.debug.print("Zig 交叉编译示例\n", .{});
    std.debug.print("\n=== 编译目标 ===\n", .{});

    const builtin = @import("builtin");
    std.debug.print("目标操作系统: {s}\n", .{@tagName(builtin.os.tag)});
    std.debug.print("目标架构: {s}\n", .{@tagName(builtin.cpu.arch)});
    std.debug.print("zig 版本: {s}\n", .{builtin.zig_version});

    std.debug.print("\n使用 -target 参数可以轻松交叉编译:\n", .{});
    std.debug.print("  zig build-exe main.zig -target arm-linux-gnueabi\n", .{});
    std.debug.print("  zig build-exe main.zig -target x86_64-windows-gnu\n", .{});
    std.debug.print("  zig build-exe main.zig -target aarch64-macos\n", .{});

    std.debug.print("\nZig 内置标准库，无需外部依赖!\n", .{});
}
