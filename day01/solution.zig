const std = @import("std");

pub fn main(init: std.process.Init) !void {
    var stdin_buffer: [1024]u8 = undefined;

    var stdin_reader = std.Io.File.stdin().reader(init.io, &stdin_buffer);

    const stdin = &stdin_reader.interface;

    var floor: i32 = 0;
    var byteIindex: u32 = 0;
    var position: u32 = undefined;

    while (true) : (byteIindex += 1) {
        const byte = stdin.takeByte() catch |err| {
            const errorName = @errorName(err);
            const is_equal = std.mem.eql(u8, "EndOfStream", errorName);
            if (is_equal) break;
            return err;
        };

        if (byte == '(') {
            floor += 1;
        }

        if (byte == ')') {
            floor -= 1;
        }

        if (floor == -1) {
            position = byteIindex + 1;
            std.debug.print("Santa is in basement, position: {}\n", .{position});
        }
    }
    std.debug.print("Floor Number: {}\n", .{floor});
}
