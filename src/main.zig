const std = @import("std");
const rl = @import("raylib");

/// This imports the separate module containing `root.zig`. Take a look in `build.zig` for details.
const lib = @import("RobotWritesALoveSong_lib");

const battle = @import("battle.zig");

const SceneType = enum {
    Battle,
    Shop,
};

pub const RunInfo = struct {};

const SCREEN_WIDTH: i32 = 800;
const SCREEN_HEIGHT: i32 = 600;

pub fn main() !void {
    rl.initWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "Robot Writes A Love Song");
    defer rl.closeWindow();

    rl.setTargetFPS(60);

    
    try Startup();

    const current_scene: SceneType = .Battle;
    const run_info = RunInfo{};

    while (!rl.windowShouldClose()) {
        try Update();


        rl.beginDrawing();
        defer rl.endDrawing();

        //drawBackground(&scroll_offset, &scroll_speed, color1, color2);

        rl.clearBackground(rl.Color.white);

        // Method 1: Vertical gradient strips that scroll horizontally

        switch (current_scene) {
            .Battle => {
                //battle.justADumbTest();
                battle.RunBattle(run_info);
            },
            .Shop => {
                //LoadShop();
            }
        }

        //const gokuImage = try rl.loadImage("src/assets/goku.png");
        //const gokuTexture = try rl.loadTextureFromImage(gokuImage);

        //rl.unloadImage(gokuImage);
        //defer rl.unloadTexture(gokuTexture);

        try Render();
    }

    try Shutdown();
}

fn Startup() !void {
    rl.initAudioDevice();
}

fn Update() !void {}

fn Render() !void {}

fn Shutdown() !void {
    rl.closeAudioDevice();
}



