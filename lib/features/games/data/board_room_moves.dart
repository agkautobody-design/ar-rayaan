import '../engine/board_engines.dart';

/// How Four in a Row and Checkers moves travel through an online table.
///
/// The table is the same one Shatranj and Ludo use (`game_rooms`, created as
/// a `race` table so the security rules accept it): every move is a small map
/// written under its own number (see `RoomMoves`). A Four in a Row move is the
/// column, `{c: 3}`; a Checkers move is the whole path of squares, start
/// first, `{p: [41, 34, 27]}`, so a multi-jump is one move and replays the
/// same on both boards. The sender adds `by` ('host' or 'guest').
///
/// Pure Dart, so it is unit-tested without a screen or a network.
abstract final class BoardRoomMoves {
  // ---------------------------------------------------------- Four in a Row

  /// The move for dropping a token in column [col] (0 to 6).
  static Map<String, dynamic> drop(int col) => <String, dynamic>{'c': col};

  /// The column in [m], or null when it is missing or out of range.
  static int? readDrop(Map<String, dynamic> m) {
    final int? c = _int(m['c']);
    if (c == null || c < 0 || c >= ConnectFour.cols) return null;
    return c;
  }

  /// Plays the opponent's move [m] on [g]. [me] is the player number this
  /// device plays (host 1, guest 2). Returns false when the move cannot be
  /// right: not the opponent's turn, a bad column, or a full column. A move
  /// that arrives after the game ended is ignored and counts as fine.
  static bool applyDrop(ConnectFour g, Map<String, dynamic> m, {required int me}) {
    if (g.winner != 0 || g.isFull) return true;
    if (g.turn == me) return false;
    final int? c = readDrop(m);
    if (c == null) return false;
    return g.drop(c) >= 0;
  }

  /// The result to write to the table when [g] has just ended, else null.
  static String? dropResult(ConnectFour g) {
    if (g.winner == 1) return 'Emerald wins';
    if (g.winner == 2) return 'Ruby wins';
    if (g.isFull) return 'Draw';
    return null;
  }

  // --------------------------------------------------------------- Checkers

  /// The move for playing [squares] (start first, then each landing).
  static Map<String, dynamic> path(List<int> squares) =>
      <String, dynamic>{'p': List<int>.of(squares)};

  /// The squares in [m], or null when missing, too short, or off the board.
  static List<int>? readPath(Map<String, dynamic> m) {
    final Object? raw = m['p'];
    if (raw is! List<dynamic> || raw.length < 2) return null;
    final List<int> out = <int>[];
    for (final dynamic v in raw) {
      final int? n = _int(v);
      if (n == null || n < 0 || n > 63) return null;
      out.add(n);
    }
    return out;
  }

  /// Plays the opponent's move [m] on [g]; see [applyDrop]. The engine itself
  /// refuses a path that is not one of the legal moves for the side to move.
  static bool applyPath(Draughts g, Map<String, dynamic> m, {required int me}) {
    if (g.winner != 0) return true;
    if (g.turn == me) return false;
    final List<int>? p = readPath(m);
    if (p == null) return false;
    return g.play(p);
  }

  /// The result to write to the table when [g] has just ended, else null.
  static String? pathResult(Draughts g) {
    final int w = g.winner;
    if (w == 1) return 'Ruby wins';
    if (w == 2) return 'Onyx wins';
    return null;
  }

  /// A whole number from a Firestore value (web may hand back 3.0 for 3).
  static int? _int(Object? v) {
    if (v is int) return v;
    if (v is double && v.isFinite && v == v.truncateToDouble()) return v.toInt();
    return null;
  }
}
