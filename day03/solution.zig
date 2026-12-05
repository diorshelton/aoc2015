const std = @import("std");
const expectEqual = std.testing.expectEqual;

pub fn main(init: std.process.Init) !void {
    const io = init.io;

    const file = try std.Io.Dir.cwd().openFile(io, "input.txt", .{});
    defer file.close(io);

    var file_buffer: [1024 * 8]u8 = undefined;

    var file_reader = file.readerStreaming(io, &file_buffer);
    const reader: *std.Io.Reader = &file_reader.interface;

    const gpa = init.gpa;

    var list: std.ArrayList(u8) = .empty;
    defer list.deinit(gpa);

    while (true) {
        const byte = reader.takeByte() catch |err| switch (err) {
            error.EndOfStream => break,
            else => return err,
        };

        if (byte == '\n' or byte == '\r') break;

        try list.append(gpa, byte);
    }

    const count = try countHousesTwo(gpa, list.items);

    std.debug.print("house count: {}\n", .{count});
}

const House = struct {
    x: i32,
    y: i32,
};

pub fn countHouses(allocator: std.mem.Allocator, input: []const u8) !u32 {
    var map = std.AutoHashMap(House, bool).init(allocator);
    defer map.deinit();

    var start: House = .{ .x = 0, .y = 0 };

    try map.put(start, true);

    for (input) |direction| {
        switch (direction) {
            '^' => start.x += 1,
            'v' => start.x -= 1,
            '>' => start.y += 1,
            '<' => start.y -= 1,
            else => return error.InvalidDirection,
        }

        try map.put(start, true);
    }
    return map.count();
}

const Driver = struct {
    name: []const u8,
    location: House,
};

pub fn countHousesTwo(allocator: std.mem.Allocator, instructions: []const u8) !u32 {
    var map = std.AutoHashMap(House, void).init(allocator);
    defer map.deinit();

    const start: House = .{ .x = 0, .y = 0 };

    var dashers: [2]House = .{ start, start };

    try map.put(start, {});

    for (instructions, 0..) |direction, i| {
        const dasher = &dashers[i % 2];

        switch (direction) {
            '^' => dasher.x += 1,
            'v' => dasher.x -= 1,
            '>' => dasher.y += 1,
            '<' => dasher.y -= 1,
            else => return error.InvalidDirection,
        }

        try map.put(dasher.*, {});
    }

    return map.count();
}

// FIXME: both tests below call countHouses/countHousesTwo, which return `!u32`
// (an error union). Comparing against a plain u32 won't work without `try`.
test "Part One" {
    const allocator = std.testing.allocator;
    const testOne = ">";
    const testTwo = "^>v<";
    const testThree = "^v^v^v^v^v";

    const inputs = [_][]const u8{ testOne, testTwo, testThree };

    const expected = [_]u32{ 2, 4, 2 };

    for (expected, inputs) |exp, input| {
        try std.testing.expectEqual(exp, countHouses(allocator, input));
    }
}

test "Part Two" {
    const allocator = std.testing.allocator;
    const testOne = "^v";
    const testTwo = "^>v<";
    const testThree = "^v^v^v^v^v";

    const inputs = [_][]const u8{ testOne, testTwo, testThree };

    const expected = [_]u32{ 3, 3, 11 };

    for (expected, inputs) |exp, input| {
        try std.testing.expectEqual(exp, countHousesTwo(allocator, input));
    }
}
