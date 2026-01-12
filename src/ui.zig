const std = @import("std");
const rl = @import("raylib");

const Button = struct {
    rect: rl.Rectangle,
    text: []const u8,
    font_size: i32,
    normal_color: rl.Color,
    hover_color: rl.Color,
    pressed_color: rl.Color,
    text_color: rl.Color,
    
    const Self = @This();
    
    pub fn init(x: f32, y: f32, width: f32, height: f32, text: []const u8) Self {
        return Self{
            .rect = rl.Rectangle{ .x = x, .y = y, .width = width, .height = height },
            .text = text,
            .font_size = 20,
            .normal_color = rl.Color.light_gray,
            .hover_color = rl.Color.gray,
            .pressed_color = rl.Color.dark_gray,
            .text_color = rl.Color.black,
        };
    }
    
    pub fn isPressed(self: *const Self) bool {
        const mouse_pos = rl.getMousePosition();
        const mouse_on_button = rl.checkCollisionPointRec(mouse_pos, self.rect);
        //return mouse_on_button and rl.isMouseButtonPressed(rl.MouseButton.mouse_button_left);
        return mouse_on_button and rl.isMouseButtonDown(.left);
    }
    
    pub fn isHovered(self: *const Self) bool {
        const mouse_pos = rl.getMousePosition();
        return rl.checkCollisionPointRec(mouse_pos, self.rect);
    }
    
    pub fn draw(self: *const Self) void {
        var color = self.normal_color;
        
        if (self.isHovered()) {
            //if (rl.isMouseButtonDown(rl.MouseButton.mouse_button_left)) {
            if (rl.isMouseButtonDown(.left)) {
                color = self.pressed_color;
            } else {
                color = self.hover_color;
            }
        }
        
        // Draw button rectangle
        rl.drawRectangleRec(self.rect, color);
        rl.drawRectangleLinesEx(self.rect, 2, rl.Color.black);
        
        // Calculate text position to center it
        const text_width = rl.measureText(toNullTerminated(self.text.ptr), self.font_size);
        const text_x = self.rect.x + (self.rect.width - @as(f32, @floatFromInt(text_width))) / 2;
        const text_y = self.rect.y + (self.rect.height - @as(f32, @floatFromInt(self.font_size))) / 2;
        
        // Draw text
        rl.drawText(toNullTerminated(self.text.ptr), @as(i32, @intFromFloat(text_x)), @as(i32, @intFromFloat(text_y)), self.font_size, self.text_color);
    }
};

fn toNullTerminated(ptr: [*]const u8) [:0]const u8 {
    //var i: usize = 0;
    //while (ptr[i] != 0) : (i += 1) {} // Finds null terminator
    const null_terminated: [:0]const u8 = std.mem.span(ptr);

    return null_terminated;

    //return ptr[0..:0]; // This assumes there is a null terminator
}


pub fn DrawHUD() void {
    rl.drawRectangle(10, 490, 156, 100, rl.Color.green);
    rl.drawRectangleLines(10, 490, 156, 100, rl.Color.black);
    rl.drawText("Player", 15, 510, 20, rl.Color.white);

    rl.drawRectangle(200, 490, 300, 100, rl.Color.white);
    rl.drawRectangleLines(200, 490, 300, 100, rl.Color.black);

    var playTurnButton: Button = Button.init(210, 500, 200, 70, "Execute Instructions");

    if (playTurnButton.isPressed()) {
        std.debug.print("executing instruction set... beep boop...\n", .{});
    }

    playTurnButton.draw();

}
