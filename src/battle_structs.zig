const std = @import("std");

pub const BattleEntity = struct {
    name: []const u8,
    hp: u32,
    attack: u32,
    defense: u32,
    speed: u32,
    instruction_count: u32,
    instructions: std.ArrayList(Move),
    currently_executing: bool,
    current_instruction_idx: usize,
};

pub const Stat = enum(u8) {
    Health,
    Attack,
    SpecialAttack,
    Defense,
    SpecialDefense,
    Speed,
};

pub const Move = struct {
    name: []const u8,
    stat: Stat,
    value: i16,
};

pub const Action = struct {
    actor: *BattleEntity,
    target: *BattleEntity,
    move: *Move,
};
