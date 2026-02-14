const print = @import("std").debug.print;

const IOError = error{ FileNotFound, PermissionDenied, ValueIsNull };
const PrintError = error{ValueIsNull};

pub fn main() void {
    print("IOEerror.FileNotFound: {}\n", .{IOError.FileNotFound});
    print("int of IOError.FileNotFound: {}\n", .{@intFromError(IOError.FileNotFound)});

    const custom_error = error.ValueIsNull;
    print("IOError.ValueIsNull == custom_error: {}\n", .{IOError.ValueIsNull == custom_error});

    // It will work as long as you define errors within the error sets.
    // It will fail at compile time if you you any other error.
    var int_or_error: IOError!u8 = writeToFile();
    int_or_error = IOError.FileNotFound;
    int_or_error = PrintError.ValueIsNull;
    int_or_error = error.FileNotFound;

    print("int_or_error: {!}\n", .{int_or_error});
    int_or_error = 10;
    print("int_or_error: {!}\n", .{int_or_error});

    if (int_or_error) |val| {
        // Variable doesn't hold an error
        _ = val;
    } else |err_val| {
        // Variable holds an error
        _ = err_val;
    }

    int_or_error catch 10;
}

fn writeToFile() !u8 {
    return 5;
}
