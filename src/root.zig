//! By convention, root.zig is the root source file when making a library.
const std = @import("std");
const strs = @import("strings.zig");
const prs = @import("structs.zig");

pub fn bufferedPrint() !void {
    // Stdout is for the actual output of your application, for example if you
    // are implementing gzip, then only the compressed bytes should be sent to
    // stdout, not any debugging messages.
    var stdout_buffer: [1024]u8 = undefined;
    var stdout_writer = std.fs.File.stdout().writer(&stdout_buffer);
    const stdout = &stdout_writer.interface;

    try stdout.print("Run `zig build test` to run the tests.\n", .{});

    try stdout.flush(); // Don't forget to flush!
}

pub fn add(a: i32, b: i32) i32 {
    return a + b;
}

test "basic add functionality" {
    try std.testing.expect(add(4, 7) == 11);
}

pub fn strings() !void {
    try strs.stringsS();
}

pub fn map() !void {
    try strs.map();
}

pub fn tryPersons() !void {
    const p1 = prs.newPerson("Alice", 30);
    p1.greet();
    prs.printPerson(p1);
    const ator = std.heap.page_allocator;
    var persons = try ator.alloc(prs.Person, 3);
    persons[0] = prs.newPerson("Bob", 25);
    persons[1] = prs.newPerson("AAA", 35);
    persons[2] = prs.newPerson("Mia", 35);
    for (persons) |person| person.greet();
    ator.free(persons);
}
