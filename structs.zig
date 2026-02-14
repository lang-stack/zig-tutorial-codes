const print = @import("std").debug.print;

const Point = struct {
    x: u8,
    y: u8,
    z: u8 = 0,

    const num_of_dimensions = 3;

    fn init(x: u8, y: u8, z: u8) Point {
        return Point{ .x = x, .y = y, .z = z };
    }

    fn printPoint(this: Point) void {
        print("Point: {}\n", .{this});
    }
};

pub fn main() void {
    print("type of point: {}\n", .{@TypeOf(Point)});

    const origin: Point = Point{ .x = 0, .y = 0 };
    origin.printPoint();

    const point1 = Point{ .x = 3, .y = 2, .z = 7 };
    point1.printPoint();

    print("num_of_dimensions of Point: {}\n", .{Point.num_of_dimensions});

    const point3: Point = Point.init(3, 3, 3);
    point3.printPoint();
}
