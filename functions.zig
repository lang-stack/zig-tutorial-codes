const std = @import("std");
const print = std.debug.print;

const externalFunctions = @import("external_functions.zig");
const doSomething = externalFunctions.doSomething;
const addNumbers = externalFunctions.addNumbers;
const modifyU8 = externalFunctions.modifyU8;
const incrementU8 = externalFunctions.incrementU8;

pub fn main() void {
    doSomething(8);

    const num1: u8 = 7;
    const num2: u8 = 10;

    _ = &num1;
    _ = &num2;

    const sum_of_nums: u8 = addNumbers(num1, num2);
    print("Sum of nums: {}\n", .{sum_of_nums});

    print("type of add numbers: {}\n", .{@TypeOf(addNumbers)});

    const output_modify_u8 = modifyU8(num2, incrementU8);
    print("Output modify u8: {}\n", .{output_modify_u8});
}
