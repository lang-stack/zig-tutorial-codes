//! Queue: First In First Out

// Requirements:
// Queue needs to be generic
// function: push(value): void
//   Add "value" to the Queue
// function: pop(): T
//   Remove the "next" element and return it
//   For Queue, "next" element is the "oldest" element
// function: peek(): T
//   Return the "next" value, without removing it
// function: display(): void
//   Visually display the Queue in the console, in order of removal
//   i.e. element on the left is the next element that will be returned by pop()

// Hint: you can use (but not limited) to store data:
//   -slice
//   -ArrayList (from standard library)
//   -LinkedList (from previous lesson)

// For all the functions above, feel free to modify the return types to account for error handling:
//  e.g. make the return type optional, or an error union

const print = @import("std").debug.print;
const LinkedList = @import("1_linked_list.zig").LinkedList;
const Allocator = @import("std").mem.Allocator;
const GeneralPurposeAllocator = @import("std").heap.GeneralPurposeAllocator;

fn Queue(comptime T: type) type {
    return struct {
        data: LinkedList(T),
        const This = @This();

        fn init(allocator: Allocator) This {
            return This{ .data = LinkedList(T).init(allocator) };
        }

        fn display(this: This) void {
            this.data.display();
        }

        fn push(this: *This, value: T) !void {
            try this.data.append(value);
        }

        fn deallocate(this: *This) void {
            this.data.deallocate();
        }

        fn pop(this: *This) ?T {
            return this.data.popHead();
        }

        fn peek(this: This) ?T {
            if (this.data.head_node == null) return null;
            return this.data.head_node.?.value;
        }
    };
}

pub fn main() !void {
    var gpa = GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    var queue = Queue(u8).init(allocator);
    defer queue.deallocate();
    queue.display();

    try queue.push(5);
    try queue.push(0);
    try queue.push(7);
    queue.display();
    const popped_el = queue.pop();
    queue.display();
    print("Popped element: {any}\n", .{popped_el});
    _ = queue.pop();
    _ = queue.pop();
    queue.display();
    _ = queue.pop();
    queue.display();
    try queue.push(5);
    try queue.push(0);
    try queue.push(7);
    print("Peek value: {any}\n", .{queue.peek()});
    _ = queue.pop();
    _ = queue.pop();
    _ = queue.pop();
    print("Peek value: {any}\n", .{queue.peek()});
}
