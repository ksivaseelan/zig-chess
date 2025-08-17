// /dev/null/main.zig
const std = @import("std");

// Import the C header using @cImport
const c = @cImport({
    @cInclude("chess_wrapper.h");
});

pub fn main() !void {
    const stdout = std.io.getStdOut().writer();

    // Create a new board using our wrapper function
    const board = c.board_create();
    // Ensure the board is destroyed when main exits
    defer c.board_destroy(board);

    // Get the FEN string and print it
    var fen = c.board_get_fen(board);
    try stdout.print("Initial FEN: {s}\n", .{fen});

    // Make a move
    c.board_make_move(board, "e2e4");

    // Get and print the new FEN
    fen = c.board_get_fen(board);
    try stdout.print("FEN after e2e4: {s}\n", .{fen});

    // Check if the game is over
    const game_over = c.is_game_over(board);
    try stdout.print("Is game over? {}\n", .{game_over != 0});
}
