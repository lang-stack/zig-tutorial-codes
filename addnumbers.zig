const std = @import("std");

pub fn addNumbers(num1: u8, num2: u8) u16 {
    return num1 + num2;
}

pub fn main() void {
    const number1: u8 = 5;
    var number2: u8 = 10;

    number2 = 15;

    std.debug.print("Number1: {}. Number2: {}\n", .{ number1, number2 });
}
