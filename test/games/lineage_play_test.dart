import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/app/theme/widgets/glass_card.dart';
import 'package:ar_rayaan/features/games/presentation/games_extra.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// The Lineage Challenge: the score label moves at once on an answer, and a
/// solo game can be played again from the end dialog (a race cannot).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> open(WidgetTester tester, {String? raceCode}) async {
    tester.view.physicalSize = const Size(430, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    // rootBundle I/O needs the real event loop - FakeAsync never delivers it.
    await tester.runAsync(
        () => rootBundle.loadString('assets/family/tree.json'));
    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        theme: AppTheme.dark(),
        home: LineageChallengeScreen(seed: 7, raceCode: raceCode),
      ),
    ));
    await settle(tester);
  }

  /// Lets the real-I/O asset read finish, then draws the result.
  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  Finder label(int round) => find.textContaining('ROUND $round OF');

  /// Picks the first option; returns the score the label must now show.
  Future<int> answerFirst(WidgetTester tester, int before) async {
    await tester.tap(find.byType(GlassCard).at(1));
    await tester.pump();
    final bool right = find
        .textContaining('Correct answer · your answer')
        .evaluate()
        .isNotEmpty;
    return right ? before + 1 : before;
  }

  Future<void> playToEnd(WidgetTester tester) async {
    int score = 0;
    for (int guard = 0; guard < 40; guard++) {
      score = await answerFirst(tester, score);
      // The label shows the new score before Next is pressed.
      expect(find.textContaining('SCORE $score'), findsOneWidget);
      final bool last = find.text('Finish').evaluate().isNotEmpty;
      await tester.tap(find.text(last ? 'Finish' : 'Next'));
      await tester.pump();
      if (last) return;
    }
    fail('the game never finished');
  }

  testWidgets('the score label updates as soon as an answer is picked',
      (WidgetTester tester) async {
    await open(tester);
    expect(find.textContaining('SCORE 0'), findsOneWidget);
    final int score = await answerFirst(tester, 0);
    expect(find.textContaining('SCORE $score'), findsOneWidget);
  });

  testWidgets('solo end dialog offers Play again, which restarts the rounds',
      (WidgetTester tester) async {
    await open(tester);
    await playToEnd(tester);
    expect(find.text('Journey complete'), findsWidgets);
    expect(find.text('Play again'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);

    await tester.tap(find.text('Play again'));
    await settle(tester);
    expect(find.text('Journey complete'), findsNothing);
    expect(label(1), findsOneWidget);
    expect(find.textContaining('SCORE 0'), findsOneWidget);
  });
}
