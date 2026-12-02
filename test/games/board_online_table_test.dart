import 'package:ar_rayaan/features/games/data/board_room_moves.dart';
import 'package:ar_rayaan/features/games/engine/board_engines.dart';
import 'package:ar_rayaan/features/games/presentation/board_online_table.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_rooms.dart';

/// The seat at an online Four in a Row table, with a fake room in place of
/// the server: numbered moves, turn order, retries, and a friend who leaves.
void main() {
  late FakeRooms rooms;
  late ConnectFour board;
  late int changes;
  late int applied;

  setUp(() {
    rooms = FakeRooms();
    board = ConnectFour();
    changes = 0;
    applied = 0;
  });

  tearDown(() => rooms.dispose());

  BoardOnlineTable seat(String side) {
    final int me = side == 'host' ? 1 : 2;
    final BoardOnlineTable t = BoardOnlineTable(
      rooms: rooms,
      code: 'ABC234',
      side: side,
      apply: (Map<String, dynamic> m) {
        applied++;
        return BoardRoomMoves.applyDrop(board, m, me: me);
      },
      onChange: () => changes++,
    );
    t.listen();
    return t;
  }

  group('joining', () {
    test('the host waits, then plays when the guest has joined', () {
      final BoardOnlineTable t = seat('host');
      expect(t.me, 1);
      expect(t.joined, isFalse);
      expect(t.canPlay, isFalse);
      expect(t.note, contains('waiting for your opponent'));
      rooms.status = 'waiting';
      rooms.push();
      expect(t.joined, isFalse);
      rooms.status = 'playing';
      rooms.push();
      expect(t.joined, isTrue);
      expect(t.canPlay, isTrue);
      expect(t.note, isEmpty);
      expect(changes, greaterThan(0));
    });

    test('a guest sits down at once, as player 2', () {
      final BoardOnlineTable t = seat('guest');
      expect(t.me, 2);
      expect(t.joined, isTrue);
      expect(t.canPlay, isTrue);
      expect(t.note, isEmpty);
    });
  });

  group('moves', () {
    test('each move is written under its own number, tagged with the seat',
        () async {
      final BoardOnlineTable t = seat('host');
      rooms.push();
      expect(await t.sendMove(BoardRoomMoves.drop(3)), isTrue);
      expect(rooms.moves['m000000'], <String, dynamic>{'c': 3, 'by': 'host'});
      expect(await t.sendMove(BoardRoomMoves.drop(3)), isTrue,
          reason: 'the same column again is a new move, not a repeat');
      expect(rooms.moves['m000001'], <String, dynamic>{'c': 3, 'by': 'host'});
      expect(rooms.moves, hasLength(2));
    });

    test('the final move is followed by the result', () async {
      final BoardOnlineTable t = seat('host');
      await t.sendMove(BoardRoomMoves.drop(0), result: 'Emerald wins');
      expect(rooms.moves, hasLength(1));
      expect(rooms.finished, <String>['Emerald wins']);
    });

    test('my own moves coming back are not played twice', () async {
      final BoardOnlineTable t = seat('host');
      board.drop(3); // played locally, as the screen does
      await t.sendMove(BoardRoomMoves.drop(3));
      rooms.push();
      expect(applied, 0);
      expect(board.at(5, 3), 1);
      expect(board.at(4, 3), 0);
    });

    test('the friend’s moves are played in order, once', () {
      final BoardOnlineTable t = seat('host');
      board.drop(3); // my move 0 (already on my board)
      rooms.opponentMoves(0, BoardRoomMoves.drop(3), 'host');
      rooms.opponentMoves(1, BoardRoomMoves.drop(2), 'guest');
      rooms.push();
      expect(applied, 1);
      expect(board.at(5, 2), 2);
      rooms.push(); // the same snapshot again
      expect(applied, 1);
      expect(t.outOfStep, isFalse);
    });

    test('a move that has not arrived yet holds the later ones back', () {
      final List<int> seen = <int>[];
      final BoardOnlineTable t = BoardOnlineTable(
        rooms: rooms,
        code: 'ABC234',
        side: 'guest',
        apply: (Map<String, dynamic> m) {
          seen.add(m['c'] as int);
          return true;
        },
        onChange: () {},
      )..listen();
      rooms.opponentMoves(1, BoardRoomMoves.drop(4), 'host');
      rooms.opponentMoves(2, BoardRoomMoves.drop(5), 'host');
      rooms.push();
      expect(seen, isEmpty, reason: 'move 0 is still missing');
      rooms.opponentMoves(0, BoardRoomMoves.drop(1), 'host');
      rooms.push();
      expect(seen, <int>[1, 4, 5]);
      rooms.push();
      expect(seen, <int>[1, 4, 5], reason: 'nothing is played twice');
      expect(t.outOfStep, isFalse);
    });
  });

  group('turn order', () {
    test('a move from the friend on my turn puts the boards out of step', () {
      final BoardOnlineTable t = seat('host');
      // Host to move, and the "guest" has written a move first.
      rooms.opponentMoves(0, BoardRoomMoves.drop(3), 'guest');
      rooms.push();
      expect(t.outOfStep, isTrue);
      expect(t.canPlay, isFalse);
      expect(t.note, contains('out of step'));
      expect(board.cells.every((int v) => v == 0), isTrue);
    });

    test('a column that does not exist is refused the same way', () {
      final BoardOnlineTable t = seat('guest');
      rooms.opponentMoves(0, <String, dynamic>{'c': 12}, 'host');
      rooms.push();
      expect(t.outOfStep, isTrue);
      expect(board.cells.every((int v) => v == 0), isTrue);
    });
  });

  group('a connection that fails', () {
    test('an undelivered move stays queued and goes out on retry', () async {
      final BoardOnlineTable t = seat('host');
      rooms.push();
      rooms.failSends = true;
      expect(await t.sendMove(BoardRoomMoves.drop(3)), isFalse);
      expect(t.sendFailed, isTrue);
      expect(t.hasUnsent, isTrue);
      expect(t.note, contains('has not reached your opponent'));
      expect(rooms.moves, isEmpty);
      rooms.failSends = false;
      expect(await t.retry(), isTrue);
      expect(t.sendFailed, isFalse);
      expect(t.hasUnsent, isFalse);
      expect(rooms.moves.keys, <String>['m000000']);
      expect(t.note, isEmpty);
    });

    test('a later move waits behind the one that failed, in order', () async {
      final BoardOnlineTable t = seat('host');
      rooms.failSends = true;
      await t.sendMove(BoardRoomMoves.drop(3));
      await t.sendMove(BoardRoomMoves.drop(4));
      rooms.failSends = false;
      await t.retry();
      expect(rooms.moves.keys.toList()..sort(), <String>['m000000', 'm000001']);
      expect((rooms.moves['m000000'] as Map<String, dynamic>)['c'], 3);
      expect((rooms.moves['m000001'] as Map<String, dynamic>)['c'], 4);
    });

    test('the result is not written before the last move is delivered',
        () async {
      final BoardOnlineTable t = seat('host');
      rooms.failSends = true;
      await t.sendMove(BoardRoomMoves.drop(3), result: 'Emerald wins');
      expect(rooms.finished, isEmpty);
      rooms.failSends = false;
      await t.retry();
      expect(rooms.finished, <String>['Emerald wins']);
    });

    test('coming back online sends what was waiting', () async {
      final BoardOnlineTable t = seat('host');
      rooms.failSends = true;
      await t.sendMove(BoardRoomMoves.drop(3));
      rooms.failSends = false;
      rooms.push(); // the listener is back: a snapshot arrives
      await Future<void>.delayed(Duration.zero);
      expect(rooms.moves.keys, <String>['m000000']);
      expect(t.hasUnsent, isFalse);
    });
  });

  group('leaving', () {
    test('a table that vanishes after it was seen means the friend left', () {
      final BoardOnlineTable t = seat('host');
      rooms.push();
      rooms.push(gone: true);
      expect(t.opponentLeft, isTrue);
      expect(t.canPlay, isFalse);
      expect(t.note, 'Your opponent left the table.');
    });

    test('a table not seen yet is not mistaken for a friend who left', () {
      final BoardOnlineTable t = seat('guest');
      rooms.push(gone: true);
      expect(t.opponentLeft, isFalse);
      expect(t.canPlay, isTrue);
    });

    test('a table marked left means the same', () {
      final BoardOnlineTable t = seat('guest');
      rooms.status = 'left';
      rooms.push();
      expect(t.opponentLeft, isTrue);
    });

    test('leaving deletes the table and stops listening', () async {
      final BoardOnlineTable t = seat('host');
      final int before = changes;
      await t.leave();
      expect(rooms.left, isTrue);
      rooms.push(gone: true);
      rooms.opponentMoves(0, BoardRoomMoves.drop(3), 'guest');
      rooms.push();
      expect(changes, before);
      expect(applied, 0);
      expect(t.opponentLeft, isFalse);
    });

    test('closing the screen leaves the table', () async {
      final BoardOnlineTable t = seat('guest');
      t.dispose();
      await Future<void>.delayed(Duration.zero);
      expect(rooms.left, isTrue);
    });

    test('leaving drops moves that were never delivered', () async {
      final BoardOnlineTable t = seat('host');
      rooms.failSends = true;
      await t.sendMove(BoardRoomMoves.drop(3));
      expect(t.hasUnsent, isTrue);
      await t.leave();
      expect(t.hasUnsent, isFalse);
    });
  });
}
