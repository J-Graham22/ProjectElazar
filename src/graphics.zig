const color1 = rl.Color{ .r = 255, .g = 100, .b = 100, .a = 255 }; // Red-ish
const color2 = rl.Color{ .r = 100, .g = 100, .b = 255, .a = 255 }; // Blue-ish

var scroll_offset: f32 = 0.0;
const scroll_speed: f32 = 1.0; // pixels per second
                                   //
fn drawBackground(scroll_offset: *f32, scroll_speed: *const f32, color1: rl.Color, color2: rl.Color) void {
    scroll_offset.* += scroll_speed.* * rl.getFrameTime();
    if(scroll_offset.* > 1000000.0) {
        scroll_offset.* = 0.0;
    }

    const strip_width: f32 = 100.0;
    var x: f32 = -strip_width + @mod(scroll_offset.*, strip_width);
    
    while (x < SCREEN_WIDTH) {
        // Calculate interpolation factor based on position
        const cycle_pos = @mod(x + scroll_offset.*, strip_width * 2.0) / (strip_width * 2.0);
        const t = @abs(@sin(cycle_pos * std.math.pi * 2.0));
        
        const current_color = lerpColor(color1, color2, t);
        
        rl.drawRectangle(
            @intFromFloat(x), 
            0, 
            @intFromFloat(strip_width), 
            SCREEN_HEIGHT, 
            current_color
        );
        
        x += strip_width;
    }
}

fn lerpColor(color1: rl.Color, color2: rl.Color, t: f32) rl.Color {
    const t_clamped = std.math.clamp(t, 0.0, 1.0);
    return rl.Color{
        .r = @intFromFloat(@as(f32, @floatFromInt(color1.r)) * (1.0 - t_clamped) + @as(f32, @floatFromInt(color2.r)) * t_clamped),
        .g = @intFromFloat(@as(f32, @floatFromInt(color1.g)) * (1.0 - t_clamped) + @as(f32, @floatFromInt(color2.g)) * t_clamped),
        .b = @intFromFloat(@as(f32, @floatFromInt(color1.b)) * (1.0 - t_clamped) + @as(f32, @floatFromInt(color2.b)) * t_clamped),
        .a = @intFromFloat(@as(f32, @floatFromInt(color1.a)) * (1.0 - t_clamped) + @as(f32, @floatFromInt(color2.a)) * t_clamped),
    };
}
