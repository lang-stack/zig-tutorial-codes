const std = @import("std");
const print = std.log.debug;

pub fn main() void {
    // Unsigned integers can have both positive and negative values.
    // Signed integers can onlu have positive integers.
    const unsigned_int: u8 = 15;
    const signed_int: i16 = 9;

    _ = unsigned_int;
    _ = signed_int;

    // We can define unsigned as u and signed as i followed by the number of bits we use.
    // In the below example, we are using unsigned integer with 7 bits.
    const unsigned_int_7: u7 = 8;

    _ = unsigned_int_7;

    // Unlike integers we can't define any bits to float.
    // By default float has 5 fixed types.
    const float_16: f16 = 1.234;
    const float_32: f32 = 1.234;
    const float_64: f64 = 1.234;
    const float_80: f80 = 1.234;
    const float_128: f128 = 1.234;

    _ = float_16;
    _ = float_32;
    _ = float_64;
    _ = float_80;
    _ = float_128;

    const a_bool: bool = true;

    // We can assign void to a variable
    const a_void: void = void{};
    _ = a_void;

    // We can create type of a variable
    const unsigned_8_bit_variable: type = u8;
    _ = unsigned_8_bit_variable;

    // We can get the type of any existing variable and assign it to a new type variable
    const type_of_a_bool: type = @TypeOf(a_bool);
    print("Type of a bool: {}", .{type_of_a_bool});

    // We can get more information about the type by passing type as argument to @typeInfo method
    print("typeof u8: {}", .{@typeInfo(u8)});

    // We can get the memory address of the variable
    // Need to pass a pointer using "&" to the method
    const memory_addr: usize = @intFromPtr(&a_bool);
    print("Memory address of a bool: {}", .{memory_addr});

    // We can tell the compiler that the variable hold same type value using comptype. So that we can ignore adding type for the mutable variable
    comptime var mutable_int = 5;
    _ = &mutable_int;
}

// If a function doesn't return anything and keeps running, it is noreturn type
fn infiniteLoop() noreturn {
    while (true) {}
}

fn logValue(value: anytype) void {
    // Log value
    _ = value;
}

fn logErr(value: anyerror) void {
    // Logs error
    _ = value;
}
