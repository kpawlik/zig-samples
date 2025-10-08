const std = @import("std");

pub fn main() !void {
    const file_path = "e:\\zig\\samples\\examples\\silnia.zig";
    // Initiate allocator
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer _ = arena.deinit();
    const alloc = arena.allocator();

    // Read contents from file "./filename"
    const cwd = std.fs.cwd();
    var file_contents: []u8 = undefined;
    file_contents = try cwd.readFileAlloc(file_path, alloc, std.Io.Limit.unlimited);
    std.debug.print("size {}\n", .{file_contents.len});
    defer alloc.free(file_contents);
    // Print file contents
    std.debug.print("{s}\n", .{file_contents});
}
