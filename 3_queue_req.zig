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
const Allocator = @import("std").mem.Allocator;
const GPA = @import("std").heap.GeneralPurposeAllocator;

pub fn main() !void {

}
