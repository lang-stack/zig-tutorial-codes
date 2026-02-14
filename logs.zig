const std = @import("std");

pub fn main() void {
    std.log.debug("This is a debug message", .{});
    std.log.err("This is an error message", .{});
    std.log.warn("This is a warning message", .{});
    std.log.info("This is an info message", .{});
}
