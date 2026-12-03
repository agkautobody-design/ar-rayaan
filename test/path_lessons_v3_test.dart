import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/academy/application/academy_providers.dart';
import 'package:ar_rayaan/features/academy/application/academy_strings.dart';
import 'package:ar_rayaan/features/academy/application/child_progress_writer.dart';
import 'package:ar_rayaan/features/academy/application/recitation_player_provider.dart';
import 'package:ar_rayaan/features/academy/data/academy_progress_repository.dart';
import 'package:ar_rayaan/features/academy/domain/academy_models.dart';
import 'package:ar_rayaan/features/academy/domain/course_manifest.dart';
import 'package:ar_rayaan/features/academy/domain/lesson_provenance.dart';
import 'package:ar_rayaan/features/academy/domain/recitation_audio.dart';
import 'package:ar_rayaan/features/academy/domain/v3/lesson_v3_model.dart';
import 'package:ar_rayaan/features/academy/domain/v3/lesson_v3_review.dart';
import 'package:ar_rayaan/features/academy/domain/v3/lessons_v3.dart';
import 'package:ar_rayaan/features/academy/domain/v3/phrase_registry.dart';
import 'package:ar_rayaan/features/academy/domain/v3/quran_verses.dart';
import 'package:ar_rayaan/features/academy/presentation/lesson_v3_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// E6: the 23 older Path lessons (units 4 to 9) now play in the v3 format.
/// The text, the routes and the cited sources stay as they were; every lesson
/// gains a teacher line, one gentle question with its explanation and a recap,
/// and stays under "Scholar review needed".

List<String> _read(String dir) => <String>[
      for (final FileSystemEntity f in Directory(dir).listSync())
        if (f is File && f.path.endsWith('.json')) f.readAsStringSync(),
    ];

LessonsV3 _load() => LessonsV3.build(
      <LessonsFile>[
        for (final String raw in _read('assets/academy/lessons_v3'))
          parseLessonsFile(jsonDecode(raw) as Map<String, dynamic>),
      ],
      PhraseRegistry.parseAll(_read('assets/academy/phrases')),
      QuranVerses.parse(
        File('assets/quran/quran.json').readAsStringSync(),
        transliterationJson:
            File('assets/quran/transliteration.json').readAsStringSync(),
      ),
    );

/// The legacy lessons of The Path, units 4 to 9.
List<AcademyLesson> _legacy() => <AcademyLesson>[
      for (final AcademyCourse c in kAcademyCourses)
        if (c.id == 'the-path')
          for (final AcademyUnit u in c.units)
            if (const <String>{
              'path.u4',
              'path.u5',
              'path.u6',
              'path.u7',
              'path.u8',
              'path.u9',
            }.contains(u.id))
              ...u.lessons,
    ];

String _norm(String s) => s.replaceAll('’', "'").replaceAll('‘', "'");

/// Every word a learner reads in [l], one string.
String _all(LessonV3 l) => lessonTexts(l).join('\n');

class _SilentAudio implements AyahAudioPlayer {
  @override
  Future<void> play(String pathOrUrl) async {}
  @override
  Future<void> stop() async {}
}

/// The lesson screen stops the player when it closes. That call finishes after
/// the test's provider scope is gone, so the test player ignores it.
class _TestPlayer extends RecitationPlayerNotifier {
  _TestPlayer()
      : super(
          audio: _SilentAudio(),
          sourceResolver: (PlaybackEvent e) async => 'src',
          sleeper: (int ms) async {},
        );

  @override
  Future<void> stop() async {}
}

class _Repo implements AcademyProgressRepository {
  final List<(String, AcademyProgressEntry)> writes =
      <(String, AcademyProgressEntry)>[];

  @override
  Future<void> recordProgress(String childUid, AcademyProgressEntry entry) {
    writes.add((childUid, entry));
    return Future<void>.value();
  }

  @override
  Stream<List<AcademyProgressEntry>> watchProgress(String childUid) =>
      const Stream<List<AcademyProgressEntry>>.empty();

  @override
  Future<AcademyProgressEntry?> getLatestProgress(String childUid) async =>
      null;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final LessonsV3 all = _load();
  final List<AcademyLesson> legacy = _legacy();

  group('the 23 older Path lessons in v3', () {
    test('there are 23, their ids are unique and the merge is clean', () {
      expect(legacy.length, 23);
      expect(legacy.map((AcademyLesson l) => l.id).toSet().length, 23);
      expect(all.problems, isEmpty);
      for (final AcademyLesson l in legacy) {
        expect(all.has(l.id), isTrue, reason: '${l.id} is not in v3');
      }
      // No lesson id is defined twice across the v3 files, and the manifest
      // lessons they replace still exist (progress keys do not change).
      final Set<String> manifest = <String>{
        for (final AcademyCourse c in kAcademyCourses)
          for (final AcademyUnit u in c.units)
            for (final AcademyLesson l in u.lessons) l.id,
      };
      for (final AcademyLesson l in legacy) {
        expect(manifest, contains(l.id));
      }
    });

    test('every lesson passes the v3 validation', () {
      for (final AcademyLesson l in legacy) {
        expect(validateLesson(all[l.id]!, all.resolver), isEmpty, reason: l.id);
      }
    });

    test('every lesson has a teacher step, steps, one gentle question and a recap',
        () {
      for (final AcademyLesson m in legacy) {
        final LessonV3 l = all[m.id]!;
        expect(l.steps.length, greaterThanOrEqualTo(5), reason: m.id);
        expect(l.steps.first.kind, 'why', reason: m.id);
        expect(l.intro.trim(), isNotEmpty, reason: m.id);
        final List<CheckStep> checks = l.steps.whereType<CheckStep>().toList();
        expect(checks.length, 1, reason: m.id);
        expect(checks.single.items.length, 1, reason: m.id);
        final CheckItem q = checks.single.items.single;
        expect(q.question.trim(), isNotEmpty, reason: m.id);
        expect(q.explain.trim(), isNotEmpty, reason: m.id);
        for (int i = 0; i < q.options.length; i++) {
          if (i == q.answer) continue;
          expect((q.options[i].reteach ?? '').trim(), isNotEmpty, reason: m.id);
        }
        expect(l.steps.whereType<RecapStep>().length, 1, reason: m.id);
        expect(l.steps.last, isA<RecapStep>(), reason: m.id);
      }
    });

    test('every lesson is flagged for a scholar and shows the review label', () {
      for (final AcademyLesson m in legacy) {
        final LessonV3 l = all[m.id]!;
        expect(
          l.steps.any((V3Step s) => (s.review ?? '').trim().isNotEmpty),
          isTrue,
          reason: '${m.id} has no step flagged for review',
        );
        final LessonProvenance? p = provenanceOf(m.id);
        expect(p, isNotNull, reason: m.id);
        expect(p!.status, LessonReviewStatus.notYetScholarReviewed);
        expect(p.label, kNotYetReviewedLabel);
      }
    });

    test('the lessons the October review flagged stay out of spaced review', () {
      const Set<String> flagged = <String>{
        'path.u7.l3',
        'path.u8.l2',
        'path.u9.l1',
        'path.u9.l4',
      };
      for (final AcademyLesson m in legacy) {
        final LessonV3 l = all[m.id]!;
        for (final CheckItem it in l.checkItems) {
          expect(it.review, !flagged.contains(m.id), reason: m.id);
        }
      }
    });

    test('the existing text is kept word for word', () {
      for (final AcademyLesson m in legacy) {
        final String text = _all(all[m.id]!);
        for (final AcademyStep s in m.steps) {
          final String body = AcademyStrings.get(s.bodyKey);
          expect(text, contains(body), reason: '${m.id} lost "$body"');
          final String title = AcademyStrings.get(s.titleKey);
          // One title is reworded because a v3 lesson may not use the word
          // for a prize; its body is unchanged.
          if (title == 'One Hidden Coin This Week') {
            expect(text, contains('One Hidden Gift This Week'));
          } else if (s.kind != AcademyStepKind.try_) {
            expect(text, contains(title), reason: '${m.id} lost "$title"');
          }
        }
      }
    });

    test('labels, routes and cited sources are kept', () {
      for (final AcademyLesson m in legacy) {
        final LessonV3 l = all[m.id]!;
        final String text = _norm(_all(l));
        final String cited = _norm(lessonSources(l, all.resolver).join('\n'));
        final Set<String> routes = <String>{
          for (final V3Step s in l.steps)
            if (s is DoItStep) s.route,
        };
        for (final AcademyStep s in m.steps) {
          final String? label = s.honestyLabel;
          if (label != null) {
            expect(
              l.steps.any((V3Step v) => v.label == label),
              isTrue,
              reason: '${m.id} lost the label $label',
            );
          }
          final String? route = s.route ?? kEmbedRoutes[s.ref];
          if (route != null) {
            expect(routes, contains(route), reason: '${m.id} lost $route');
          }
          for (final LessonSource src in extractSources(
              '${AcademyStrings.get(s.titleKey)} ${AcademyStrings.get(s.bodyKey)}')) {
            expect(text, contains(_norm(src.toString())), reason: m.id);
            expect(cited, contains(_norm(src.ref)),
                reason: '${m.id} no longer lists ${src.ref} as a source');
          }
        }
        for (final V3Step s in l.steps) {
          if (s is DoItStep) {
            expect(isDoItRoute(s.route), isTrue, reason: '${m.id} ${s.route}');
          }
        }
      }
    });

    test('no invented sources: every cited reference is one the old text cited',
        () {
      for (final AcademyLesson m in legacy) {
        final Set<String> before = <String>{
          for (final AcademyStep s in m.steps)
            ...extractSources(
                    '${AcademyStrings.get(s.titleKey)} ${AcademyStrings.get(s.bodyKey)}')
                .map((LessonSource x) => x.ref),
        };
        final LessonV3 l = all[m.id]!;
        for (final LessonSource src in extractSources(_norm(_all(l)))) {
          // A range such as 2:275-279 or a single ayah inside a cited range
          // is the same citation; compare by surah and ayah.
          final bool known = before.any((String b) => _covers(b, src.ref));
          expect(known, isTrue, reason: '${m.id} adds a new source ${src.ref}');
        }
      }
    });

    test('lessons without a source say so in the data, not with an invented one',
        () {
      // path.u4.l1 and path.u6.l3 cite nothing in their old text.
      for (final String id in <String>['path.u4.l1', 'path.u6.l3']) {
        expect(extractSources(_norm(_all(all[id]!))), isEmpty, reason: id);
        expect(lessonSources(all[id]!, all.resolver), isEmpty, reason: id);
      }
    });
  });

  group('finishing a converted lesson', () {
    for (final AcademyLesson m in legacy) {
      testWidgets('${m.id} at text scale 2.0, right to left, records progress',
          (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 800);
        tester.view.devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 2.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

        SharedPreferences.setMockInitialValues(<String, Object>{});
        final SharedPreferences prefs = await SharedPreferences.getInstance();
        final _Repo repo = _Repo();
        final LessonV3 lesson = all[m.id]!;
        final GoRouter router = GoRouter(
          routes: <RouteBase>[
            GoRoute(
              path: '/',
              builder: (BuildContext c, GoRouterState s) =>
                  LessonV3Screen(data: all, lessonId: m.id),
            ),
            GoRoute(
              path: '/academy',
              builder: (BuildContext c, GoRouterState s) =>
                  const Scaffold(body: Text('academy')),
            ),
          ],
        );
        await tester.pumpWidget(ProviderScope(
          overrides: <Override>[
            sharedPreferencesProvider.overrideWithValue(prefs),
            recitationPlayerProvider.overrideWith((ref) => _TestPlayer()),
            childProgressWriterProvider.overrideWithValue(ChildProgressWriter(
              repository: repo,
              childUid: () async => 'kid1',
            )),
          ],
          child: MaterialApp.router(
            theme: AppTheme.dark(),
            routerConfig: router,
            builder: (BuildContext c, Widget? child) => Directionality(
              textDirection: TextDirection.rtl,
              child: child!,
            ),
          ),
        ));
        await tester.pump(const Duration(milliseconds: 300));

        for (int i = 0; i < lesson.steps.length; i++) {
          final V3Step step = lesson.steps[i];
          expect(tester.takeException(), isNull, reason: '${m.id} step $i');
          if (step is CheckStep) {
            final Finder opt =
                find.byKey(Key('v3-option-${step.items.single.answer}'));
            expect(opt, findsOneWidget);
            expect(tester.getSize(opt).height, greaterThanOrEqualTo(48));
            await tester.scrollUntilVisible(
              opt,
              150,
              scrollable: find
                  .descendant(
                    of: find.byType(ListView),
                    matching: find.byType(Scrollable),
                  )
                  .first,
              maxScrolls: 40,
            );
            await tester.tap(opt);
            await tester.pump(const Duration(milliseconds: 300));
          }
          if (step is DoItStep) {
            final Finder go = find.byKey(const Key('v3-doit'));
            expect(go, findsOneWidget);
            expect(tester.getSize(go).height, greaterThanOrEqualTo(48));
            expect(tester.getSize(go).width, greaterThanOrEqualTo(48));
          }
          final Finder next = find.byKey(const Key('v3-next'));
          expect(tester.getSize(next).height, greaterThanOrEqualTo(48));
          await tester.tap(next);
          await tester.pump(const Duration(milliseconds: 300));
        }
        expect(tester.takeException(), isNull, reason: m.id);
        await tester.pump(const Duration(milliseconds: 300));

        final ProviderContainer c = ProviderScope.containerOf(
            tester.element(find.byType(MaterialApp)));
        expect(c.read(academyProgressProvider.notifier).of(m.id).completed,
            isTrue,
            reason: '${m.id} was not marked complete');
        expect(repo.writes, hasLength(1), reason: '${m.id} child progress');
        final (String uid, AcademyProgressEntry entry) = repo.writes.single;
        expect(uid, 'kid1');
        expect(entry.lessonId, m.id);
        expect(entry.lessonTitle, lesson.title);
      });
    }
  });
}

/// True when citation [b] (an old one) covers [a] (one in the new lesson):
/// the same hadith, or the same surah with [a]'s ayat inside [b]'s range.
bool _covers(String b, String a) {
  if (a == b) return true;
  final ({int surah, int from, int to})? pa = parseQuranRef(a);
  final ({int surah, int from, int to})? pb = parseQuranRef(b);
  if (pa == null || pb == null) return false;
  return pa.surah == pb.surah && pa.from >= pb.from && pa.to <= pb.to;
}
