//! Linked List
//! A "chain" of nodes where each node has 2 properties: data, and a reference to the next node

// Requirements:
// Linked List must be generic
// function: append(value): void
//   add "value" to the end of the Linked List
// function: prepend(value): void
//   add "value" to the beginning of the Linked List
// function: remove(value): bool
//   remove a given value from the Linked List. Return "true" if the value was found, "false" otherwise
// function: popHead(): T
//   return and remove the head (first) node
// function: popTail(): T
//   return and remove the tail (last) node
// function: hasValue(value): bool
//   return "true" if the Linked List has "value". Otherwise return "false"
// function: display(): void
//   print a visual representation of the Linked List to console

// For all the functions above, feel free to modify the return types to account for error handling:
//  e.g. make the return type optional, or an error union

const print = @import("std").debug.print;
const Allocator = @import("std").mem.Allocator;
const GeneralPurposeAllocator = @import("std").heap.GeneralPurposeAllocator;

fn LinkedList(comptime T: type) type {
    return struct {
        allocator: Allocator,
        head_node: ?*Node = null,

        const Node = struct { value: T, next: ?*Node = null };
        const This = @This();

        fn init(allocator: Allocator) This {
            return This{ .allocator = allocator };
        }

        fn append(this: *This, value: T) !void {
            const new_node: *Node = try this.allocator.create(Node);
            errdefer this.allocator.destroy(new_node);

            new_node.* = Node{ .value = value };
            if (this.head_node == null) {
                this.head_node = new_node;
            } else {
                var last_node: *Node = this.head_node.?;
                while (last_node.next) |next_node| {
                    last_node = next_node;
                }
                last_node.next = new_node;
            }
        }

        fn prepend(this: *This, value: T) !void {
            const new_node: *Node = try this.allocator.create(Node);
            errdefer this.allocator.destroy(new_node);

            new_node.* = Node{ .value = value };
            if (this.head_node == null) {
                this.head_node = new_node;
            } else {
                new_node.next = this.head_node;
                this.head_node = new_node;
            }
        }

        fn hasValue(this: This, value: T) bool {
            var current_node: ?*Node = this.head_node;

            while (current_node) |unwrapped_node| {
                if (unwrapped_node.value == value) return true;
                current_node = unwrapped_node.next;
            }

            return false;
        }

        fn remove(this: *This, value: T) bool {
            var parent_node: ?*Node = null;
            var current_node: ?*Node = this.head_node;

            while (current_node) |unwrapped_node| {
                if (unwrapped_node.value == value) {
                    if (parent_node == null) {
                        this.head_node = unwrapped_node.next;
                    } else {
                        parent_node.?.next = unwrapped_node.next;
                    }
                    this.allocator.destroy(unwrapped_node);
                    return true;
                }
                parent_node = current_node;
                current_node = unwrapped_node.next;
            }

            return false;
        }

        fn popHead(this: *This) ?T {
            if (this.head_node == null) return null;
            const output: T = this.head_node.?.value;
            const next_node: ?*Node = this.head_node.?.next;
            this.allocator.destroy(this.head_node.?);
            this.head_node = next_node;
            return output;
        }

        fn popTail(this: *This) ?T {
            var output: ?T = null;
            if (this.head_node == null or this.head_node.?.next == null) {
                return this.popHead();
            }
            var parent_node: *Node = this.head_node.?;
            var current_node: *Node = this.head_node.?.next.?;

            while (current_node.next) |next_node| {
                parent_node = current_node;
                current_node = next_node;
            }
            output = current_node.value;
            this.allocator.destroy(current_node);
            parent_node.next = null;
            return output;
        }

        fn deallocate(this: *This) void {
            var current_node: ?*Node = this.head_node;
            while (current_node) |unwrapped_node| {
                const next_node: ?*Node = unwrapped_node.next;
                this.allocator.destroy(unwrapped_node);
                current_node = next_node;
            }
        }

        fn display(this: This) void {
            if (this.head_node == null) return print("EMPTY \n", .{});
            var current_node: ?*Node = this.head_node;
            while (current_node) |unwrapped_node| {
                print("{}", .{unwrapped_node.value});
                current_node = unwrapped_node.next;
                if (current_node != null) print("->", .{});
            }
            print("\n", .{});
        }
    };
}

pub fn main() !void {
    var general_purpose_allocator = GeneralPurposeAllocator(.{}){};
    defer _ = general_purpose_allocator.deinit();
    const allocator = general_purpose_allocator.allocator();

    var u8_list = LinkedList(u8).init(allocator);
    defer u8_list.deallocate();

    try u8_list.append(5);
    try u8_list.append(7);
    try u8_list.prepend(1);
    u8_list.display();

    print("Linked List has 7: {}\n", .{u8_list.hasValue(7)});
    print("Linked List has 1: {}\n", .{u8_list.hasValue(1)});
    print("Linked List has 9: {}\n", .{u8_list.hasValue(9)});

    const removed_7 = u8_list.remove(7);
    print("Value 7 was removed: {}\n", .{removed_7});
    const removed_2 = u8_list.remove(2);
    print("Value 2 was removed: {}\n", .{removed_2});

    try u8_list.append(9);
    try u8_list.append(3);
    u8_list.display();
    const first_element = u8_list.popHead();
    print("First elemenent: {?}\n", .{first_element});
    u8_list.display();
    const last_element = u8_list.popTail();
    print("Last element: {?}\n", .{last_element});
    u8_list.display();
}
