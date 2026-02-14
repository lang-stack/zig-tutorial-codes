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

pub fn main() !void {

}
