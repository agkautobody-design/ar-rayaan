import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/elder/application/elder_mode.dart';
import 'package:ar_rayaan/features/family/data/family_tree_provider.dart';
import 'package:ar_rayaan/features/family/presentation/family_tree_map_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

FamilyTreeData _data() {
  final Map<String, dynamic> j =
      json.decode(File('assets/family/tree.json').readAsStringSync())
          as Map<String, dynamic>;
  final Map<String, dynamic> meta = j['meta'] as Map<String, dynamic>;
  return FamilyTreeData(
    title: meta['title'] as String,
    note: meta['note'] as String,
    sources: (meta['sources'] as List<dynamic>).cast<String>(),
    lineageWarning: meta['lineageWarning'] as String?,
    unplacedNote: meta['unplacedNote'] as String?,
    nodes: (j['nodes'] as List<dynamic>)
        .map((dynamic e) => FamilyNode.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

void main() {
  test('every named person has an Arabic name; folded rows do not', () {
    final FamilyTreeData d = _data();
    for (final FamilyNode n in d.nodes) {
      final bool folded = n.id.endsWith('-line') || n.name.startsWith('…');
      if (folded) expect(n.nameAr, isNull, reason: n.id);
    }
    for (final String id in <String>[
      'adam', 'nuh', 'ibrahim', 'ismail', 'muhammad', 'ishaq', 'yaqub', 'yusuf',
      'musa-harun', 'dawud', 'sulayman', 'zakariya', 'yahya', 'maryam', 'isa',
      'hud', 'salih', 'shuayb', 'lut', 'idris', 'ayyub', 'yunus', 'ilyas',
      'alyasa', 'dhul-kifl',
    ]) {
      expect(d.byId[id]!.nameAr, isNotNull, reason: id);
    }
  });

  testWidgets('the map builds at 375x812 with the main people and legend',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(375, 6000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          familyTreeProvider.overrideWith((ref) async => _data()),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          home: const FamilyTreeMapScreen(),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(tester.takeException(), isNull);
    expect(find.text('Adam'), findsWidgets);
    expect(find.text('Ibrahim'), findsWidgets);
    expect(find.text('Muhammad ﷺ'), findsWidgets);
    expect(find.text('How to read this'), findsOneWidget);
    expect(find.text('Established'), findsWidgets);
  });

  group('gap fixes', () {
    Future<void> pumpMap(
      WidgetTester tester, {
      bool elder = false,
      String? focus,
      double height = 812,
    }) async {
      tester.view.physicalSize = Size(375, height);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(
        ProviderScope(
          overrides: <Override>[
            familyTreeProvider.overrideWith((ref) async => _data()),
            if (elder) elderModeProvider.overrideWith(() => _ElderOn()),
          ],
          child: MaterialApp(
            theme: AppTheme.dark(),
            builder: (BuildContext c, Widget? child) => MediaQuery(
              data: MediaQuery.of(c)
                  .copyWith(textScaler: TextScaler.linear(elder ? 1.3 : 1)),
              child: child!,
            ),
            home: FamilyTreeMapScreen(focus: focus),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
    }

    Finder onMap(String text) => find.descendant(
        of: find.byType(ListView), matching: find.text(text));

    double opacityOf(WidgetTester tester, String text) => tester
        .widget<AnimatedOpacity>(find
            .ancestor(of: onMap(text), matching: find.byType(AnimatedOpacity))
            .first)
        .opacity;

    testWidgets('Ya\'qub branches sit four across at 375x812 without overflow',
        (WidgetTester tester) async {
      await pumpMap(tester);
      await tester.scrollUntilVisible(onMap('Dawud'), 300,
          scrollable: find.byType(Scrollable).first);
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      final List<Offset> tops = <Offset>[
        for (final String t in <String>[
          'Musa & Harun',
          'Dawud',
          'Zakariya',
          'Maryam bint Imran',
        ])
          tester.getTopLeft(onMap(t)),
      ];
      for (int i = 1; i < tops.length; i++) {
        expect(tops[i].dy, tops[0].dy, reason: 'same row');
        expect(tops[i].dx, greaterThan(tops[i - 1].dx));
      }
      for (final Offset o in tops) {
        expect(o.dx, greaterThanOrEqualTo(0));
        expect(o.dx, lessThan(375));
      }
      // Walk the rest of the map: no overflow anywhere.
      await tester.scrollUntilVisible(onMap('Hud'), 300,
          scrollable: find.byType(Scrollable).first);
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    });

    testWidgets('the Ya\'qub branches hang from a Ya\'qub root, not from Yusuf',
        (WidgetTester tester) async {
      await pumpMap(tester);
      await tester.scrollUntilVisible(find.byKey(const Key('family-map-yaqub-later')), 300,
          scrollable: find.byType(Scrollable).first);
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      final Finder root = find.byKey(const Key('family-map-yaqub-root'));
      final Finder later = find.byKey(const Key('family-map-yaqub-later'));
      expect(root, findsOneWidget);
      final double rootY = tester.getTopLeft(root).dy;
      final double yusufY = tester.getTopLeft(onMap('Yusuf')).dy;
      final double laterY = tester.getTopLeft(later).dy;
      final double musaY = tester.getTopLeft(onMap('Musa & Harun')).dy;
      // Order down the page: Ya'qub root, Yusuf, then the 'also linked to
      // Ya'qub' header, then the four branches.
      expect(rootY, lessThan(yusufY));
      expect(yusufY, lessThan(laterY));
      expect(laterY, lessThan(musaY));
      expect(find.text('ALSO LINKED TO YA’QUB'), findsOneWidget);
    });

    testWidgets('"Established" never wraps mid-word in the narrow boxes',
        (WidgetTester tester) async {
      await pumpMap(tester);
      await tester.scrollUntilVisible(onMap('Maryam bint Imran'), 300,
          scrollable: find.byType(Scrollable).first);
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      // Only the four-across boxes use the one-line label.
      for (final String name in <String>['Maryam bint Imran', 'Isa']) {
        final Finder boxFinder = find
            .ancestor(of: onMap(name), matching: find.byType(InkWell))
            .first;
        final Finder label = find.descendant(
            of: boxFinder, matching: find.text('Established'));
        expect(label, findsOneWidget, reason: name);
        final RenderBox box = tester.renderObject<RenderBox>(label);
        // One line of 12pt text is well under 22; a mid-word wrap is two.
        expect(box.size.height, lessThan(22), reason: name);
      }
      expect(find.textContaining('Establishe\n'), findsNothing);
    });

    testWidgets('elder mode: the branches also hang from the Ya\'qub root',
        (WidgetTester tester) async {
      await pumpMap(tester, elder: true);
      await tester.tap(find.byKey(const Key('family-main-line-toggle')));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.scrollUntilVisible(find.byKey(const Key('family-map-yaqub-later')), 300,
          scrollable: find.byType(Scrollable).first);
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      final double rootY =
          tester.getTopLeft(find.byKey(const Key('family-map-yaqub-root'))).dy;
      final double yusufY = tester.getTopLeft(onMap('Yusuf')).dy;
      final double laterY =
          tester.getTopLeft(find.byKey(const Key('family-map-yaqub-later'))).dy;
      final double musaY = tester.getTopLeft(onMap('Musa & Harun')).dy;
      expect(rootY, lessThan(yusufY));
      expect(yusufY, lessThan(laterY));
      expect(laterY, lessThan(musaY));
    });

    testWidgets('elder mode stacks the branches two by two without overflow',
        (WidgetTester tester) async {
      await pumpMap(tester, elder: true);
      // Elder mode opens on the main line only; show the whole map.
      await tester.tap(find.byKey(const Key('family-main-line-toggle')));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.scrollUntilVisible(onMap('Dawud'), 300,
          scrollable: find.byType(Scrollable).first);
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      final Offset musa = tester.getTopLeft(onMap('Musa & Harun'));
      final Offset dawud = tester.getTopLeft(onMap('Dawud'));
      final Offset zak = tester.getTopLeft(onMap('Zakariya'));
      // Two columns: Musa & Harun beside Dawud, Zakariya under Musa & Harun.
      // (Their tops may differ by a few lines: a longer link label above one
      // of them wraps in the half-width column.)
      expect(dawud.dx, greaterThan(musa.dx));
      expect((dawud.dy - musa.dy).abs(), lessThan(80));
      expect(zak.dx, musa.dx);
      expect(zak.dy, greaterThan(musa.dy + 40));
      await tester.scrollUntilVisible(onMap('Hud'), 300,
          scrollable: find.byType(Scrollable).first);
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    });

    testWidgets('a card dims everyone it is not about, and clears on close',
        (WidgetTester tester) async {
      await pumpMap(tester);
      await tester.scrollUntilVisible(onMap('Dawud'), 300,
          scrollable: find.byType(Scrollable).first);
      await tester.pump(const Duration(milliseconds: 300));
      expect(opacityOf(tester, 'Isa'), 1.0);
      await tester.tap(onMap('Dawud'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(opacityOf(tester, 'Dawud'), 1.0);
      expect(opacityOf(tester, 'Sulayman'), 1.0);
      expect(opacityOf(tester, 'Isa'), 0.3);
      expect(opacityOf(tester, 'Zakariya'), 0.3);
      await tester.tapAt(const Offset(10, 10));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(opacityOf(tester, 'Isa'), 1.0);
      expect(tester.takeException(), isNull);
    });

    testWidgets('focus=harun opens Harun\'s own card', (WidgetTester tester) async {
      await pumpMap(tester, focus: 'harun');
      expect(find.text('Shares one card in this tree with Musa.'), findsOneWidget);
      expect(find.text('Show my path to Muhammad ﷺ'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('focus=yusuf opens Yusuf\'s card', (WidgetTester tester) async {
      await pumpMap(tester, focus: 'yusuf');
      expect(find.text('Show my path to Muhammad ﷺ'), findsOneWidget);
      expect(find.text('Shares one card in this tree with Musa.'), findsNothing);
    });

    testWidgets('an unknown focus leaves the ordinary map',
        (WidgetTester tester) async {
      await pumpMap(tester, focus: 'nobody-here');
      expect(find.text('Show my path to Muhammad ﷺ'), findsNothing);
      expect(find.text('How to read this'), findsOneWidget);
    });

    testWidgets('focus in elder mode shows the whole map, not just the main line',
        (WidgetTester tester) async {
      await pumpMap(tester, elder: true, focus: 'dawud');
      expect(onMap('Dawud'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('searching Harun finds Harun on the Musa & Harun card',
        (WidgetTester tester) async {
      await pumpMap(tester);
      await tester.tap(find.text('Find a prophet'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.enterText(find.byType(TextField), 'harun');
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Harun'), findsWidgets);
      expect(find.text('On the Musa & Harun card'), findsOneWidget);
    });

    test('Isa carries 3:59 with his other Qur\'an references', () {
      final FamilyNode isa = _data().byId['isa']!;
      expect(isa.lineageNote, contains('3:47'));
      expect(isa.lineageNote, contains('19:20-21'));
      expect(isa.lineageNote, contains('3:59'));
      expect(isa.sources.join(' '), contains('3:59'));
    });
  });
}

class _ElderOn extends ElderModeController {
  @override
  bool build() => true;
}
