const std = @import("std");

pub fn stringsS() !void {
    std.debug.print("Sting concatenation:\n", .{});
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();
    const allocator = arena.allocator();
    const part1 = "Dynamic";
    const part2 = "Content";
    const part3 = "from a pointer";
    const part4 = 1234;
    const result = try std.fmt.allocPrint(allocator, "{s} {s} {s} {d}!", .{ part1, part2, part3, part4 });
    defer allocator.free(result);
    std.debug.print("{s}\n", .{result});
}

pub fn map() !void {
    std.debug.print("Map example:\n", .{});
    var gpa = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    gpa.deinit();
    const all = gpa.allocator();
    var m = std.StringHashMap([]const u8).init(all);
    defer m.deinit();
    try m.put("aaa", "bbb");
    try modMap(&m);
    var i = m.iterator();
    while (i.next()) |entry| {
        std.debug.print("{s}:{s}\n", .{ entry.key_ptr.*, entry.value_ptr.* });
    }
}

fn modMap(m: *std.StringHashMap([]const u8)) !void {
    try m.put("ccc", "ddd");
}
