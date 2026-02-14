//! Binary Search Tree
//! BST is a tree where each node has a value, and two children: left and right
//! Left child must hold a value that is less than the value of the parent node
//! Right child must hold a value taht is greater than the value of the parent node

// Requirements:
// BST needs to be generic, but it can hold only numeric types
// Function: insert(value): void
//   Add "value" to the tree. If it already exists, do nothing
// Function: hasValue(value): bool
//   Return "true" if the tree has "value"
// Function: remove(value): void
//   Remove "value" from the tree

// basic display() function is implemented to help visualize the tree
// Challenge: make a better display() function

// For all the functions above, feel free to modify the return types to account for error handling:
//  e.g. make the return type optional, or an error union

const Allocator = @import("std").mem.Allocator;
const GeneralPurposeAllocator = @import("std").heap.GeneralPurposeAllocator;
const print = @import("std").debug.print;
const bufPrint = @import("std").fmt.bufPrint;
const BufPrintError = @import("std").fmt.BufPrintError;

fn SearchTree(comptime T: type) !type {
    //TODO: make sure T is numeric

    return struct {
        root: ?*Node = null,
        allocator: Allocator,

        const This = @This();
        const Node = struct { data: T, left: ?*Node = null, right: ?*Node = null };

        fn display(this: This) void {
            if (this.root == null) {
                return print("[EMPTY] \n", .{});
            }

            var buffer_size: usize = 100;
            var buffer = this.allocator.alloc(u8, buffer_size) catch |err| return print("[ERROR: failed to create a buffer with buffer_size {}: {}]\n", .{ buffer_size, err });
            defer this.allocator.free(buffer);

            var string_representation: []const u8 = undefined;
            while (true) {
                const string_output: anyerror![]const u8 = _nodeToString(buffer, this.root, this.allocator);

                if (string_output) |unwrapped_output| {
                    string_representation = unwrapped_output;
                    break;
                } else |buffer_error| {
                    switch (buffer_error) {
                        BufPrintError.NoSpaceLeft => {
                            //the "buffer" we provided is too small
                            //increase the size, recreate "buffer", and try again
                            buffer_size *= 10;
                            this.allocator.free(buffer);
                            buffer = this.allocator.alloc(u8, buffer_size) catch |err| return print("[ERROR: failed to create a buffer with buffer_size {}: {}]\n", .{ buffer_size, err });
                        },
                        else => |err| {
                            print("[unexpected error]: {} \n", .{err});
                            break;
                        },
                    }
                }
            }
            print("{s}\n", .{string_representation});
        }

        fn _nodeToString(buffer_result: []u8, node: ?*Node, allocator: Allocator) ![]const u8 {
            if (node == null) return "[null]";

            //std.fmt.bufPrint() uses @memcpy() under the hood
            //@memcpy() copies data from one memory region to another
            //it is a requirement that these memory regions do not overlap
            //this is why I create two separate buffers "buffer_left" and "buffer_right" here, to ensure the memory regions do not overlap
            //if I used "buffer_result" instead, we would get "@memcpy arguments alias" error for more complex BSTs
            const buffer_left: []u8 = try allocator.alloc(u8, buffer_result.len);
            const buffer_right: []u8 = try allocator.alloc(u8, buffer_result.len);
            defer allocator.free(buffer_left);
            defer allocator.free(buffer_right);

            const left_value: []const u8 = try _nodeToString(buffer_left, node.?.left, allocator);
            const right_value: []const u8 = try _nodeToString(buffer_right, node.?.right, allocator);
            return try bufPrint(buffer_result, "Data: {} Left: ({s}) Right: ({s})", .{ node.?.data, left_value, right_value });
        }
    };
}

pub fn main() !void {}
