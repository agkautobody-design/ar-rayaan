import 'dart:convert';

import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/features/adhkar/application/adhkar_providers.dart';
import 'package:ar_rayaan/features/adhkar/data/bundled_adhkar_repository.dart';
import 'package:ar_rayaan/features/journey/application/journey_providers.dart';
import 'package:ar_rayaan/features/noor/application/noor_providers.dart';
import 'package:ar_rayaan/features/noor/data/bundled_noor_repository.dart';
import 'package:ar_rayaan/features/noor/domain/noor_entry.dart';
import 'package:ar_rayaan/features/noor/presentation/noor_screen.dart';
import 'package:ar_rayaan/features/noor/presentation/reflections_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('noor repository', () {
    test('serves 30 authentic entries with sources and prompts', () async {
      final BundledNoorRepository repo = BundledNoorRepository();
      final List<NoorEntry> all = await repo.entries();
      expect(all.length, 30);
      expect(all.where((e) => e.kind == NoorKind.quran).length, 24);
      expect(all.where((e) => e.kind == NoorKind.hadith).length, 6);
      expect(
        all.every(
          (e) =>
              e.arabic.isNotEmpty &&
              e.english.isNotEmpty &&
              e.prompt.isNotEmpty &&
              e.source.isNotEmpty,
        ),
        isTrue,
      );
      // Verbatim from the bundled Qur'an (Saheeh International).
      final NoorEntry verse = all.first;
      expect(verse.reference, '13:28');
      expect(verse.english, contains('remembrance of Allah'));
    });

    test('maps each calendar day to a stable rotating entry', () async {
      final BundledNoorRepository repo = BundledNoorRepository();
      final NoorEntry a = await repo.entryFor(DateTime(2026, 7, 19));
      final NoorEntry a2 = await repo.entryFor(DateTime(2026, 7, 19));
      final NoorEntry b = await repo.entryFor(DateTime(2026, 7, 20));
      expect(a.reference, a2.reference); // stable within the day
      expect(a.reference, isNot(b.reference)); // rotates daily
      // 30 days later the cycle repeats.
      final NoorEntry c = await repo.entryFor(DateTime(2026, 8, 18));
      expect(a.reference, c.reference);
    });
  });

  group('noor reflections controller', () {
    test(
      'adds, trims, ignores blanks and persists across containers',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        final ProviderContainer c1 = ProviderContainer(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        );
        addTearDown(c1.dispose);
        final NoorReflectionsController ctrl1 = c1.read(
          noorReflectionsProvider.notifier,
        );
        await ctrl1.add('  first light  ');
        await ctrl1.add('   ');
        expect(c1.read(noorReflectionsProvider), <String>['first light']);

        final ProviderContainer c2 = ProviderContainer(
          overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
        );
        addTearDown(c2.dispose);
        expect(c2.read(noorReflectionsProvider), <String>['first light']);
      },
    );

    test('caps at 50 reflections, newest first', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final ProviderContainer c = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(c.dispose);
      final NoorReflectionsController ctrl = c.read(
        noorReflectionsProvider.notifier,
      );
      for (int i = 1; i <= 55; i++) {
        await ctrl.add('reflection $i');
      }
      final List<String> state = c.read(noorReflectionsProvider);
      expect(state.length, 50);
      expect(state.first, 'reflection 55');
      expect(state.last, 'reflection 6');
    });
  });

  group('reflection dates, sources and editing', () {
    Future<ProviderContainer> fresh([Map<String, Object>? seed]) async {
      SharedPreferences.setMockInitialValues(seed ?? <String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final ProviderContainer c = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(c.dispose);
      return c;
    }

    test('keeps the date and source with each reflection, across containers',
        () async {
      final ProviderContainer c = await fresh();
      final NoorReflectionsController ctrl =
          c.read(noorReflectionsProvider.notifier);
      await ctrl.add(
        'light',
        meta: ReflectionMeta(
          at: DateTime(2026, 12, 13, 9),
          source: "Qur'an 13:28",
          prompt: 'What calms your heart?',
        ),
      );
      expect(ctrl.metaAt(0)!.source, "Qur'an 13:28");
      final ProviderContainer c2 = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(
            c.read(sharedPreferencesProvider),
          ),
        ],
      );
      addTearDown(c2.dispose);
      expect(c2.read(noorReflectionsProvider), <String>['light']);
      final ReflectionMeta m =
          c2.read(noorReflectionsProvider.notifier).metaAt(0)!;
      expect(m.at, DateTime(2026, 12, 13, 9));
      expect(m.prompt, 'What calms your heart?');
    });

    test('older reflections with no dates still load', () async {
      final ProviderContainer c = await fresh(<String, Object>{
        'ar.noor.reflections': jsonEncode(<String>['old one', 'older']),
      });
      expect(c.read(noorReflectionsProvider), <String>['old one', 'older']);
      expect(c.read(noorReflectionsProvider.notifier).metaAt(0), isNull);
      // A new one goes in front and the old ones keep their (empty) meta.
      await c.read(noorReflectionsProvider.notifier).add('new');
      expect(c.read(noorReflectionsProvider).first, 'new');
      expect(c.read(noorReflectionsProvider.notifier).metaAt(1), isNull);
    });

    test('update changes the text, keeps the date, ignores blanks', () async {
      final ProviderContainer c = await fresh();
      final NoorReflectionsController ctrl =
          c.read(noorReflectionsProvider.notifier);
      final DateTime t = DateTime(2026, 12, 1);
      await ctrl.add('a', meta: ReflectionMeta(at: t));
      await ctrl.add('b', meta: ReflectionMeta(at: DateTime(2026, 12, 2)));
      await ctrl.update(1, '  a, rewritten ');
      await ctrl.update(0, '   ');
      await ctrl.update(9, 'nope');
      expect(c.read(noorReflectionsProvider), <String>['b', 'a, rewritten']);
      expect(ctrl.metaAt(1)!.at, t);
    });

    test('deleting one keeps the other dates lined up', () async {
      final ProviderContainer c = await fresh();
      final NoorReflectionsController ctrl =
          c.read(noorReflectionsProvider.notifier);
      await ctrl.add('x', meta: ReflectionMeta(at: DateTime(2026, 1, 1)));
      await ctrl.add('y', meta: ReflectionMeta(at: DateTime(2026, 2, 1)));
      await ctrl.add('z', meta: ReflectionMeta(at: DateTime(2026, 3, 1)));
      await ctrl.removeAt(1);
      expect(c.read(noorReflectionsProvider), <String>['z', 'x']);
      expect(ctrl.metaAt(0)!.at, DateTime(2026, 3, 1));
      expect(ctrl.metaAt(1)!.at, DateTime(2026, 1, 1));
    });

    test('date labels', () {
      final DateTime now = DateTime(2026, 12, 13, 18);
      expect(reflectionDateLabel(null, now), '');
      expect(reflectionDateLabel(DateTime(2026, 12, 13, 1), now), 'Today');
      expect(reflectionDateLabel(DateTime(2026, 12, 12, 23), now), 'Yesterday');
      expect(
        reflectionDateLabel(DateTime(2026, 12, 6), now),
        'Sun 6 Dec 2026',
      );
    });
  });

  group('journey stats', () {
    test('starts at zero and grows with real signals', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final BundledAdhkarRepository adhkarRepo = BundledAdhkarRepository();
      await adhkarRepo.sets();
      final ProviderContainer c = ProviderContainer(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          adhkarRepositoryProvider.overrideWithValue(adhkarRepo),
        ],
      );
      addTearDown(c.dispose);

      JourneyStats s = await c.read(journeyStatsProvider.future);
      expect(s.progress, 0);
      expect(s.adhkarDone, 0);
      // Morning/evening sets no longer repeat each other's items (662 total).
      expect(s.adhkarTotal, greaterThan(600));
      expect(s.readingStarted, isFalse);
      expect(s.reflections, 0);

      // A reflection contributes 15%.
      await c.read(noorReflectionsProvider.notifier).add('a light');
      s = await c.read(journeyStatsProvider.future);
      expect(s.progress, closeTo(0.15, 0.001));
    });
  });

  group('deleting reflections', () {
    Future<ProviderContainer> seeded(List<String> items) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'ar.noor.reflections': jsonEncode(items),
      });
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final ProviderContainer c = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(c.dispose);
      return c;
    }

    test('removeAt deletes one reflection and persists', () async {
      final ProviderContainer c = await seeded(<String>['a', 'b', 'c']);
      await c.read(noorReflectionsProvider.notifier).removeAt(1);
      expect(c.read(noorReflectionsProvider), <String>['a', 'c']);
      final SharedPreferences prefs = c.read(sharedPreferencesProvider);
      expect(
        jsonDecode(prefs.getString('ar.noor.reflections')!),
        <String>['a', 'c'],
      );
    });

    test('removeAt ignores a bad index; clear empties everything', () async {
      final ProviderContainer c = await seeded(<String>['a', 'b']);
      final NoorReflectionsController ctrl =
          c.read(noorReflectionsProvider.notifier);
      await ctrl.removeAt(5);
      await ctrl.removeAt(-1);
      expect(c.read(noorReflectionsProvider), <String>['a', 'b']);
      await ctrl.clear();
      expect(c.read(noorReflectionsProvider), isEmpty);
    });

    testWidgets('the delete button asks first, then removes it', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'ar.noor.reflections': jsonEncode(<String>['first light', 'second']),
      });
      tester.view.physicalSize = const Size(430, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final BundledNoorRepository noorRepo = BundledNoorRepository();
      late SharedPreferences prefs;
      await tester.runAsync(() async {
        await noorRepo.entries();
        prefs = await SharedPreferences.getInstance();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            noorRepositoryProvider.overrideWithValue(noorRepo),
            sharedPreferencesProvider.overrideWithValue(prefs),
          ],
          child: const MaterialApp(home: NoorScreen()),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.text('first light'), findsOneWidget);
      expect(find.text('second'), findsOneWidget);

      await tester.ensureVisible(find.byKey(const Key('reflection-delete-0')));
      await tester.tap(find.byKey(const Key('reflection-delete-0')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Delete this reflection?'), findsOneWidget);

      // Keep leaves it alone.
      await tester.tap(find.text('Keep'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('first light'), findsOneWidget);

      await tester.tap(find.byKey(const Key('reflection-delete-0')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.byKey(const Key('reflection-delete-confirm')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('first light'), findsNothing);
      expect(find.text('second'), findsOneWidget);
    });
  });
}
