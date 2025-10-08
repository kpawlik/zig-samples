const std=@import("std");


pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();

    const allocator = arena.allocator();
    const args = try std.process.argsAlloc(allocator);
    
    const len = args.len;
    if (len < 2) {
        std.debug.print("Usage: {s} <number>\n", .{args[0]});
        return;
    }
    const acc = try allocator.create(u1000);
    acc.* = 1;
    const nbrArg = args[1];
    const nbrStr = @as([]const u8, nbrArg);
    const nbr = try std.fmt.parseInt(usize, nbrStr, 10);
    for (1..nbr+1)|i| {
        acc.* *= i;
    }
    std.debug.print("Sum of 1..{d} is {d}\n", .{nbr, acc.*});
    allocator.destroy(acc);
    
}