const std = @import("std");

pub fn main(init: std.process.Init) !void {
    const cwd = std.Io.Dir.cwd();
    const file = try cwd.openFile(init.io, "day02/input.txt", .{ .mode = .read_only });
    defer file.close(init.io);

    var read_buffer: [1024]u8 = undefined;
    var fr = file.reader(init.io, &read_buffer);
    var reader = &fr.interface;

    std.debug.print("Starting to read lines..\n\n", .{});
    //
    //  TEST INPUT
    //    const test0: []const u8 = "2x3x4";
    //    const test1: []const u8 = "1x1x10";
    //
    //    const prisms = [_][]const u8{ test0, test1 };

    // FIXME: initialize to 0. `undefined` means `+=` below starts from garbage.
    var totalWrappingPaper: u32 = undefined;

    while (try reader.takeDelimiter('\n')) |prism| {
        std.debug.print("parsing measurements: {s}\n", .{prism});

        var iter = std.mem.tokenizeAny(u8, prism, "x");

        const length_str = iter.next() orelse continue;
        const width_str = iter.next() orelse continue;
        const height_str = iter.next() orelse continue;

        const length = try std.fmt.parseInt(u32, length_str, 10);
        const width = try std.fmt.parseInt(u32, width_str, 10);
        const height = try std.fmt.parseInt(u32, height_str, 10);

        var dimensions = [3]u32{ length, width, height };

        const paper = calcuLatePaperNeeded(&dimensions);

        totalWrappingPaper += paper;
    }

    var testArray0 = [3]u32{ 1, 1, 10 };
    var testArray1 = [3]u32{ 2, 3, 4 };

    const testValue0 = calcuLatePaperNeeded(&testArray0);
    const testValue1 = calcuLatePaperNeeded(&testArray1);

    std.debug.print("Test calculatePaperNeeded: {}\n\nTest calculatePaperNeeded: {}\n", .{ testValue0, testValue1 });

    std.debug.print("Wrapping Paper total: {any}\n\n", .{totalWrappingPaper});
}

pub fn calcuLatePaperNeeded(dimesions: *[3]u32) u32 {
    var total: u32 = undefined;

    const l = dimesions[0];
    const w = dimesions[1];
    const h = dimesions[2];

    const d1 = (l * w);
    const d2 = (w * h);
    const d3 = (h * l);

    const paperDimensions = (2 * d1) + (2 * d2) + (2 * d3);

    const extra = @min(d1, d2, d3);

    total = paperDimensions + extra;
    std.debug.print("Wrapping Paper total: {any}\n\n", .{total});

    return total;
}

//pub fn calcuLateRibbonNeeded(dimensions: *[3]u32) u32 {}
