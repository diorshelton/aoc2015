const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var stdin_buffer: [1024]u8 = undefined;
    var stdin_reader = std.Io.File.stdin().reader(init.io, &stdin_buffer);
    const stdin = &stdin_reader.interface;

    var floor: i32 = 0;
    var position: u32 = 0;
    var basement_position: ?u32 = null;

    while (true) {
        const byte = stdin.takeByte() catch |err| switch (err) {
            error.EndOfStream => break,
            else => return err,
        };

        switch (byte) {
            '(' => floor += 1,
            ')' => floor -= 1,
            else => continue,
        }

        position += 1;

        if (floor == -1 and basement_position == null) {
            basement_position = position;
        }
    }

    std.debug.print("Part 1 - Floor: {}\n", .{floor});
    if (basement_position) |p| {
        std.debug.print("Part 2 - First basement position: {}\n", .{p});
    } else {
        std.debug.print("Part 2 - Santa never enters the basement\n", .{});
    }
}
