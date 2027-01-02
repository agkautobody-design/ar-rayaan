import 'package:ar_rayaan/features/academy/presentation/road_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('every stage has a route and a unique id', () {
    final Set<String> ids = <String>{};
    for (final RoadStage s in kRoadStages) {
      expect(ids.add(s.id), isTrue);
      expect(s.route.startsWith('/'), isTrue);
    }
    expect(kRoadStages.length, 10);
  });

  testWidgets('shows the first stage as where you are and ticks it off',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
        const ProviderScope(child: MaterialApp(home: RoadScreen())));
    await tester.pump();
    expect(find.text('YOU ARE HERE'), findsOneWidget);
    expect(find.byKey(const Key('road-done-letters')), findsOneWidget);
    await tester.tap(find.byKey(const Key('road-done-letters')));
    await tester.pump();
    expect(find.text('Done \u2713'), findsOneWidget);
    expect(find.text('YOU ARE HERE'), findsOneWidget);
  });
}
