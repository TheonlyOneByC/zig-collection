const std = @import("std");

fn rot(text : []const u8, allocator : std.mem.Allocator, shift : u8) ![]u8 {
 const b : []u8 = try allocator.alloc(u8, text.len);   
 for (0..text.len) | i | {
    const char = text[i];
    const s = shift % 26;
    b[i] = switch(char) {
        'A'...'Z' => 'A' + @as(u8, @intCast(@mod(char - 'A' + s, 26))),
        'a'...'z' =>  'a' + @as(u8,@intCast(@mod(char - 'a' + s, 26))),
        else => char,
        
    };
 }
 return b;
}

pub fn main() !void {
const allocator = std.heap.page_allocator;
const s : []const u8 = "Hello";

const r : []u8 = try rot(s, allocator, 13);
defer allocator.free(r);
std.debug.print("{s}", .{r});


}
