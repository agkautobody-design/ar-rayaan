import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/games/presentation/games_extra.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

/// Leaving the Lineage Challenge before the family tree has loaded must not
/// throw: the load used to finish into a screen that was already gone
/// ("setState() called after dispose()").
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('leaving before the tree loads throws nothing', (tester) async {
    tester.view.physicalSize = const Size(430, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(ProviderScope(
      child: MaterialApp(
        theme: AppTheme.dark(),
        home: const LineageChallengeScreen(seed: 7),
      ),
    ));
    // Gone at once, while the asset read is still in flight.
    await tester.pumpWidget(const SizedBox.shrink());
    // Let the real-I/O asset read finish into the dead screen.
    await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 400)));
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
