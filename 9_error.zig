//! Errors

const print = @import("std").debug.print;

const IOError = error{ FileNotFound, PermissionDenied, ValueIsNull };
const PrintError = error{ValueIsNull};

pub fn main() !void {
    print("IOError.FileNotFound: {}\n", .{IOError.FileNotFound});
    print("int of IOError.FileNotFOund: {}\n", .{@intFromError(IOError.FileNotFound)});
    print("int of IOError.ValueIsNull: {}\n", .{@intFromError(IOError.ValueIsNull)});
    print("int of PrintError.ValueIsNull: {}\n", .{@intFromError(PrintError.ValueIsNull)});
    print("IOError.ValueIsNull == PrintError.ValueIsNull: {}\n", .{IOError.ValueIsNull == PrintError.ValueIsNull});
    const custom_error = error.ValueIsNull;
    print("IOError.ValueIsNull == custom_error: {}\n", .{IOError.ValueIsNull == custom_error});

    print("\n", .{});
    var int_or_error: IOError!u8 = writeToFile();
    int_or_error = IOError.FileNotFound;
    int_or_error = PrintError.ValueIsNull;
    int_or_error = error.FileNotFound;
    // int_or_error = error.AnotherError;
    print("int_or_error: {!}\n", .{int_or_error});
    int_or_error = 10;
    print("int_or_error: {!}\n", .{int_or_error});

    //if (int_or_error) |val| {
    //    //variable does not hold an error
    //    _ = val;
    //} else |err_val| {
    //    //variable holds an error
    //    _ = err_val;
    //}

    int_or_error = IOError.FileNotFound;
    print("int_or_error default unwrap value: {}\n", .{int_or_error catch 5});

    int_or_error = 0;
    var unwrapped_val = try int_or_error;
    _ = &unwrapped_val;
    //equivalent to:
    //unwrapped_val = if (int_or_error) |val| blk: {
    //    break :blk val;
    //} else |err| {
    //    return err;
    //};

    print("\n", .{});
    logError(IOError.FileNotFound);
    logError(PrintError.ValueIsNull);
    logError(error.SomeError);
}

fn writeToFile() !u8 {
    return 5;
}

fn logError(err: anyerror) void {
    print("Error: {}\n", .{err});
}
