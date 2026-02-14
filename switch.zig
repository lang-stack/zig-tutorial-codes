const print = @import("std").debug.print;

pub fn main() void {
    const value = 10;

    switch (value) {
        0 => print("Value is 0 \n", .{}),
        1 => {
            _ = dummyFunction();
        },
        2 => print("Value is 2 \n", .{}),
        3, 4 => print("Value is either 3 or 4 \n", .{}),
        5...10 => print("Value is between 5 and 10 (inclusive) \n", .{}),
        else => print("Value is something else \n", .{}),
    }

    // We can return the value of switch
    const output = switch (value) {
        0 => 123,
        1 => 25,
        2...10 => |val| val * 2,
        11 => |val| blk: {
            break :blk val + 25;
        },
        else => 100,
    };
    print("Output from switch expression: {}\n", .{output});

    const a_boolean = true;
    switch (a_boolean) {
        true => print("a_boolean is true\n", .{}),
        false => print("a_boolean is false\n", .{}),
    }
}

fn dummyFunction() bool {
    return true;
}
