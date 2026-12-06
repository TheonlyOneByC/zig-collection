const std = @import("std");

// Author -- TheonlyOneByC very obvious?
fn atbash(text: []const u8, allocator: std.mem.Allocator) std.mem.Allocator.Error![]u8 {
  const buf : []u8 = try allocator.alloc(u8, text.len);

for (0..text.len) | i | {
    buf[i] = switch(text[i]) {
        'A'...'Z' => 'Z' + 'A' - text[i],
        'a'...'z' => 'z' + 'a' - text[i],
        else => text[i],
    };
 }  
 return buf;
}

pub fn main() !void {
const allocator = std.heap.page_allocator;
const text : []u8 = try atbash("Hello", allocator);
std.debug.print("{s}", .{text});
 }
