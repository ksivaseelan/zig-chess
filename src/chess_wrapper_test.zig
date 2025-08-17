const std = @import("std");
const testing = std.testing;
const c = @cImport({
    @cInclude("chess_wrapper.h");
});

test "board lifecycle" {
    const board = c.board_create();
    defer c.board_destroy(board);
    try testing.expect(board != null);
}

test "initial FEN position" {
    const board = c.board_create();
    defer c.board_destroy(board);

    const initial_fen = c.board_get_fen(board);
    //Convert C string to Zig string slice
    const fen_slice = std.mem.span(initial_fen);
    // Standard chess starting position FEN
    try testing.expectEqualStrings("rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1", fen_slice);
}

test "make valid move" {
    const board = c.board_create();
    defer c.board_destroy(board);

    c.board_make_move(board, "e2e4");
    const fen_after_move = c.board_get_fen(board);
    //Convert C string to Zig string slice
    const fen_slice = std.mem.span(fen_after_move);
    // FEN after 1.e4
    try testing.expectEqualStrings("rnbqkbnr/pppppppp/8/8/4P3/8/PPPP1PPP/RNBQKBNR b KQkq - 0 1", fen_slice);
}

test "game state" {
    const board = c.board_create();
    defer c.board_destroy(board);

    try testing.expectEqual(false, c.is_game_over(board) != 0);
    try testing.expectEqual(false, c.board_is_in_check(board) != 0);
    try testing.expectEqual(@as(c_int, 0), c.board_get_side_to_move(board)); // 0 for white
}

test "position in check" {
    const board = c.board_create();
    defer c.board_destroy(board);

    //Scholars Mate poisition
    _ = c.board_set_fen(board, "r1bqkb1r/pppp1Qpp/2n2n2/4p3/2B1P3/8/PPPP1PPP/RNB1K1NR b KQkq - 0 4");
    try testing.expectEqual(true, c.board_is_in_check(board) != 0);
}
