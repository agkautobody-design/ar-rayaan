import 'package:ar_rayaan/app/core/route_titles.dart';
import 'package:ar_rayaan/app/router.dart';
import 'package:ar_rayaan/features/elder/application/elder_mode.dart';
import 'package:ar_rayaan/features/prophets/data/prophets_history_provider.dart';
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
   "quranLayer":["q1"],"traditionLayer":[],"storyId":"prophet-nuh",
   "treeNodeId":"b","sourceLabel":"Interpretive","sources":["S1"]},
  {"id":"a","name":"Ay","nameAr":"أ","familiar":["Ayy"],"order":1,
   "eraText":"First","summary":"First one.","quranLayer":["q"],
   "traditionLayer":["t"],"sourceLabel":"Established"},
  {"id":"c","name":"Sea","order":3,"summary":null,"eraText":null,
   "keyVerses":null,"quranLayer":null,"traditionLayer":null}
 ]}
''';

Override get _o => prophetsHistoryProvider
    .overrideWith((ref) async => ProphetsHistoryData.parse(_fixture));

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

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
