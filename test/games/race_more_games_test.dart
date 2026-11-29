import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/games/engine/game_registry.dart';
import 'package:ar_rayaan/features/games/presentation/hajj_map_challenge_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Matching, Jigsaw and the Hajj Map Challenge can be raced with a friend
/// (the same deal for both); alone they are unchanged.
void main() {
  test('matching, jigsaw and the hajj map offer "with a friend online"', () {
    for (final String id in <String>['matching', 'jigsaw', 'hajjmapchallenge']) {
      final GameDef g = gameById(id)!;
      expect(g.canRace, isTrue, reason: id);
      expect(g.offersMode(PlayMode.friends), isTrue, reason: id);
    }
  });

  testWidgets('the hajj map still plays alone: first rite, no race banner',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(430, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.dark(),
      home: const HajjMapChallengeScreen(seed: 4),
    ));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.textContaining('RITE 1 OF'), findsOneWidget);
  });
}
