import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/app/theme/app_theme.dart';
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
}
