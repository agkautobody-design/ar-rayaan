import 'package:ar_rayaan/features/academy/presentation/juz_amma_screen.dart';
import 'package:ar_rayaan/features/quran/domain/quran_index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the order has every surah from 78 to 114 and Al-Fatihah once', () {
    expect(kJuzAmmaOrder.toSet().length, kJuzAmmaOrder.length);
    expect(kJuzAmmaOrder.first, 1);
    for (int n = 78; n <= 114; n++) {
      expect(kJuzAmmaOrder.contains(n), isTrue, reason: 'surah $n');
    }
    expect(kJuzAmmaOrder.length, 38);
    for (final int n in kJuzAmmaOrder) {
      expect(n >= 1 && n <= kSurahIndex.length, isTrue);
    }
  });

  testWidgets('ticking a surah updates the count', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: JuzAmmaScreen())));
    await tester.pump();
    expect(find.text('0 of 38 learned'), findsOneWidget);
    await tester.tap(find.byKey(const Key('juz-amma-done-112')));
    await tester.pump();
    expect(find.text('1 of 38 learned'), findsOneWidget);
  });
}
