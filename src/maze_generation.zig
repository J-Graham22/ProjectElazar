const std = @import("std");
const List = @import("std").ArrayList;

const Sides = struct {
    top: bool,
    left: bool,
    bottom: bool,
    right: bool,
};

const Cell = struct {
    x: i32,
    y: i32,
    walls: Sides,
    path: Sides,
    visited: bool,
    solution: bool,

    pub fn init(x: i32, y: i32) Cell {
        return Cell{
            .x = x,
            .y = y,
            .walls = Sides{ .top = true, .right = true, .left = true, .bottom = true },
            .path = Sides{ .top = false, .right = false, .left = false, .bottom = false },
            .visited = false,
            .solution = false 
        };
    }
};

const DungeonFloor = struct {
    width: u32,
    height: u32,
    cells: List(Cell),

    pub fn init(width: u32, height: u32) DungeonFloor {
        var dungeon_floor: DungeonFloor = DungeonFloor{};

        const allocator = std.heap.page_allocator;

        dungeon_floor.cells = List((Cell).init(allocator) catch {

        };

        var i: u32 = 0;
        while(i < width) : (i += 1) {
            var j: u32 = 0;
            while(j < height) : (j += 1) {
                dungeon_floor.cells.append(Cell.init(i, j));
            }
        }

        return dungeon_floor;
    }

    pub fn generateMaze(self: *DungeonFloor) void {
        var prng = std.Random.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
            try std.posix.getrandom(std.mem.asBytes(&seed));
            break :blk seed;
        });
        const rand = prng.random();

        //generate random starting point
        const starting_cell_x = rand.intRangeAtMost(i32, 0, @intCast(self.width));
        const starting_cell_y = rand.intRangeAtMost(i32, 0, @intCast(self.height));

        var starting_cell: ?*Cell = self.getCellAtPosition(starting_cell_x, starting_cell_y);
        starting_cell.?.visited = true;
    }

    pub fn getCellAtPosition(self: *DungeonFloor, x: i32, y: i32) ?*Cell {
        for(self.cells) |cell| {
            if(cell.x == x and cell.y == x) return &cell;
        }
        return null;
    }
};
