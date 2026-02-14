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
    const typeInfoT = @typeInfo(T);
    if (T != comptime_int and
        T != comptime_float and
        switch (typeInfoT) {
        .int, .float => false,
        else => true,
    }) {
        return error.InvalidType;
    }

    return struct {
        root: ?*Node = null,
        allocator: Allocator,

        const This = @This();
        const Node = struct { data: T, left: ?*Node = null, right: ?*Node = null };

        fn init(allocator: Allocator) This {
            return This{ .allocator = allocator };
        }

        fn insert(this: *This, value: T) !void {
            const new_node: *Node = try this.allocator.create(Node);
            errdefer this.allocator.destroy(new_node);
            new_node.* = Node{ .data = value };

            if (this.root == null) {
                this.root = new_node;
            } else {
                var current_node: *Node = this.root.?;
                while (true) {
                    if (value < current_node.data) {
                        if (current_node.left == null) {
                            current_node.left = new_node;
                            break;
                        } else {
                            current_node = current_node.left.?;
                        }
                    } else if (value > current_node.data) {
                        if (current_node.right == null) {
                            current_node.right = new_node;
                            break;
                        } else {
                            current_node = current_node.right.?;
                        }
                    } else {
                        this.allocator.destroy(new_node);
                        break; //Values are equal. Do nothing
                    }
                }
            }
        }

        fn remove(this: *This, value: T) void {
            if (this.root == null) return;

            //find the node with "value"
            var current_node: *Node = this.root.?;
            var parent_node: ?*Node = null;
            var current_is_left_child: bool = false;

            while (current_node.data != value) {
                if (value < current_node.data) {
                    if (current_node.left != null) {
                        parent_node = current_node;
                        current_node = current_node.left.?;
                        current_is_left_child = true;
                    } else break;
                } else {
                    if (current_node.right != null) {
                        parent_node = current_node;
                        current_node = current_node.right.?;
                        current_is_left_child = false;
                    } else break;
                }
            }

            //if node with "value" not found, terminate the function
            if (current_node.data != value) return;

            //if node has both children, find the smallest child node that is larger than "current_node", and replace these nodes
            if (current_node.left != null and current_node.right != null) {
                var successor: *Node = current_node.right.?;
                var successor_parent: *Node = current_node;
                var successor_is_left_child = false;
                while (successor.left) |_| {
                    successor_parent = successor;
                    successor = successor.left.?;
                    successor_is_left_child = true;
                }

                //place the "successor" into the correct place
                if (parent_node == null) {
                    //in case the node we are deleting is the root node
                    this.root = successor;
                } else {
                    if (current_is_left_child) {
                        parent_node.?.left = successor;
                    } else {
                        parent_node.?.right = successor;
                    }
                }
                const successor_left: ?*Node = successor.left;
                const successor_right: ?*Node = successor.right;
                successor.left = current_node.left;
                successor.right = current_node.right;

                //place the "current_node" into the correct place
                if (successor_parent == current_node) {
                    //edge case when the "successor" is the immediate child of "current_node"
                    successor_parent = successor;
                }
                if (successor_is_left_child) {
                    successor_parent.left = current_node;
                } else {
                    successor_parent.right = current_node;
                }

                current_node.left = successor_left;
                current_node.right = successor_right;
                parent_node = successor_parent;
                current_is_left_child = successor_is_left_child;
            }

            if (current_node.left != null or current_node.right != null) {
                const child_node: *Node = current_node.left orelse current_node.right.?;

                if (parent_node != null) {
                    if (current_is_left_child) {
                        parent_node.?.left = child_node;
                    } else {
                        parent_node.?.right = child_node;
                    }
                } else {
                    //in case the node we are deleting is the root node
                    this.root = child_node;
                }
            } else {
                if (parent_node != null) {
                    if (current_is_left_child) {
                        parent_node.?.left = null;
                    } else {
                        parent_node.?.right = null;
                    }
                } else {
                    this.root = null;
                }
            }
            this.allocator.destroy(current_node);
        }

        fn hasValue(this: This, value: T) bool {
            var current_node: ?*Node = this.root;
            while (current_node) |unwrapped_node| {
                if (value == unwrapped_node.data) return true;
                if (value < unwrapped_node.data) {
                    current_node = unwrapped_node.left;
                } else if (value > unwrapped_node.data) {
                    current_node = unwrapped_node.right;
                }
            }
            return false;
        }

        fn deallocate(this: *This) void {
            if (this.root != null) {
                _deallocateNode(this.root.?, this.allocator);
            }
        }

        fn _deallocateNode(node: *Node, allocator: Allocator) void {
            const left_node: ?*Node = node.left;
            const right_node: ?*Node = node.right;

            allocator.destroy(node);
            if (left_node != null) {
                _deallocateNode(left_node.?, allocator);
            }
            if (right_node) |unwrapped_right_node| {
                _deallocateNode(unwrapped_right_node, allocator);
            }
        }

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
                        //the "buffer" we provided is too small
                        //increase the size, recreate "buffer", and try again
                        BufPrintError.NoSpaceLeft => {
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

pub fn main() !void {
    var general_purpose_allocator = GeneralPurposeAllocator(.{}){};
    defer _ = general_purpose_allocator.deinit();
    const allocator = general_purpose_allocator.allocator();

    const U8SearchTree: type = try SearchTree(u8);
    var u8_tree: U8SearchTree = U8SearchTree.init(allocator);
    defer u8_tree.deallocate();

    u8_tree.display();
    try u8_tree.insert(5);
    u8_tree.display();

    print("\n", .{});
    u8_tree.remove(5);
    u8_tree.display();

    print("\n", .{});
    try u8_tree.insert(15);
    try u8_tree.insert(17);
    try u8_tree.insert(19);
    u8_tree.display();

    print("\n", .{});
    u8_tree.remove(17);
    u8_tree.remove(7);
    u8_tree.display();

    print("tree has 15: {}\n", .{u8_tree.hasValue(15)});
    print("tree has 17: {}\n", .{u8_tree.hasValue(17)});
    print("tree has 19: {}\n", .{u8_tree.hasValue(19)});

    print("\n", .{});
    try u8_tree.insert(25);
    try u8_tree.insert(10);
    try u8_tree.insert(6);
    try u8_tree.insert(12);
    try u8_tree.insert(11);
    try u8_tree.insert(13);
    try u8_tree.insert(14);
    try u8_tree.insert(17);
    try u8_tree.insert(16);
    try u8_tree.insert(23);
    try u8_tree.insert(27);
    try u8_tree.insert(7);
    u8_tree.display();

    print("\n", .{});
    u8_tree.remove(12);
    u8_tree.display();

    print("\n", .{});
    u8_tree.remove(19);
    u8_tree.display();

    print("\n", .{});
    u8_tree.remove(15);
    u8_tree.display();
}
