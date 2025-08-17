// /dev/null/che ss_wrapper.h
#ifdef __cplusplus
extern "C" {
#endif

// Opaque pointer to the C++ Board object.
// Zig will see this as an opaque pointer.
typedef struct Board Board;
typedef struct Piece Piece;

// Functions
// Board lifecycle
Board *board_create();
void board_destroy(Board *board);
// Current board position
int board_set_fen(Board *board, const char *fen);
const char *board_get_fen(Board *board);
// Moves
void board_make_move(Board *board, const char *uci_move);
// Game state
int is_game_over(Board *board);
int board_get_side_to_move(Board *board);
int board_is_in_check(Board *board);

#ifdef __cplusplus
}
#endif
