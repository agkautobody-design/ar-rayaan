import 'package:ar_rayaan/app/core/child_mode.dart';
import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/features/stories/data/stories_repository.dart';
import 'package:ar_rayaan/features/stories/domain/story.dart';
import 'package:ar_rayaan/features/academy/presentation/stories_school_screen.dart';
import 'package:ar_rayaan/features/kids/domain/child_duas.dart';
import 'package:ar_rayaan/features/kids/domain/kids_path.dart';
import 'package:ar_rayaan/features/kids/presentation/kids_path_screen.dart';
import 'package:ar_rayaan/features/stories/presentation/stories_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('kids path content', () {
    test('every step uses content a child can open', () {
      for (final KidsPathStep s in kKidsPath) {
        switch (s.kind) {
          case KidsStepKind.letter:
            expect(s.route, startsWith('/academy/letters/lesson/letters-'));
          case KidsStepKind.surah:
            expect(childModeAllows(s.route), isTrue, reason: s.id);
          case KidsStepKind.dua:
            expect(kChildDuas.map((ChildDua d) => d.storyId), contains(s.id));
          case KidsStepKind.story:
            expect(kChildStoryIds, contains(s.id));
        }
        expect(childModeAllows(s.route.split('?').first), isTrue,
            reason: s.route);
      }
      expect(childModeAllows('/kids/path'), isTrue);
    });

    test('no step repeats and every stage has steps', () {
      final List<String> ids = kKidsPath.map((KidsPathStep s) => s.id).toList();
      expect(ids.toSet().length, ids.length);
      for (int i = 0; i < 3; i++) {
        expect(kKidsPath.where((KidsPathStep s) => s.stage == i), isNotEmpty);
      }
      expect(kKidsPath.where((s) => s.kind == KidsStepKind.letter).length, 28);
    });

    test('level moves the start and tucks earlier steps away', () {
      final KidsPathView a = kidsPathView(KidsLevel.starting, <String>{});
      final KidsPathView b = kidsPathView(KidsLevel.growing, <String>{});
      final KidsPathView c = kidsPathView(KidsLevel.confident, <String>{});
      expect(a.earlier, isEmpty);
      expect(b.earlier.every((s) => s.stage == 0), isTrue);
      expect(c.earlier.length, greaterThan(b.earlier.length));
      expect(a.next!.stage, 0);
      expect(b.next!.stage, 1);
      expect(c.next!.stage, 2);
    });

    test('next is the first step not done', () {
      final KidsPathView v = kidsPathView(KidsLevel.starting, <String>{});
      final KidsPathView w =
          kidsPathView(KidsLevel.starting, <String>{v.next!.id});
      expect(w.next!.id, isNot(v.next!.id));
      expect(w.doneCount, 1);
      final KidsPathView all = kidsPathView(KidsLevel.starting,
          kKidsPath.map((KidsPathStep s) => s.id).toSet());
      expect(all.next, isNull);
    });

    test('surah steps are in the children surah list', () {
      for (final KidsPathStep s
          in kKidsPath.where((s) => s.kind == KidsStepKind.surah)) {
        expect(kChildSurahs, contains(int.parse(s.id.substring(6))));
      }
    });
  });

  group('kids path screen', () {
    Future<void> pump(WidgetTester t, {double scale = 1}) async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        'ar.family.kids_level.device': 'growing',
      });
      final SharedPreferences sp = await SharedPreferences.getInstance();
      t.view.physicalSize = const Size(375, 812);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(ProviderScope(
        overrides: <Override>[sharedPreferencesProvider.overrideWithValue(sp)],
        child: MaterialApp(
          builder: (BuildContext c, Widget? w) => MediaQuery(
            data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
            child: w!,
          ),
          home: const KidsPathScreen(),
        ),
      ));
      await t.pump();
      await t.pump(const Duration(milliseconds: 300));
    }

    testWidgets('starts at the parent-set level without overflow', (t) async {
      await pump(t);
      expect(find.text('Level: Growing'), findsOneWidget);
      expect(find.byKey(const Key('kids-path-earlier-toggle')), findsOneWidget);
      expect(t.takeException(), isNull);
    });

    testWidgets('elder-size text does not overflow', (t) async {
      await pump(t, scale: 1.8);
      expect(t.takeException(), isNull);
    });

    testWidgets('ticking a step is saved', (t) async {
      await pump(t);
      final KidsPathStep first =
          kidsPathView(KidsLevel.growing, <String>{}).next!;
      final Finder tick = find.byKey(Key('kids-path-tick-${first.id}'));
      await t.ensureVisible(tick);
      await t.tap(tick);
      await t.pumpAndSettle(const Duration(milliseconds: 100));
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
      final SharedPreferences p = await SharedPreferences.getInstance();
      expect(p.getStringList('ar.kids.path.done.device'), contains(first.id));
    });
  });

  group('stories shelf filter', () {
    testWidgets('ticks are the chosen child\'s own, not a sibling\'s', (t) async {
      Future<void> as(String active) async {
        SharedPreferences.setMockInitialValues(<String, Object>{
          'ar.family.children':
              '[{"id":"a","name":"A","createdAt":"2026-01-01"},'
                  '{"id":"b","name":"B","createdAt":"2026-01-01"}]',
          'ar.family.active': active,
          'ar.family.kids_level.a': 'starting',
          'ar.family.kids_level.b': 'starting',
          'ar.family.progress.a':
              '{"lessons":{"letters-01":{"at":"2026-01-01","quizCorrect":1}},'
                  '"exams":{},"mastery":{}}',
        });
        final SharedPreferences sp = await SharedPreferences.getInstance();
        t.view.physicalSize = const Size(375, 812);
        t.view.devicePixelRatio = 1;
        await t.pumpWidget(const SizedBox());
        await t.pumpWidget(ProviderScope(
          key: UniqueKey(),
          overrides: <Override>[
            sharedPreferencesProvider.overrideWithValue(sp),
          ],
          child: const MaterialApp(home: KidsPathScreen()),
        ));
        await t.pump();
        await t.pump(const Duration(milliseconds: 400));
      }

      addTearDown(t.view.reset);
      await as('a');
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
      await as('b');
      expect(find.byIcon(Icons.check_circle), findsNothing);
    });

    testWidgets('?shelf= shows one shelf and a way back', (t) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences sp = await SharedPreferences.getInstance();
      Story st(String id, String col) => Story(
            id: id,
            collection: col,
            title: 'T $id',
            kicker: 'K',
            subtitle: 's',
            sourceLabel: 'Established',
            sources: const <String>['Q 1:1'],
            chapters: const <StoryChapter>[
              StoryChapter(heading: 'h', body: 'b'),
            ],
            familyQuestion: 'q?',
          );
      t.view.physicalSize = const Size(375, 3000);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      await t.pumpWidget(ProviderScope(
        overrides: <Override>[
          sharedPreferencesProvider.overrideWithValue(sp),
          storiesProvider.overrideWith((ref) async =>
              <Story>[st('d1', 'dailyduas'), st('m1', 'companions')]),
        ],
        child: const MaterialApp(home: StoriesScreen(shelf: 'dailyduas')),
      ));
      await t.pump(const Duration(milliseconds: 500));
      expect(find.byKey(const Key('stories-show-all-shelves')), findsOneWidget);
      expect(find.text('T d1'), findsOneWidget);
      expect(find.text('T m1'), findsNothing);
    });
  });
}
