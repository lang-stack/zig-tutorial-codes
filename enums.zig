const print = @import("std").debug.print;

const Direction = enum(u4) {
    up,
    down,
    left,
    right,

    fn confirmDirection(this: *Direction) void {
        this.* = .left;
        print("Order confirmed\n", .{});
    }
};

fn movePlayer(direction: Direction) void {
    if (direction == Direction.up) {
        print("move up\n", .{});
    } else if (direction == Direction.left) {
        print("move left\n", .{});
    } else if (direction == Direction.down) {
        print("move down\n", .{});
    } else if (direction == Direction.right) {
        print("move right\n", .{});
    }
}

pub fn main() void {
    movePlayer(Direction.down);

    // We can get the integer value of enum using @intFromEnum function
    print("Value of Direction.down: {}\n", .{@intFromEnum(Direction.down)});

    // We can get enum element using integer
    movePlayer(@enumFromInt(0));

    var direction: Direction = .left;
    direction.confirmDirection();
}
