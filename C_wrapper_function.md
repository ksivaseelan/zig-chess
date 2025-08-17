## Current C wrapper functions

Board lifecycle: board_create() and board_destroy()

Current position management: board_set_fen(), board_get_fen()

Moves: board_make_move()

Game state: is_game_over()

## C++ chess-library core functionality

- Chess primitives: Color, square, etc.
- Move: support all move types
- Bitboard: efficient 64-bit chess operations
- Movelist: container for storing legalmoves

## Functions that could be useful

```c++
// Position query
int board_get_side_to_move(Board* board);
int board_is_in_check(Board* board);

// Move generation
void board_get_legal_moves(Board* board, MoveList* movelist);
int board_get_move_count(Board\* board);

// Move conversion
char* board_move_to_uci(Board* board, const Move* move);
char* board_move_to_san(Board* board, const Move* move);

// Board state
int board_get_en_passant_square(Board* board);
int board_get_castling_rights(Board* board);
int board_get_half_move_clock(Board* board);
int board_get_full_move_number(Board* board);

// Game result
int board_get_game_result(Board* board);
const char* board_get_game_result_reason(Board\* board);
```
