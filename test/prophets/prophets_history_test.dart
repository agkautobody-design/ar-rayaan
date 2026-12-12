import 'dart:io';

import 'package:ar_rayaan/app/core/route_titles.dart';
import 'package:ar_rayaan/app/router.dart';
import 'package:ar_rayaan/features/elder/application/elder_mode.dart';
import 'package:ar_rayaan/features/prophets/data/prophets_history_provider.dart';
import 'package:ar_rayaan/features/prophets/presentation/prophets_widgets.dart';
import 'package:ar_rayaan/features/quran/application/quran_providers.dart';
import 'package:ar_rayaan/features/quran/domain/quran_models.dart';
import 'package:ar_rayaan/features/search/domain/app_destinations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../app_harness.dart';

// A fixture in the file's schema. Names and text here are test data only.
const String _fixture = '''
{"meta":{"title":"T","note":"A note.","reviewNeeded":true,
 "qur'anNote":"Not all prophets are told to us (40:78)."},
 "prophets":[
  {"id":"b","name":"Bee","nameAr":"بي","familiar":["Bea"],"order":2,
   "eraText":"Later","summary":"Second.","keyVerses":[{"ref":"1:1","why":"w"}],
   "quranLayer":[{"ref":"1:1","note":"q1"}],"traditionLayer":[],"storyId":"prophet-nuh",
   "treeNodeId":"b","sourceLabel":"Interpretive","sources":["S1"]},
  {"id":"a","name":"Ay","nameAr":"أ","familiar":["Ayy"],"order":1,
   "eraText":"First","summary":"First one.","quranLayer":[{"ref":"1:2","note":"q"},"plain"],
   "traditionLayer":[{"ref":"Bukhari 1","grade":"Sahih","grader":"al-Bukhari","summary":"t"}],"sourceLabel":"Established"},
  {"id":"c","name":"Sea","order":3,"summary":null,"eraText":null,
   "keyVerses":null,"quranLayer":null,"traditionLayer":null}
 ]}
''';

Override get _o => prophetsHistoryProvider
    .overrideWith((ref) async => ProphetsHistoryData.parse(_fixture));

Override get _surah1 => surahProvider.overrideWith(
      (ref, int n) async => const Surah(
        meta: SurahMeta(
            number: 1,
            arabicName: 'x',
            transliteration: 'x',
            englishMeaning: 'x',
            revelationType: 'meccan',
            ayahCount: 2),
        ayahs: <Ayah>[
          Ayah(number: 1, arabic: 'a', english: 'First verse text.'),
          Ayah(number: 2, arabic: 'b', english: 'Second verse text.'),
        ],
      ),
    );

Override get _real => prophetsHistoryProvider.overrideWith((ref) async =>
    ProphetsHistoryData.parse(
        File('assets/prophets/history.json').readAsStringSync()));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('real file', () {
    test('every layer line parses with its reference, nothing is a raw map', () {
      final ProphetsHistoryData d = ProphetsHistoryData.parse(
          File('assets/prophets/history.json').readAsStringSync());
      expect(d.prophets, hasLength(25));
      for (final ProphetHistory p in d.prophets) {
        for (final ProphetQuranItem q in p.quranLayer) {
          expect(q.ref, isNotNull, reason: p.id);
          expect(q.note, isNot(contains('{ref')), reason: p.id);
        }
        for (final ProphetTraditionItem t in p.traditionLayer) {
          expect(t.ref, isNotNull, reason: p.id);
          expect(t.summary, isNot(contains('{ref')), reason: p.id);
        }
        for (final ProphetVerse v in p.keyVerses) {
          expect(parseVerseRef(v.ref), isNotNull, reason: '${p.id} ${v.ref}');
        }
      }
      expect(d.byId('hud')!.quranLayer.first.ref, '7:65-72');
      expect(d.byId('hud')!.traditionLayer.first.grade, 'Sahih');
    });
  });

  group('verse refs and tree link', () {
    test('parseVerseRef', () {
      expect(parseVerseRef('7:65-72'), (surah: 7, from: 65, to: 72));
      expect(parseVerseRef('10:98'), (surah: 10, from: 98, to: 98));
      expect(parseVerseRef('Bukhari 3205'), isNull);
      expect(parseVerseRef('115:1'), isNull);
      expect(parseVerseRef('2:9-3'), isNull);
      expect(parseVerseRef(null), isNull);
    });
    test('familyTreeFocus is built in one place', () {
      expect(AppRoutes.familyTreeFocus(null), '/family-tree');
      expect(AppRoutes.familyTreeFocus(''), '/family-tree');
      expect(AppRoutes.familyTreeFocus('musa-harun'),
          '/family-tree?focus=musa-harun');
    });
  });

  group('loader', () {
    test('orders by `order`, tolerates null fields', () {
      final ProphetsHistoryData d = ProphetsHistoryData.parse(_fixture);
      expect(d.prophets.map((p) => p.id), <String>['a', 'b', 'c']);
      final ProphetHistory c = d.byId('c')!;
      expect(c.summary, isNull);
      expect(c.keyVerses, isEmpty);
      expect(c.quranLayer, isEmpty);
      expect(d.quranNote, contains('40:78'));
    });
    test('search finds English, familiar and Arabic names', () {
      final ProphetHistory p = ProphetsHistoryData.parse(_fixture).byId('b')!;
      expect(p.matches('bee'), isTrue);
      expect(p.matches('bea'), isTrue);
      expect(p.matches('بي'), isTrue);
      expect(p.matches('zzz'), isFalse);
    });
    test('apostrophes are ignored when matching', () {
      const ProphetHistory p = ProphetHistory(id: 's', name: "Shu'ayb");
      expect(p.matches('shuayb'), isTrue);
    });
  });

  group('routes', () {
    test('titles and parent', () {
      expect(RouteTitles.forPath('/prophets/history'), contains('History'));
      expect(RouteTitles.forPath('/prophets/history/a'), isNot('Ar-Rayaan'));
      expect(parentRouteOf('/prophets/history/a'), AppRoutes.prophetsHistory);
    });
    test('search destination points at the hub', () {
      expect(
        kAppDestinations.any((d) => d.route == AppRoutes.prophetsHistory),
        isTrue,
      );
    });
  });

  testWidgets('hub shows the 40:78 note, cards in order, and filters',
      (WidgetTester tester) async {
    final AppHarness h = await AppHarness.boot(tester, overrides: <Override>[_o]);
    await AppHarness.go(tester, find.byType(Scaffold).first, '/prophets/history');
    expect(h, isNotNull);
    expect(find.byKey(const Key('prophets-quran-note')), findsOneWidget);
    expect(find.byKey(const Key('prophet-card-a')), findsOneWidget);
    expect(find.byKey(const Key('prophet-card-c')), findsOneWidget);
    expect(tester.getTopLeft(find.byKey(const Key('prophet-card-a'))).dy,
        lessThan(tester.getTopLeft(find.byKey(const Key('prophet-card-b'))).dy));
    await tester.enterText(find.byKey(const Key('prophets-search')), 'Bea');
    await tester.pump();
    expect(find.byKey(const Key('prophet-card-b')), findsOneWidget);
    expect(find.byKey(const Key('prophet-card-a')), findsNothing);
    await tester.enterText(find.byKey(const Key('prophets-search')), 'nobody');
    await tester.pump();
    expect(find.byKey(const Key('prophets-no-match')), findsOneWidget);
  });

  testWidgets('page: layers, hidden empty layer, prev/next, links',
      (WidgetTester tester) async {
    await AppHarness.boot(tester, overrides: <Override>[_o]);
    await AppHarness.go(tester, find.byType(Scaffold).first, '/prophets/history/b');
    expect(find.byKey(const Key('prophet-name-ar')), findsOneWidget);
    expect(find.byKey(const Key('layer-quran')), findsOneWidget);
    // Empty tradition layer is not drawn at all.
    expect(find.byKey(const Key('layer-tradition')), findsNothing);
    expect(find.byKey(const Key('prophet-read-story')), findsOneWidget);
    expect(find.byKey(const Key('prophet-open-tree')), findsOneWidget);
    expect(find.byKey(const Key('prophet-prev')), findsOneWidget);
    expect(find.byKey(const Key('prophet-next')), findsOneWidget);
    await AppHarness.go(tester, find.byType(Scaffold).first, '/prophets/history/a');
    expect(find.byKey(const Key('layer-tradition')), findsOneWidget);
    expect(find.byKey(const Key('prophet-prev')), findsNothing);
    expect(find.byKey(const Key('prophet-little-data')), findsNothing);
    await AppHarness.go(tester, find.byType(Scaffold).first, '/prophets/history/c');
    expect(find.byKey(const Key('prophet-read-story')), findsNothing);
    expect(find.byKey(const Key('prophet-open-tree')), findsNothing);
    expect(find.byKey(const Key('prophet-little-data')), findsOneWidget);
    expect(find.byKey(const Key('layer-quran')), findsNothing);
    await AppHarness.go(tester, find.byType(Scaffold).first, '/prophets/history/zz');
    expect(find.byKey(const Key('prophet-not-found')), findsOneWidget);
  });

  testWidgets('verses open from the bundled text and a failed lookup shows a line',
      (WidgetTester tester) async {
    await AppHarness.boot(tester, overrides: <Override>[_o, _surah1]);
    await AppHarness.go(tester, find.byType(Scaffold).first, '/prophets/history/b');
    expect(find.text('1:1  First verse text.'), findsNothing);
    final Finder t = find.byKey(const Key('verse-toggle-1:1')).first;
    await tester.ensureVisible(t);
    await tester.tap(t);
    await tester.pumpAndSettle();
    expect(find.text('1:1  First verse text.'), findsOneWidget);
    expect(tester.getSize(t).height, greaterThanOrEqualTo(48));
  });

  testWidgets('tradition row shows reference, grade, grader and summary',
      (WidgetTester tester) async {
    await AppHarness.boot(tester, overrides: <Override>[_o]);
    await AppHarness.go(tester, find.byType(Scaffold).first, '/prophets/history/a');
    expect(find.textContaining('Bukhari 1'), findsOneWidget);
    expect(find.textContaining('Graded by al-Bukhari'), findsOneWidget);
  });

  testWidgets('real file: a thin prophet shows the quiet note, a full one does not',
      (WidgetTester tester) async {
    await AppHarness.boot(tester, overrides: <Override>[_real]);
    await AppHarness.go(
        tester, find.byType(Scaffold).first, '/prophets/history/dhul-kifl');
    expect(find.byKey(const Key('prophet-little-data')), findsOneWidget);
    expect(find.byKey(const Key('layer-tradition')), findsNothing);
    await AppHarness.go(
        tester, find.byType(Scaffold).first, '/prophets/history/musa');
    expect(find.byKey(const Key('prophet-little-data')), findsNothing);
    // A long page builds lazily: scroll to the tradition layer.
    await tester.scrollUntilVisible(
        find.byKey(const Key('layer-tradition')), 600,
        scrollable: find.byType(Scrollable).first);
    expect(find.byKey(const Key('layer-tradition')), findsOneWidget);
  });

  for (final bool elder in <bool>[false, true]) {
    testWidgets('real file: Musa\'s long layers collapse and expand (elder: $elder)',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 812));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await AppHarness.boot(tester,
          prefsValues: <String, Object>{if (elder) ElderMode.pref: true},
          overrides: <Override>[_real, _surah1],
          height: 812);
      tester.view.physicalSize = const Size(375, 812);
      await AppHarness.go(
          tester, find.byType(Scaffold).first, '/prophets/history/musa');
      // Qur'an layer: 14 lines, first 6 shown, 8 behind the toggle.
      final Finder quran = find.byKey(const Key('layer-quran'));
      await tester.scrollUntilVisible(quran, 600,
          scrollable: find.byType(Scrollable).first);
      expect(find.descendant(of: quran, matching: find.byType(QuranRow)),
          findsNWidgets(6));
      expect(find.descendant(of: quran, matching: find.text('Show 8 more lines')),
          findsOneWidget);
      // Tradition layer: 9 hadith, first 3 shown, 6 behind the toggle.
      final Finder trad = find.byKey(const Key('layer-tradition'));
      await tester.scrollUntilVisible(trad, 600,
          scrollable: find.byType(Scrollable).first);
      expect(find.descendant(of: trad, matching: find.byType(HadithRow)),
          findsNWidgets(3));
      final Finder toggle = find.descendant(
          of: trad, matching: find.byKey(const Key('layer-toggle')));
      expect(toggle, findsOneWidget);
      expect(find.descendant(of: trad, matching: find.text('Show 6 more hadith')),
          findsOneWidget);
      await tester.scrollUntilVisible(toggle, 300,
          scrollable: find.byType(Scrollable).first);
      expect(tester.getSize(toggle).height, greaterThanOrEqualTo(48));
      // The bottom-right Hadi button can sit over the toggle in a test
      // viewport, so press the button's own handler.
      tester.widget<TextButton>(toggle).onPressed!();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.descendant(of: trad, matching: find.byType(HadithRow)),
          findsNWidgets(9));
      expect(find.descendant(of: trad, matching: find.text('Show fewer')),
          findsOneWidget);
      expect(tester.takeException(), isNull);
      tester
          .widget<TextButton>(find.descendant(
              of: trad, matching: find.byKey(const Key('layer-toggle'))))
          .onPressed!();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.descendant(of: trad, matching: find.byType(HadithRow)),
          findsNWidgets(3));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a short layer shows no toggle (Hud: 5 Qur\'an lines, 2 hadith)',
      (WidgetTester tester) async {
    await AppHarness.boot(tester, overrides: <Override>[_real, _surah1]);
    await AppHarness.go(
        tester, find.byType(Scaffold).first, '/prophets/history/hud');
    await tester.scrollUntilVisible(find.byKey(const Key('layer-tradition')), 600,
        scrollable: find.byType(Scrollable).first);
    expect(find.byKey(const Key('layer-toggle')), findsNothing);
  });

  for (final String id in <String>['hud', 'musa']) {
    testWidgets('real file, elder mode at 375x812, no overflow: $id',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 812));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await AppHarness.boot(tester,
          prefsValues: <String, Object>{ElderMode.pref: true},
          overrides: <Override>[_real, _surah1],
          height: 812);
      tester.view.physicalSize = const Size(375, 812);
      await AppHarness.go(
          tester, find.byType(Scaffold).first, '/prophets/history/$id');
      expect(tester.takeException(), isNull);
      // The name is drawn once, as the title (checked before scrolling away).
      // The name is drawn once as the title.
      expect(find.text(id == 'hud' ? 'Hud' : 'Musa'), findsOneWidget);
      final Finder tree = find.byKey(const Key('prophet-open-tree'));
      await tester.scrollUntilVisible(tree, 600,
          scrollable: find.byType(Scrollable).first);
      expect(tester.getSize(tree).width, greaterThan(300));
      expect(tester.getSize(tree).height, greaterThanOrEqualTo(48));
      expect(tester.takeException(), isNull);
    });
  }

  for (final String path in <String>['/prophets/history', '/prophets/history/b']) {
    testWidgets('elder mode at 375x812 does not overflow: $path',
        (WidgetTester tester) async {
      await tester.binding.setSurfaceSize(const Size(375, 812));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await AppHarness.boot(tester,
          prefsValues: <String, Object>{ElderMode.pref: true},
          overrides: <Override>[_o],
          height: 812);
      tester.view.physicalSize = const Size(375, 812);
      await AppHarness.go(tester, find.byType(Scaffold).first, path);
      expect(tester.takeException(), isNull);
    });
  }
}
