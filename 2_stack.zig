//! Stack: Last In First Out

// Requirements:
// Stack needs to be generic
// function: push(value): void
//   Add "value" to the Stack
// function: pop(): T
//   Remove the "next" element and return it
//   For Stack, "next" element is the "newest" element
// function: peek(): T
//   Return the "next" value, without removing it
// function: display(): void
//   Visually display the Stack in the console, in order of removal
//   i.e. element on the left is the next element that will be returned by pop()

// Hint: you can use (but not limited) to store data:
//   -slice
//   -ArrayList (from standard library)
//   -LinkedList (from previous lesson)
// Challenge: implement a Stack using a Slice

// For all the functions above, feel free to modify the return types to account for error handling:
//  e.g. make the return type optional, or an error union

const print = @import("std").debug.print;
const ArrayList = @import("std").ArrayList;
const Allocator = @import("std").mem.Allocator;
const GeneralPurposeAllocator = @import("std").heap.GeneralPurposeAllocator;

fn Stack(comptime T: type) type {
    return struct {
        data: ArrayList(T),

        const This = @This();

        fn init(allocator: Allocator) This {
            return This{ .data = ArrayList(T).init(allocator) };
        }

        fn deallocate(this: This) void {
            this.data.deinit();
        }

        fn display(this: This) void {
            if (this.data.items.len == 0) {
                print("[EMPTY]\n", .{});
                return;
            }

            var idx: usize = this.data.items.len - 1;
            while (idx >= 0) : (idx -= 1) {
                print("{any} ", .{this.data.items[idx]});
                if (idx == 0) break;
            }
            print("\n", .{});
        }

        fn push(this: *This, value: T) !void {
            try this.data.append(value);
        }

        fn pop(this: *This) ?T {
            return this.data.popOrNull();
        }

        fn peek(this: This) ?T {
            if (this.data.items.len == 0) return null;
            const max_idx = this.data.items.len - 1;
            return this.data.items[max_idx];
        }
    };
}

fn StackSlice(comptime T: type) type {
    return struct {
        data: []T,
        allocator: Allocator,
        count: usize = 0,

        const This = @This();

        fn init(allocator: Allocator) !This {
            const default_size = 2;
            const default_slice = try allocator.alloc(T, default_size);

            return This{ .allocator = allocator, .data = default_slice };
        }

        fn display(this: This) void {
            if (this.count == 0) {
                print("[EMPTY]\n", .{});
                return;
            }

            var idx: usize = this.count - 1;
            while (idx >= 0) : (idx -= 1) {
                print("{any} ", .{this.data[idx]});
                if (idx == 0) break;
            }
            print("\n", .{});
        }

        fn deallocate(this: This) void {
            this.allocator.free(this.data);
        }

        fn push(this: *This, value: T) !void {
            if (this.count == this.data.len) {
                const new_slice = try this.allocator.alloc(T, this.data.len * 2);
                for (this.data, 0..) |element, idx| {
                    new_slice[idx] = element;
                }
                this.allocator.free(this.data);
                this.data = new_slice;
            }
            this.data[this.count] = value;
            this.count += 1;
        }

        fn pop(this: *This) ?T {
            if (this.count == 0) return null;
            const output: T = this.data[this.count - 1];
            this.count -= 1;
            return output;
        }

        fn peek(this: This) ?T {
            if (this.count == 0) return null;
            return this.data[this.count - 1];
        }
    };
}

pub fn main() !void {
    var gpa = GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    var stack = try StackSlice(u8).init(allocator);
    defer stack.deallocate();
    stack.display();

    try stack.push(5);
    try stack.push(9);
    stack.display();
    try stack.push(0);
    try stack.push(1);
    try stack.push(2);
    try stack.push(3);
    stack.display();
    print("Size of slice: {}\n", .{stack.data.len});

    print("Popped value: {any}\n", .{stack.pop()});
    stack.display();

    print("Peeked value: {any}\n", .{stack.peek()});
    stack.display();
}
