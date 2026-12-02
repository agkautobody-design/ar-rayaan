import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/academy/domain/academy_entry.dart';
import 'package:ar_rayaan/features/academy/domain/learner_path.dart';
import 'package:ar_rayaan/features/academy/presentation/academy_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Academy home: one chooser, and the page holds up in RTL at 2.0x text.
Future<Widget> _wrap({
  required TextDirection dir,
  required double scale,
}) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return ProviderScope(
    overrides: <Override>[sharedPreferencesProvider.overrideWithValue(prefs)],
    child: MaterialApp(
      theme: AppTheme.dark(),
      builder: (BuildContext context, Widget? child) => Directionality(
        textDirection: dir,
        child: MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(scale)),
          child: child!,
        ),
      ),
      home: const AcademyHomeScreen(),
    ),
  );
}

void _phone(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

Future<void> _reveal(WidgetTester tester, Finder f) async {
  await tester.scrollUntilVisible(f, 200,
      scrollable: find.byType(Scrollable).first);
  await tester.pumpAndSettle();
}

void main() {
  group('door and level', () {
    test('first-timer doors imply the Brand new level; returning asks', () {
      expect(AcademyDoor.newToIslam.level, LearnerLevel.fresh);
      expect(AcademyDoor.myChild.level, LearnerLevel.fresh);
      expect(AcademyDoor.returning.level, isNull);
    });
  });

  group('one chooser', () {
    testWidgets('first visit shows the doors and not the level card',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      _phone(tester);
      await tester.pumpWidget(
          await _wrap(dir: TextDirection.ltr, scale: 1.0));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('door-new')), findsOneWidget);
      expect(find.byKey(const Key('door-child')), findsOneWidget);
      expect(find.byKey(const Key('door-returning')), findsOneWidget);
      expect(find.byKey(const Key('start-here-card')), findsNothing);
      expect(find.text('WHERE ARE YOU?', skipOffstage: false), findsNothing);
    });

    testWidgets("'I'm coming back' stores the door, then asks the level once",
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      _phone(tester);
      await tester.pumpWidget(
          await _wrap(dir: TextDirection.ltr, scale: 1.0));
      await tester.pumpAndSettle();
      await _reveal(tester, find.byKey(const Key('door-returning')));
      await tester.tap(find.byKey(const Key('door-returning')));
      await tester.pumpAndSettle();
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(kDoorPref), 'returning');
      expect(find.byKey(const Key('door-new')), findsNothing);
      await _reveal(tester, find.byKey(const Key('level-basics')));
      expect(find.byKey(const Key('start-here-card')), findsOneWidget);
      await tester.tap(find.byKey(const Key('level-basics')));
      await tester.pumpAndSettle();
      expect(prefs.getString(kLearnerLevelPref), 'basics');
    });
  });

  group('RTL and large text', () {
    for (final TextDirection dir in TextDirection.values) {
      testWidgets('title is fully readable at text 2.0, $dir',
          (WidgetTester tester) async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        _phone(tester);
        await tester.pumpWidget(await _wrap(dir: dir, scale: 2.0));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        final Finder t = find.text('Al-Wasia Academy of Sacred Knowledge');
        expect(t, findsOneWidget);
        final RenderParagraph p = tester.renderObject<RenderParagraph>(t);
        expect(p.didExceedMaxLines, isFalse);
        expect(p.maxLines, isNull);
      });

      testWidgets('first visit, $dir, text 2.0: no overflow, 48dp doors',
          (WidgetTester tester) async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        _phone(tester);
        await tester.pumpWidget(await _wrap(dir: dir, scale: 2.0));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        for (final String k in <String>[
          'track-child',
          'track-adult',
          'door-new',
          'door-child',
          'door-returning',
        ]) {
          await _reveal(tester, find.byKey(Key(k)));
          final Size s = tester.getSize(find.byKey(Key(k)));
          expect(s.height, greaterThanOrEqualTo(48), reason: k);
        }
      });

      testWidgets('returning, $dir, text 2.0: no overflow, chevrons mirror',
          (WidgetTester tester) async {
        SharedPreferences.setMockInitialValues(<String, Object>{
          kDoorPref: 'returning',
          kLearnerLevelPref: 'basics',
        });
        _phone(tester);
        await tester.pumpWidget(await _wrap(dir: dir, scale: 2.0));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await _reveal(tester, find.byKey(const Key('start-here-card')));
        await _reveal(tester, find.byKey(const Key('start-path-check')));
        expect(find.byKey(const Key('start-here-card')), findsOneWidget);
        final Finder chevrons = find.byWidgetPredicate((Widget w) =>
            w is Icon && w.icon == Icons.chevron_right,
            description: 'chevron_right icon');
        expect(chevrons, findsWidgets);
        for (final Icon i in tester.widgetList<Icon>(chevrons)) {
          expect(i.icon!.matchTextDirection, isTrue);
        }
        for (final String k in <String>['start-letters-check', 'start-path-check']) {
          await _reveal(tester, find.byKey(Key(k)));
          expect(tester.getSize(find.byKey(Key(k))).height,
              greaterThanOrEqualTo(48),
              reason: k);
        }
      });
    }
  });
}
