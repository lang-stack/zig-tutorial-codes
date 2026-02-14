const print = @import("std").debug.print;

const SimpleUnion = union { integer: u8, boolean: bool };

const DataTypes = enum { integer, float, boolean };
const TaggedUnion = union(DataTypes) { integer: u8, float: f16, boolean: bool };
const InferredTaggedUnion = union(enum) { field1: u8, field2: f16 };

pub fn main() void {
    var simple_union: SimpleUnion = SimpleUnion{ .integer = 5 };
    simple_union = SimpleUnion{ .boolean = true };

    // You can onlu call active field from union
    print("simple_union: {}\n", .{simple_union.boolean});

    var tagged_union: TaggedUnion = TaggedUnion{ .float = 3.14 };
    tagged_union = TaggedUnion{ .integer = 0 };
    print("tagged_union: {}\n", .{tagged_union});
    print("simple_union: {}\n", .{simple_union});
}
