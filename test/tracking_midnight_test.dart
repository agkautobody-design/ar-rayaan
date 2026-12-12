import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/tracking/application/tracking_providers.dart';
import 'package:ar_rayaan/features/tracking/domain/tracking_math.dart';
import 'package:ar_rayaan/features/tracking/presentation/gentle_nudge.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// My log and its Home card must roll over to the new day by themselves when
/// the app has been left open past midnight.
void main() {
  late DateTime now;

  Future<ProviderScope> scope(Widget child, Map<String, Object> prefs) async {
    SharedPreferences.setMockInitialValues(prefs);
    final SharedPreferences p = await SharedPreferences.getInstance();
    return ProviderScope(
      key: UniqueKey(),
      overrides: <Override>[
        sharedPreferencesProvider.overrideWithValue(p),
        trackingClockProvider.overrideWithValue(() => now),
      ],
      child: MaterialApp(theme: AppTheme.dark(), home: Scaffold(body: child)),
    );
  }

  testWidgets('today moves on at midnight and the view follows', (
    WidgetTester tester,
  ) async {
    now = DateTime(2026, 10, 21, 23, 59, 30);
    final Widget app = await scope(
      Consumer(
        builder: (BuildContext context, WidgetRef ref, Widget? _) {
          final DateTime t = ref.watch(trackingTodayProvider);
          final DateTime v = ref.watch(trackingViewProvider(TrackingTrack.all)).today;
          return Text('today ${TrackingMath.stamp(t)} view ${TrackingMath.stamp(v)}');
        },
      ),
      <String, Object>{},
    );
    await tester.pumpWidget(app);
    expect(find.text('today 2026-10-21 view 2026-10-21'), findsOneWidget);

    // Still the same night after ten seconds.
    now = DateTime(2026, 10, 21, 23, 59, 40);
    await tester.pump(const Duration(seconds: 10));
    expect(find.text('today 2026-10-21 view 2026-10-21'), findsOneWidget);

    // Past midnight: the timer fires and the screen shows the new day.
    now = DateTime(2026, 10, 22, 0, 0, 5);
    await tester.pump(const Duration(seconds: 30));
    await tester.pump();
    expect(find.text('today 2026-10-22 view 2026-10-22'), findsOneWidget);
  });

  testWidgets('"Not now" hides the nudge for today only', (
    WidgetTester tester,
  ) async {
    now = DateTime(2026, 10, 21, 23, 59, 30);
    final Widget app = await scope(
      const GentleNudge(text: 'A small step today?'),
      <String, Object>{GentleNudge.dismissedKey: '2026-10-21'},
    );
    await tester.pumpWidget(app);
    expect(find.text('A small step today?'), findsNothing);

    now = DateTime(2026, 10, 22, 0, 0, 5);
    await tester.pump(const Duration(seconds: 40));
    await tester.pump();
    expect(find.text('A small step today?'), findsOneWidget);
  });

  testWidgets('the nudge fits a 375 wide phone with large text', (
    WidgetTester tester,
  ) async {
    now = DateTime(2026, 10, 21, 12);
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final Widget app = await scope(
      const GentleNudge(text: 'A small step today, whenever you like?'),
      <String, Object>{'ar.elder.mode': true},
    );
    await tester.pumpWidget(app);
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('log-nudge-dismiss')), findsOneWidget);
  });
}
