const print = @import("std").debug.print;

fn Point(comptime T: type) type {
    return struct { x: T, y: T, z: T };
}

fn LinkedList(comptime T: type) type {
    return struct { data: T, next: ?*@This() = null };
}

pub fn main() void {
    const U8Point = Point(u8);
    const origin: U8Point = U8Point{ .x = 0, .y = 0, .z = 0 };
    print("origin: {}\n", .{origin});

    const U8LinkedList = LinkedList(u8);
    var head_node: U8LinkedList = U8LinkedList{ .data = 10 };
    var next_node: U8LinkedList = U8LinkedList{ .data = 15 };
    head_node.next = &next_node;

    print("\n", .{});
    print("head_node: {}\n", .{head_node});
}
