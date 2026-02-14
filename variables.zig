// Top level variables can be defined outside of functions and can be used inside functions
const std = @import("std");
const print = std.log.debug;

pub fn main() void {
    var mutable_num: u8 = 13;
    const const_num: u8 = 5;

    _ = &mutable_num; // Add variable memory address for mutable variables to ignore them.

    // We don't need to define type for constants, the compiler will pick the type at compile time.
    const no_type_int = 15;

    // Unused variables can return error, so make sure to ignore them if not using.
    _ = no_type_int;

    // But for variables, we need to define types.
    // But for specific variables like boolean, we don'e need to define type
    var is_true = true;

    is_true = false;

    print("Number: {d}", .{const_num});

    const a_boolean: bool = true;

    // We can also define optional types
    const optional: ?u8 = null;

    _ = a_boolean;
    _ = optional;

    // undefined can be used for any type of variable
    const num_var: u8 = undefined;
    const bool_value: bool = undefined;

    print("Num var is defined : {}", .{num_var == undefined});
    print("Bool var is defined : {}", .{bool_value == undefined});
}
