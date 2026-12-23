"""
pgn_to_metta.py
---------------
Converts PGN chess game files into MeTTa tuple format for the pattern miner.

Output format:
  (Inheritance pos-000001 white-castled-kingside)
  (Inheritance pos-000001 open-d-file)
  (Inheritance pos-000001 white-knight-outpost-f5)
  (Inheritance pos-000001 white-wins)

Three sampling strategies:
  --sample full       : every position in every game
  --sample interval   : every N half-moves (default N=10)
  --sample critical   : only positions after captures, checks, pawn breaks
"""

import chess
import chess.pgn
import io
import sys
import argparse
import os
from pathlib import Path

# ─── Feature extraction ───────────────────────────────────────────────────────

PIECE_NAMES = {
    chess.PAWN:   "pawn",
    chess.KNIGHT: "knight",
    chess.BISHOP: "bishop",
    chess.ROOK:   "rook",
    chess.QUEEN:  "queen",
    chess.KING:   "king",
}

PIECE_VALUES = {
    chess.PAWN: 1, chess.KNIGHT: 3, chess.BISHOP: 3,
    chess.ROOK: 5, chess.QUEEN: 9, chess.KING: 0,
}

# Outpost squares: files c-f (2-5), ranks 5-6 for white (4-5 idx), 3-4 for black (2-3 idx)
WHITE_OUTPOST_RANKS = {4, 5}
BLACK_OUTPOST_RANKS = {2, 3}
OUTPOST_FILES      = {2, 3, 4, 5}

# Key central squares worth tagging individually
KEY_SQUARES = {
    chess.WHITE: {chess.F5, chess.E5, chess.D5, chess.C5, chess.G5},
    chess.BLACK: {chess.F4, chess.E4, chess.D4, chess.C4, chess.G4},
}


def game_phase(board: chess.Board) -> str:
    queens  = len(board.pieces(chess.QUEEN,  chess.WHITE)) + len(board.pieces(chess.QUEEN,  chess.BLACK))
    minors  = sum(len(board.pieces(pt, c)) for pt in (chess.KNIGHT, chess.BISHOP) for c in (chess.WHITE, chess.BLACK))
    rooks   = sum(len(board.pieces(chess.ROOK, c)) for c in (chess.WHITE, chess.BLACK))
    half_mv = len(board.move_stack)

    if queens == 0 or (queens <= 1 and minors + rooks <= 3):
        return "endgame"
    if half_mv < 20:
        return "opening"
    return "middlegame"


def material_balance(board: chess.Board) -> str:
    w = sum(PIECE_VALUES[pt] * len(board.pieces(pt, chess.WHITE)) for pt in PIECE_VALUES)
    b = sum(PIECE_VALUES[pt] * len(board.pieces(pt, chess.BLACK)) for pt in PIECE_VALUES)
    diff = w - b
    if   diff >  3: return "white-material-advantage"
    elif diff < -3: return "black-material-advantage"
    elif diff >  0: return "white-slight-advantage"
    elif diff <  0: return "black-slight-advantage"
    return "material-equal"


def castling_features(board: chess.Board):
    feats = []
    for color, label in ((chess.WHITE, "white"), (chess.BLACK, "black")):
        king_sq = board.king(color)
        ks_right = chess.G1 if color == chess.WHITE else chess.G8
        qs_right = chess.C1 if color == chess.WHITE else chess.C8
        start_sq = chess.E1 if color == chess.WHITE else chess.E8

        if not board.has_castling_rights(color):
            if   king_sq == ks_right: feats.append(f"{label}-castled-kingside")
            elif king_sq == qs_right: feats.append(f"{label}-castled-queenside")
            elif king_sq != start_sq: feats.append(f"{label}-king-exposed")
        else:
            if board.has_kingside_castling_rights(color):
                feats.append(f"{label}-can-castle-kingside")
            if board.has_queenside_castling_rights(color):
                feats.append(f"{label}-can-castle-queenside")
    return feats


def open_file_features(board: chess.Board):
    feats = []
    for f in range(8):
        fname = chess.FILE_NAMES[f]
        w_pawn = any(
            board.piece_at(chess.square(f, r)) == chess.Piece(chess.PAWN, chess.WHITE)
            for r in range(8)
        )
        b_pawn = any(
            board.piece_at(chess.square(f, r)) == chess.Piece(chess.PAWN, chess.BLACK)
            for r in range(8)
        )
        if   not w_pawn and not b_pawn: feats.append(f"open-{fname}-file")
        elif not w_pawn:                feats.append(f"white-half-open-{fname}-file")
        elif not b_pawn:                feats.append(f"black-half-open-{fname}-file")
    return feats


def pawn_structure_features(board: chess.Board):
    feats = []

    for color, label, forward in ((chess.WHITE, "white", 1), (chess.BLACK, "black", -1)):
        opp = not color
        pawns = board.pieces(chess.PAWN, color)

        for sq in pawns:
            f, r = chess.square_file(sq), chess.square_rank(sq)

            # Passed pawn: no opposing pawn ahead on same or adjacent files
            passed = True
            for af in range(max(0, f-1), min(8, f+2)):
                for ar in range(r + forward, 8 if forward == 1 else -1, forward):
                    if board.piece_at(chess.square(af, ar)) == chess.Piece(chess.PAWN, opp):
                        passed = False
                        break

            # Only flag advanced passed pawns (rank 5+ for white, rank 4- for black)
            if passed:
                if (color == chess.WHITE and r >= 4) or (color == chess.BLACK and r <= 3):
                    feats.append(f"{label}-advanced-passed-pawn")

            # Isolated pawn: no friendly pawn on adjacent files
            isolated = True
            for af in [f - 1, f + 1]:
                if 0 <= af < 8:
                    if any(
                        board.piece_at(chess.square(af, ar)) == chess.Piece(chess.PAWN, color)
                        for ar in range(8)
                    ):
                        isolated = False
                        break
            if isolated:
                feats.append(f"{label}-isolated-pawn")

        # Doubled pawns on any file
        for f in range(8):
            count = sum(
                1 for r in range(8)
                if board.piece_at(chess.square(f, r)) == chess.Piece(chess.PAWN, color)
            )
            if count >= 2:
                feats.append(f"{label}-doubled-pawns")
                break

    return feats


def piece_activity_features(board: chess.Board):
    feats = []

    for color, label in ((chess.WHITE, "white"), (chess.BLACK, "black")):
        opp_outpost_ranks = WHITE_OUTPOST_RANKS if color == chess.WHITE else BLACK_OUTPOST_RANKS

        # Knights on outpost squares
        for sq in board.pieces(chess.KNIGHT, color):
            f, r = chess.square_file(sq), chess.square_rank(sq)
            if r in opp_outpost_ranks and f in OUTPOST_FILES:
                feats.append(f"{label}-knight-outpost")
            if sq in KEY_SQUARES[color]:
                feats.append(f"{label}-knight-{chess.square_name(sq)}")

        # Rook on 7th rank
        seventh = 6 if color == chess.WHITE else 1
        rooks_on_7th = [sq for sq in board.pieces(chess.ROOK, color)
                        if chess.square_rank(sq) == seventh]
        if rooks_on_7th:
            feats.append(f"{label}-rook-on-7th")
        if len(rooks_on_7th) == 2:
            feats.append(f"{label}-both-rooks-7th")  # "pigs on 7th"

        # Doubled / connected rooks
        rook_sqs = list(board.pieces(chess.ROOK, color))
        if len(rook_sqs) == 2:
            r1, r2 = rook_sqs
            if chess.square_file(r1) == chess.square_file(r2):
                feats.append(f"{label}-doubled-rooks-file")
            elif chess.square_rank(r1) == chess.square_rank(r2):
                feats.append(f"{label}-connected-rooks")

        # Bishop pair
        if len(board.pieces(chess.BISHOP, color)) == 2:
            feats.append(f"{label}-bishop-pair")

        # Rook on open file
        for sq in board.pieces(chess.ROOK, color):
            f = chess.square_file(sq)
            fname = chess.FILE_NAMES[f]
            w_pawn = any(board.piece_at(chess.square(f, r)) == chess.Piece(chess.PAWN, chess.WHITE) for r in range(8))
            b_pawn = any(board.piece_at(chess.square(f, r)) == chess.Piece(chess.PAWN, chess.BLACK) for r in range(8))
            if not w_pawn and not b_pawn:
                feats.append(f"{label}-rook-open-file")
                break

    return feats


def tactical_features(board: chess.Board):
    feats = []

    # In check
    if board.is_check():
        who = "white" if board.turn == chess.WHITE else "black"
        feats.append(f"{who}-in-check")

    # Hanging pieces (attacked and undefended, excluding kings)
    for color, label in ((chess.WHITE, "white"), (chess.BLACK, "black")):
        opp = not color
        for sq in chess.SQUARES:
            pc = board.piece_at(sq)
            if pc and pc.color == color and pc.piece_type != chess.KING:
                if board.is_attacked_by(opp, sq) and not board.is_attacked_by(color, sq):
                    feats.append(f"{label}-hanging-{PIECE_NAMES[pc.piece_type]}")

    # Back rank weakness: king on back rank, last rank has no escape
    for color, label, back_rank in ((chess.WHITE, "white", 0), (chess.BLACK, "black", 7)):
        king_sq = board.king(color)
        if chess.square_rank(king_sq) == back_rank:
            # Check if king is hemmed in (no pawns above protecting)
            opp = not color
            if board.is_attacked_by(opp, king_sq):
                feats.append(f"{label}-back-rank-threat")

    return feats


def king_safety_features(board: chess.Board):
    feats = []
    for color, label in ((chess.WHITE, "white"), (chess.BLACK, "black")):
        opp = not color
        king_sq = board.king(color)
        king_file = chess.square_file(king_sq)

        # Count attackers near the king
        attacker_count = sum(
            1 for sq in chess.SQUARES
            if abs(chess.square_file(sq) - king_file) <= 2
            and abs(chess.square_rank(sq) - chess.square_rank(king_sq)) <= 2
            and board.is_attacked_by(opp, sq)
        )
        if attacker_count >= 6:
            feats.append(f"{label}-king-under-attack")
        elif attacker_count >= 3:
            feats.append(f"{label}-king-pressure")

        # Open file near king
        for df in [-1, 0, 1]:
            f = king_file + df
            if 0 <= f < 8:
                fname = chess.FILE_NAMES[f]
                w = any(board.piece_at(chess.square(f, r)) == chess.Piece(chess.PAWN, chess.WHITE) for r in range(8))
                b = any(board.piece_at(chess.square(f, r)) == chess.Piece(chess.PAWN, chess.BLACK) for r in range(8))
                if not w and not b:
                    feats.append(f"open-file-near-{label}-king")
                    break

    return feats


def extract_all_features(board: chess.Board, result: str) -> list[str]:
    feats = []

    # Outcome (always present — this is what miner correlates everything against)
    if   result == "1-0":     feats.append("white-wins")
    elif result == "0-1":     feats.append("black-wins")
    elif result == "1/2-1/2": feats.append("draw")

    feats.append(game_phase(board))
    feats.append(material_balance(board))
    feats.append("white-to-move" if board.turn == chess.WHITE else "black-to-move")

    feats += castling_features(board)
    feats += open_file_features(board)
    feats += pawn_structure_features(board)
    feats += piece_activity_features(board)
    feats += tactical_features(board)
    feats += king_safety_features(board)

    return feats


# ─── Sampling strategies ──────────────────────────────────────────────────────

def is_critical(board: chess.Board, move: chess.Move) -> bool:
    """True if this move is a capture, check, pawn break, or sacrifice."""
    if board.is_capture(move):
        return True
    board.push(move)
    is_chk = board.is_check()
    board.pop()
    if is_chk:
        return True
    # Pawn advance into 5th/6th rank
    if board.piece_at(move.from_square) and \
       board.piece_at(move.from_square).piece_type == chess.PAWN:
        rank = chess.square_rank(move.to_square)
        if rank >= 4 or rank <= 3:
            return True
    return False


def sample_positions(game: chess.pgn.Game, strategy: str, interval: int):
    """
    Yields (board_copy, move_number) tuples at sampled positions.
    strategy: 'full' | 'interval' | 'critical'
    """
    board  = game.board()
    moves  = list(game.mainline_moves())
    total  = len(moves)

    if strategy == "full":
        for i, move in enumerate(moves):
            board.push(move)
            yield board.copy(), i

    elif strategy == "interval":
        for i, move in enumerate(moves):
            board.push(move)
            if i % interval == 0 or i == total - 1:
                yield board.copy(), i

    elif strategy == "critical":
        for i, move in enumerate(moves):
            crit = is_critical(board, move)
            board.push(move)
            if crit:
                yield board.copy(), i
        # Always include final position
        if total > 0:
            yield board.copy(), total - 1


# ─── Main converter ───────────────────────────────────────────────────────────

def convert(pgn_path: str, out_path: str, strategy: str = "critical",
            interval: int = 10, max_games: int = 0):

    pos_id    = 0
    game_num  = 0
    skipped   = 0
    lines     = []

    lines.append(";; Auto-generated by pgn_to_metta.py")
    lines.append(f";; Source: {pgn_path}  |  Strategy: {strategy}")
    lines.append(f";; Format: (Inheritance <pos-id> <feature>)")
    lines.append("")

    with open(pgn_path) as f:
        pgn_text = f.read()

    pgn_io = io.StringIO(pgn_text)

    while True:
        game = chess.pgn.read_game(pgn_io)
        if game is None:
            break
        if max_games and game_num >= max_games:
            break

        result = game.headers.get("Result", "*")
        if result == "*":
            skipped += 1
            continue

        moves = list(game.mainline_moves())
        if len(moves) < 5:
            skipped += 1
            continue

        white  = game.headers.get("White", "?")
        black  = game.headers.get("Black", "?")
        event  = game.headers.get("Event", "?")
        date   = game.headers.get("Date",  "?")

        lines.append(f";; ── Game {game_num}: {white} vs {black}  [{result}]  {event} {date}")

        for board_snap, move_num in sample_positions(game, strategy, interval):
            pid   = f"pos-{pos_id:07d}"
            feats = extract_all_features(board_snap, result)

            # Deduplicate (e.g. multiple isolated pawns → one flag)
            seen  = set()
            lines.append(f";; Move {move_num+1}  FEN: {board_snap.fen()}")
            for feat in feats:
                if feat not in seen:
                    lines.append(f"(Inheritance {pid} {feat})")
                    seen.add(feat)
            lines.append("")
            pos_id += 1

        game_num += 1

    with open(out_path, "w") as f:
        f.write("\n".join(lines))

    return game_num, pos_id, skipped


# ─── CLI ──────────────────────────────────────────────────────────────────────

def main():
    parser = argparse.ArgumentParser(description="Convert PGN to MeTTa tuples for the pattern miner")
    parser.add_argument("pgn",         help="Input PGN file")
    parser.add_argument("out",         help="Output .metta file")
    parser.add_argument("--sample",    choices=["full","interval","critical"],
                        default="critical",
                        help="Sampling strategy (default: critical)")
    parser.add_argument("--interval",  type=int, default=10,
                        help="Half-moves between samples for --sample interval")
    parser.add_argument("--max-games", type=int, default=0,
                        help="Max games to process (0 = all)")
    args = parser.parse_args()

    games, positions, skipped = convert(
        args.pgn, args.out,
        strategy=args.sample,
        interval=args.interval,
        max_games=args.max_games,
    )
    print(f"Done: {games} games → {positions} positions  ({skipped} skipped)")
    print(f"Output: {args.out}")


if __name__ == "__main__":
    main()
