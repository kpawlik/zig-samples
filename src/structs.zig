const std = @import("std");

pub const Person = struct {
    name: []const u8,
    age: u8,
    pub fn greet(self: Person) void {
        std.debug.print("Hello, my name is {s} and I am {d} years old.\n", .{self.name, self.age});
    }
};

pub fn newPerson(name: []const u8, age: u8) Person {
    return Person{
        .name = name,
        .age = age,
    };
}

pub fn printPerson(p: Person) void {
    std.debug.print("Name: {s}, Age: {d}\n", .{p.name, p.age});
}

pub fn structsExample(name: []const u8, age: u8) type {
    return struct{
        name: []const u8 = name,
        age: u8 = age,
    };
}