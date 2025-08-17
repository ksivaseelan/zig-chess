// /dev/null/chess_wrapper.cpp
#include "chess_wrapper.h"

#include "chess.hpp"

extern "C" {

Board *board_create() {
  // new is used to allocate the C++ object
  return reinterpret_cast<Board *>(new chess::Board());
}

void board_destroy(Board *board) {
  // delete is used to free the C++ object
  delete reinterpret_cast<chess::Board *>(board);
}

int board_set_fen(Board *board, const char *fen) {
  // setFen returns a boolean, we'll convert it to int (0 for success)
  if (reinterpret_cast<chess::Board *>(board)->setFen(fen)) {
    return 0; // success
  }
  return 1; // failure
}

// NOTE: This function is not thread-safe because of the static string.
// A more robust solution might involve passing a buffer from Zig to be filled.
const char *board_get_fen(Board *board) {
  static std::string fen_str;
  fen_str = reinterpret_cast<chess::Board *>(board)->getFen();
  return fen_str.c_str();
}

void board_make_move(Board *board, const char *uci_move) {
  // The library provides a handy function to convert a UCI string to a Move
  // object
  chess::Move move =
      chess::uci::uciToMove(*reinterpret_cast<chess::Board *>(board), uci_move);
  reinterpret_cast<chess::Board *>(board)->makeMove(move);
}

int is_game_over(Board *board) {
  // isGameOver returns a pair, we check the GameResult part
  auto result = reinterpret_cast<chess::Board *>(board)->isGameOver();
  return result.second != chess::GameResult::NONE;
}

// Returns 0 for white, 1 for black
int board_get_side_to_move(Board *board) {
  auto cpp_board = reinterpret_cast<chess::Board *>(board);
  return cpp_board->sideToMove() == chess::Color::WHITE ? 0 : 1;
}

// Returns 1 if the side to move is in check, 0 otherwise
int board_is_in_check(Board *board) {
  auto cpp_board = reinterpret_cast<chess::Board *>(board);
  return cpp_board->inCheck() ? 1 : 0;
}
}
