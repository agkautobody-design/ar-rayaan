import 'package:ar_rayaan/features/games/data/board_room_moves.dart';
import 'package:ar_rayaan/features/games/engine/board_engines.dart';
import 'package:ar_rayaan/features/games/presentation/board_games.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_rooms.dart';

String _label(int i, String what) =>
    'Row ${i ~/ 8 + 1}, column ${i % 8 + 1}, $what';

/// Four in a Row and Checkers at an online table opened from an invitation
/// link (`/games/connect4?room=CODE&side=guest`), with a fake room.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FakeRooms rooms;

  setUp(() => rooms = FakeRooms());
  tearDown(() => rooms.dispose());

  Future<void> pumpScreen(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(430, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(home: screen));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 400));
  }

  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }

  group('Four in a Row online', () {
    Widget screen(String side, {String room = 'ABC234'}) =>
        ConnectFourScreen(inviteRoom: room, inviteSide: side, rooms: rooms);

    testWidgets('the host waits at the table and can share the invite', (
      tester,
    ) async {
      await pumpScreen(tester, screen('host'));
      expect(rooms.joined, isEmpty, reason: 'the host does not join');
      expect(find.textContaining('WAITING FOR YOUR OPPONENT'), findsOneWidget);
      expect(find.byKey(const Key('online-share')), findsOneWidget);
      expect(find.text('Share the invite'), findsOneWidget);
      // Dropping a token before the friend is here does nothing.
      await tester.tap(find.bySemanticsLabel('Drop in column 4'));
      await settle(tester);
      expect(rooms.moves, isEmpty);
    });

    testWidgets('the host plays, the friend answers, turns alternate', (
      tester,
    ) async {
      await pumpScreen(tester, screen('host'));
      rooms.push();
      await settle(tester);
      expect(find.text('YOUR TURN'), findsOneWidget);
      expect(find.byKey(const Key('online-share')), findsNothing);
      expect(find.text('You are Emerald and go first.'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Drop in column 4'));
      await settle(tester);
      expect(rooms.moves['m000000'], <String, dynamic>{'c': 3, 'by': 'host'});
      expect(find.text('YOUR FRIEND IS PLAYING…'), findsOneWidget);

      // Not my turn: a second tap changes nothing and writes nothing.
      await tester.tap(find.bySemanticsLabel('Drop in column 5'));
      await settle(tester);
      expect(rooms.moves, hasLength(1));

      // The friend's answer arrives.
      rooms.opponentMoves(1, BoardRoomMoves.drop(3), 'guest');
      rooms.push();
      await settle(tester);
      expect(find.text('YOUR TURN'), findsOneWidget);

      await tester.tap(find.bySemanticsLabel('Drop in column 5'));
      await settle(tester);
      expect(rooms.moves['m000002'], <String, dynamic>{'c': 4, 'by': 'host'});
    });

    testWidgets('a guest from the link joins the table and moves second', (
      tester,
    ) async {
      await pumpScreen(tester, screen('guest'));
      expect(rooms.joined, <String>['ABC234']);
      expect(find.text('YOUR FRIEND IS PLAYING…'), findsOneWidget);
      expect(find.text('You are Ruby and go second.'), findsOneWidget);
      // The guest cannot move first.
      await tester.tap(find.bySemanticsLabel('Drop in column 2'));
      await settle(tester);
      expect(rooms.moves, isEmpty);

      rooms.opponentMoves(0, BoardRoomMoves.drop(1), 'host');
      rooms.push();
      await settle(tester);
      expect(find.text('YOUR TURN'), findsOneWidget);
      await tester.tap(find.bySemanticsLabel('Drop in column 2'));
      await settle(tester);
      expect(rooms.moves['m000001'], <String, dynamic>{'c': 1, 'by': 'guest'});
    });

    testWidgets('a winning move ends the table with its result', (
      tester,
    ) async {
      await pumpScreen(tester, screen('host'));
      rooms.push();
      await settle(tester);
      // Emerald stacks column 1, ruby column 2; the friend's moves arrive
      // between mine.
      final List<int> mine = <int>[0, 0, 0, 0];
      int seq = 0;
      for (int i = 0; i < mine.length; i++) {
        await tester.tap(find.bySemanticsLabel('Drop in column 1'));
        await settle(tester);
        seq++;
        if (i < mine.length - 1) {
          rooms.opponentMoves(seq, BoardRoomMoves.drop(1), 'guest');
          rooms.push();
          await settle(tester);
          seq++;
        }
      }
      expect(find.text('YOU WIN'), findsOneWidget);
      expect(rooms.finished, <String>['Emerald wins']);
    });

    testWidgets('a move that undelivered shows the notice and a retry', (
      tester,
    ) async {
      await pumpScreen(tester, screen('host'));
      rooms.push();
      await settle(tester);
      rooms.failSends = true;
      await tester.tap(find.bySemanticsLabel('Drop in column 4'));
      await settle(tester);
      expect(find.textContaining('HAS NOT REACHED YOUR OPPONENT'),
          findsOneWidget);
      expect(find.byKey(const Key('online-retry')), findsOneWidget);
      rooms.failSends = false;
      await tester.tap(find.byKey(const Key('online-retry')));
      await settle(tester);
      expect(rooms.moves.keys, <String>['m000000']);
      expect(find.byKey(const Key('online-retry')), findsNothing);
      expect(find.text('YOUR FRIEND IS PLAYING…'), findsOneWidget);
    });

    testWidgets('a friend who leaves is shown, the table can be left', (
      tester,
    ) async {
      await pumpScreen(tester, screen('host'));
      rooms.push();
      await settle(tester);
      rooms.push(gone: true);
      await settle(tester);
      expect(find.text('YOUR OPPONENT LEFT THE TABLE.'), findsOneWidget);
      // No move can be made at a table with nobody at it.
      await tester.tap(find.bySemanticsLabel('Drop in column 4'));
      await settle(tester);
      expect(rooms.moves, isEmpty);

      await tester.tap(find.byKey(const Key('online-leave')));
      await settle(tester);
      expect(rooms.left, isTrue);
      expect(find.text('Two players, one device'), findsOneWidget);
    });

    testWidgets('closing the screen leaves the table', (tester) async {
      await pumpScreen(tester, screen('host'));
      await tester.pumpWidget(const MaterialApp(home: SizedBox()));
      await tester.pump();
      expect(rooms.left, isTrue);
    });

    testWidgets('a table that is full or missing says so and plays nothing', (
      tester,
    ) async {
      rooms.joinAnswer = <String, dynamic>{'error': 'Room is full'};
      await pumpScreen(tester, screen('guest'));
      expect(find.text('Room is full'), findsOneWidget);
      expect(find.text('Two players, one device'), findsOneWidget);
    });

    testWidgets('a link with no valid code opens the usual choices', (
      tester,
    ) async {
      await pumpScreen(tester, screen('guest', room: '<x>'));
      expect(rooms.joined, isEmpty);
      expect(find.text('Two players, one device'), findsOneWidget);
    });
  });

  group('Checkers online', () {
    Widget screen(String side) =>
        DraughtsScreen(inviteRoom: 'XYZ789', inviteSide: side, rooms: rooms);

    testWidgets('the host waits, then moves as Ruby', (tester) async {
      await pumpScreen(tester, screen('host'));
      expect(find.textContaining('WAITING FOR YOUR OPPONENT'), findsOneWidget);
      expect(find.byKey(const Key('online-share')), findsOneWidget);
      rooms.push();
      await settle(tester);
      expect(find.text('YOUR TURN'), findsOneWidget);
      expect(find.byKey(const Key('online-you')), findsOneWidget);

      final Draughts g = Draughts();
      final List<int> mv = g.moves().first;
      await tester.tap(find.bySemanticsLabel(_label(mv.first, 'ruby man')));
      await tester.pump();
      await tester.tap(
          find.bySemanticsLabel(_label(mv[1], 'empty, you can move here')));
      await settle(tester);
      expect(rooms.moves['m000000'], <String, dynamic>{'p': mv, 'by': 'host'});
      expect(find.text('YOUR FRIEND IS PLAYING…'), findsOneWidget);
    });

    testWidgets('the friend’s move is replayed on this board', (
      tester,
    ) async {
      await pumpScreen(tester, screen('guest'));
      expect(rooms.joined, <String>['XYZ789']);
      expect(find.text('YOUR FRIEND IS PLAYING…'), findsOneWidget);

      final Draughts g = Draughts();
      final List<int> hostMove = g.moves().first;
      rooms.opponentMoves(0, BoardRoomMoves.path(hostMove), 'host');
      rooms.push();
      await settle(tester);
      expect(find.text('YOUR TURN'), findsOneWidget);
      g.play(hostMove);
      // The moved ruby man is where the friend put it.
      expect(
        find.bySemanticsLabel(_label(hostMove.last, 'ruby man')),
        findsOneWidget,
      );
      expect(find.bySemanticsLabel(_label(hostMove.first, 'empty')),
          findsOneWidget);

      // Now this device (Onyx) answers.
      final List<int> mine = g.moves().first;
      await tester.tap(find.bySemanticsLabel(_label(mine.first, 'onyx man')));
      await tester.pump();
      await tester.tap(
          find.bySemanticsLabel(_label(mine[1], 'empty, you can move here')));
      await settle(tester);
      expect(rooms.moves['m000001'], <String, dynamic>{'p': mine, 'by': 'guest'});
    });

    testWidgets('a move that is not legal puts the boards out of step', (
      tester,
    ) async {
      await pumpScreen(tester, screen('guest'));
      rooms.opponentMoves(0, BoardRoomMoves.path(<int>[0, 1]), 'host');
      rooms.push();
      await settle(tester);
      expect(find.textContaining('OUT OF STEP'), findsOneWidget);
    });

    testWidgets('a friend who leaves is shown', (tester) async {
      await pumpScreen(tester, screen('guest'));
      rooms.push();
      rooms.push(gone: true);
      await settle(tester);
      expect(find.text('YOUR OPPONENT LEFT THE TABLE.'), findsOneWidget);
      await tester.tap(find.byKey(const Key('online-leave')));
      await settle(tester);
      expect(rooms.left, isTrue);
      expect(find.text('Two players, one device'), findsOneWidget);
    });
  });
}
