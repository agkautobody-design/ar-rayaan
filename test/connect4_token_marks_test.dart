import 'package:ar_rayaan/features/games/engine/board_engines.dart';
import 'package:ar_rayaan/features/games/ui/connect4_board.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('each Four in a Row token carries a non-colour mark',
      (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(420, 800));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final ConnectFour g = ConnectFour();
    g.drop(0); // emerald
    g.drop(1); // ruby
    g.drop(2); // emerald
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(child: Connect4Board(game: g, onDrop: (_) {})),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const ValueKey<String>('c4-mark-1')), findsNWidgets(2));
    expect(find.byKey(const ValueKey<String>('c4-mark-2')), findsOneWidget);
  });
}
