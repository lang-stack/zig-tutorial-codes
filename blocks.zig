const std = @import("std");
const print = std.debug.print;

pub fn main() void {
    const block_output = outer_block: {
        // This is a block
        var x: u8 = 5;
        x += 1;

        // We can use inner blocks
        x = inner_block: {
            if (x == 6) {
                break :outer_block 0;
            }
            print("x: {}\n", .{x});
            break :inner_block 9;
        };
        break :outer_block x;
    };

    print("Output of the outer block: {}\n", .{block_output});
}
