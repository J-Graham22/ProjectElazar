const std = @import("std");
const rl = @import("raylib");
const ui = @import("ui.zig");
const RunInfo = @import("main.zig").RunInfo;

const BattleEntity = @import("battle_structs.zig").BattleEntity;
const Move = @import("battle_structs.zig").Move;

pub fn RunBattle(run_info: RunInfo) void {
    _ = run_info;

    const BattlePhases = enum { PLAYER_TURN, EXECUTE_TURN, PLAYER_WIN, ENEMY_WIN };
    const battle_phase: BattlePhases = .PLAYER_TURN;
    
    switch (battle_phase) {
        .PLAYER_TURN => {

        },
        .EXECUTE_TURN => {

        },
        .PLAYER_WIN => {

        },
        .ENEMY_WIN => {

        }
    }

    if(battle_phase == .PLAYER_WIN) {

    }
    if(battle_phase == .ENEMY_WIN) {

    }


    std.debug.print("Just drew a background!\n", .{});
    //rl.clearBackground(rl.Color.blue);
    //DrawHUD();

    ui.DrawHUD();

    //based on the info passed in, we can set up the battle 
    //number of enemies and types are determined here
    
    //var enemies: std.ArrayList(BattleEntity) = try GetEnemies(run_info);
    //defer enemies.deinit();



    //set up battle here


}

fn GetEnemies(run_info: RunInfo) !std.ArrayList(BattleEntity) {
    _ = run_info;
    // make this actually generate real enemies later
    const allocator = std.heap.page_allocator;
    
    var enemies = std.ArrayList(BattleEntity).init(allocator);

    const e1_instructions = std.ArrayList(Move).init(allocator);

    const e1 = BattleEntity{ 
        .name = "Worker Bot",
        .speed = 10,
        .defense = 10,
        .attack = 10,
        .hp = 50,
        .instruction_count = 3,
        .instructions = e1_instructions,
        .currently_executing = false,
        .current_instruction_idx = 0,
    };

    try enemies.append(e1);

    return enemies;
}

fn DrawHUD() void {
    rl.beginDrawing();

    rl.drawRectangle(10, 490, 156, 100, rl.Color.green);
    rl.drawRectangleLines(10, 490, 156, 100, rl.Color.black);
    rl.drawText("Player", 15, 510, 20, rl.Color.white);
}

fn DrawBattle(enemies: std.ArrayList(BattleEntity)) void {
    _ = enemies;
    rl.drawRectangle(10, 90, 156, 100, rl.Color.red);
    rl.drawRectangleLines(10, 90, 156, 100, rl.Color.red);
    rl.drawText("Enemy", 15, 110, 20, rl.Color.white);
}

