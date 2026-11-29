import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/games/presentation/order_play_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The ordering games can be played by touch alone: tap a card, then tap the
/// place it should go. No tiny arrows or grip needed.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('tap a card, then tap another: the card moves there',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(430, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[sharedPreferencesProvider.overrideWithValue(prefs)],
        child: MaterialApp(
          theme: AppTheme.dark(),
          home: const OrderPlayScreen(gameId: 'seerah-timeline', seed: 3),
        ),
      ),
    );
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pump(const Duration(milliseconds: 200));

    final Finder cards = find.byType(ReorderableDelayedDragStartListener);
    expect(cards, findsAtLeastNWidgets(3));
    String firstText(int i) => (find
            .descendant(of: cards.at(i), matching: find.byType(Text))
            .evaluate()
            .map((Element e) => (e.widget as Text).data ?? '')
            .firstWhere((String t) => t.length > 3))
        .toString();

    final String a = firstText(0), b = firstText(1);
    expect(find.textContaining('Tap a card, then tap where it goes'),
        findsOneWidget);
    await tester.tap(cards.at(0));
    await tester.pump();
    await tester.tap(cards.at(1));
    await tester.pump(const Duration(milliseconds: 400));
    expect(firstText(0), b, reason: 'the second card is now first');
    expect(firstText(1), a, reason: 'the picked card moved to the second place');
  });
}
