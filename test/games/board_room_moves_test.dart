import 'package:ar_rayaan/features/games/data/board_room_moves.dart';
import 'package:ar_rayaan/features/games/data/room_moves.dart';
import 'package:ar_rayaan/features/games/engine/board_engines.dart';
import 'package:flutter_test/flutter_test.dart';

/// How Four in a Row and Checkers moves are written to, and read back from,
/// an online table, and who may move when.
void main() {
  group('Four in a Row moves', () {
    test('a drop is the column, and reads back', () {
      expect(BoardRoomMoves.drop(3), <String, dynamic>{'c': 3});
      for (int c = 0; c < ConnectFour.cols; c++) {
        expect(BoardRoomMoves.readDrop(BoardRoomMoves.drop(c)), c);
      }
    });

    test('a column from the server may arrive as a double', () {
      expect(BoardRoomMoves.readDrop(<String, dynamic>{'c': 4.0}), 4);
    });

    test('anything that is not a column on the board is refused', () {
      for (final Object? bad in <Object?>[-1, 7, 2.5, '3', null, true]) {
        expect(BoardRoomMoves.readDrop(<String, dynamic>{'c': bad}), isNull,
            reason: '$bad');
      }
      expect(BoardRoomMoves.readDrop(<String, dynamic>{}), isNull);
    });

    test('the numbered log carries a drop through RoomMoves unchanged', () {
      final Map<String, dynamic> moves = <String, dynamic>{
        RoomMoves.keyOf(0): <String, dynamic>{...BoardRoomMoves.drop(2), 'by': 'host'},
        RoomMoves.keyOf(1): <String, dynamic>{...BoardRoomMoves.drop(2), 'by': 'guest'},
      };
      final RoomMoves log = RoomMoves(mySide: 'guest');
      final List<Map<String, dynamic>> fresh = log.incoming(moves);
      // Only the host's move is the guest's to play; the same column twice
      // is two moves, not one.
      expect(fresh, hasLength(1));
      expect(BoardRoomMoves.readDrop(fresh.single), 2);
    });

    test('the opponent plays on my board only on their turn', () {
      final ConnectFour g = ConnectFour();
      // I am player 2 (guest): it is player 1's turn, so their move fits.
      expect(BoardRoomMoves.applyDrop(g, BoardRoomMoves.drop(3), me: 2), isTrue);
      expect(g.at(5, 3), 1);
      // Now it is my turn: a move from the opponent cannot be right.
      expect(BoardRoomMoves.applyDrop(g, BoardRoomMoves.drop(3), me: 2), isFalse);
      expect(g.at(4, 3), 0);
      expect(g.turn, 2);
    });

    test('a bad column or a full column is refused, the board is untouched', () {
      final ConnectFour g = ConnectFour();
      expect(BoardRoomMoves.applyDrop(g, <String, dynamic>{'c': 9}, me: 2), isFalse);
      expect(g.cells.every((int v) => v == 0), isTrue);
      expect(g.turn, 1);
      // Fill column 0 (six tokens), then a seventh into it.
      final ConnectFour h = ConnectFour();
      for (int i = 0; i < 6; i++) {
        h.drop(0);
      }
      // After six drops it is player 1's turn again; the guest (2) applies it.
      expect(BoardRoomMoves.applyDrop(h, BoardRoomMoves.drop(0), me: 2), isFalse);
    });

    test('a move after the game ended is ignored, not an error', () {
      final ConnectFour g = ConnectFour();
      for (final int c in <int>[0, 1, 0, 1, 0, 1, 0]) {
        g.drop(c);
      }
      expect(g.winner, 1);
      expect(BoardRoomMoves.applyDrop(g, BoardRoomMoves.drop(5), me: 2), isTrue);
      expect(g.at(5, 5), 0);
    });

    test('results are written for a win and a draw only', () {
      final ConnectFour g = ConnectFour();
      expect(BoardRoomMoves.dropResult(g), isNull);
      for (final int c in <int>[0, 1, 0, 1, 0, 1, 0]) {
        g.drop(c);
      }
      expect(BoardRoomMoves.dropResult(g), 'Emerald wins');
      // Ruby (player 2) stacks column 1 while emerald is spread out.
      final ConnectFour ruby = ConnectFour();
      for (final int c in <int>[0, 1, 0, 1, 0, 1, 2, 1]) {
        ruby.drop(c);
      }
      expect(BoardRoomMoves.dropResult(ruby), 'Ruby wins');
    });

    test('two boards stay equal when one side replays the other', () {
      final ConnectFour host = ConnectFour();
      final ConnectFour guest = ConnectFour();
      const List<int> cols = <int>[3, 3, 4, 2, 5, 1, 0, 0];
      for (int i = 0; i < cols.length; i++) {
        final bool hostMoves = i.isEven;
        final ConnectFour mover = hostMoves ? host : guest;
        final ConnectFour watcher = hostMoves ? guest : host;
        expect(mover.drop(cols[i]), greaterThanOrEqualTo(0));
        final Map<String, dynamic> wire = <String, dynamic>{
          ...BoardRoomMoves.drop(cols[i]),
          'by': hostMoves ? 'host' : 'guest',
        };
        expect(
          BoardRoomMoves.applyDrop(watcher, wire, me: hostMoves ? 2 : 1),
          isTrue,
        );
      }
      expect(host.cells, guest.cells);
      expect(host.turn, guest.turn);
    });
  });

  group('Checkers moves', () {
    test('a move is the whole path and reads back', () {
      expect(BoardRoomMoves.path(<int>[41, 34]), <String, dynamic>{
        'p': <int>[41, 34],
      });
      expect(
        BoardRoomMoves.readPath(BoardRoomMoves.path(<int>[41, 34, 27])),
        <int>[41, 34, 27],
      );
    });

    test('the path written is a copy, not the engine list', () {
      final List<int> squares = <int>[41, 34];
      final Map<String, dynamic> m = BoardRoomMoves.path(squares);
      squares.add(27);
      expect(BoardRoomMoves.readPath(m), <int>[41, 34]);
    });

    test('doubles from the server read as squares', () {
      expect(
        BoardRoomMoves.readPath(<String, dynamic>{
          'p': <dynamic>[41.0, 34.0],
        }),
        <int>[41, 34],
      );
    });

    test('a path that is short, off the board or not numbers is refused', () {
      for (final Object? bad in <Object?>[
        null,
        'x',
        <int>[],
        <int>[41],
        <int>[41, 64],
        <int>[-1, 3],
        <Object>[41, 'a'],
        <Object>[41, 2.5],
      ]) {
        expect(BoardRoomMoves.readPath(<String, dynamic>{'p': bad}), isNull,
            reason: '$bad');
      }
      expect(BoardRoomMoves.readPath(<String, dynamic>{}), isNull);
    });

    test('the opponent plays only a legal move, only on their turn', () {
      final Draughts g = Draughts();
      final List<int> first = g.moves().first;
      // I am Onyx (guest, 2): Ruby is to move.
      expect(
        BoardRoomMoves.applyPath(g, BoardRoomMoves.path(first), me: 2),
        isTrue,
      );
      expect(g.turn, 2);
      // My turn now: a move from the opponent is out of turn.
      final List<int> mine = g.moves().first;
      expect(
        BoardRoomMoves.applyPath(g, BoardRoomMoves.path(mine), me: 2),
        isFalse,
      );
      expect(g.turn, 2);
    });

    test('an illegal path leaves the board and the turn alone', () {
      final Draughts g = Draughts();
      final List<int> before = List<int>.of(g.board);
      expect(
        BoardRoomMoves.applyPath(g, BoardRoomMoves.path(<int>[0, 1]), me: 2),
        isFalse,
      );
      expect(
        BoardRoomMoves.applyPath(g, <String, dynamic>{'p': 'nope'}, me: 2),
        isFalse,
      );
      expect(g.board, before);
      expect(g.turn, 1);
    });

    test('a multi-jump replays as one move on the other board', () {
      // A ruby man on 56 (row 7, column 0) jumps the onyx man on 49, lands
      // on 42, and jumps the one on 33 to land on 24: two captures, one move.
      List<int> empty() => List<int>.filled(64, 0);
      List<int> boardWith() => empty()
        ..[56] = 1
        ..[49] = 2
        ..[33] = 2
        ..[7] = 2;
      final Draughts host = Draughts.of(boardWith());
      final Draughts guest = Draughts.of(boardWith());
      final List<List<int>> jumps = host.moves();
      expect(jumps, isNotEmpty);
      final List<int> longest =
          jumps.reduce((List<int> a, List<int> b) => a.length >= b.length ? a : b);
      expect(longest.length, 3, reason: 'two jumps in one move');
      expect(host.play(longest), isTrue);
      expect(
        BoardRoomMoves.applyPath(guest, BoardRoomMoves.path(longest), me: 2),
        isTrue,
      );
      expect(guest.board, host.board);
      expect(guest.turn, host.turn);
      expect(guest.count(2), 1);
    });

    test('results are written when a side has won', () {
      final Draughts g = Draughts();
      expect(BoardRoomMoves.pathResult(g), isNull);
      // Ruby to move with an onyx man in reach and nothing else left for
      // onyx: after the capture onyx has no piece and ruby has won.
      final List<int> b = List<int>.filled(64, 0)
        ..[41] = 1
        ..[34] = 2;
      final Draughts end = Draughts.of(b);
      expect(end.play(end.moves().single), isTrue);
      expect(BoardRoomMoves.pathResult(end), 'Ruby wins');
      final List<int> c = List<int>.filled(64, 0)
        ..[18] = 2
        ..[27] = 1;
      final Draughts endOnyx = Draughts.of(c, turn: 2);
      expect(endOnyx.play(endOnyx.moves().single), isTrue);
      expect(BoardRoomMoves.pathResult(endOnyx), 'Onyx wins');
    });
  });
}
