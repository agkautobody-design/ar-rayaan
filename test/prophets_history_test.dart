import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _load(String path) =>
    jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;

void main() {
  final data = _load('assets/prophets/history.json');
  final prophets = (data['prophets'] as List).cast<Map<String, dynamic>>();
  final refRe = RegExp(r'^\d{1,3}:\d{1,3}(-\d{1,3})?$');
  final treeIds = ((_load('assets/family/tree.json')['nodes']) as List)
      .map((n) => (n as Map)['id'] as String)
      .toSet();
  final storyIds = <String>{
    for (final s in jsonDecode(File('assets/stories/prophets.json')
        .readAsStringSync()) as List)
      (s as Map)['id'] as String,
    for (final s in jsonDecode(File('assets/stories/seerah.json')
        .readAsStringSync()) as List)
      (s as Map)['id'] as String,
  };

  test('25 prophets with unique ids and consecutive order', () {
    expect(prophets.length, 25);
    expect(prophets.map((p) => p['id']).toSet().length, 25);
    expect(prophets.map((p) => p['order']).toList(),
        List<int>.generate(25, (i) => i + 1));
    expect(prophets.first['id'], 'adam');
    expect(prophets.last['id'], 'muhammad');
  });

  test('meta marks the whole file as needing scholar review', () {
    final meta = data['meta'] as Map<String, dynamic>;
    expect(meta['reviewNeeded'], true);
    for (final p in prophets) {
      expect(p['sourceLabel'], 'Scholar review needed', reason: '${p['id']}');
    }
  });

  test('links resolve to the tree, stories and layers', () {
    for (final p in prophets) {
      expect(treeIds.contains(p['treeNodeId']), true, reason: '${p['id']} tree');
      final s = p['storyId'];
      if (s != null) {
        expect(storyIds.contains(s), true, reason: '${p['id']} story $s');
      }
      final l = p['layerId'];
      if (l != null) {
        expect(File('assets/stories/layers/$l.json').existsSync(), true,
            reason: '${p['id']} layer $l');
      }
    }
  });

  test('names, era text and summaries are well formed', () {
    final year = RegExp(r'\b\d{4}\b');
    for (final p in prophets) {
      expect((p['name'] as String).trim().isNotEmpty, true);
      expect((p['nameAr'] as String).trim().isNotEmpty, true,
          reason: '${p['id']} nameAr');
      expect(year.hasMatch(p['eraText'] as String), false,
          reason: '${p['id']} era has a year');
      final summary = (p['summary'] as String).trim();
      expect(summary.isNotEmpty, true);
      final sentences =
          summary.split(RegExp(r'(?<=[.!?])\s+')).where((s) => s.isNotEmpty);
      expect(sentences.length <= 2, true, reason: '${p['id']} summary');
    }
  });

  test('every Qur\'an reference has a valid format', () {
    for (final p in prophets) {
      final kv = (p['keyVerses'] as List).cast<Map<String, dynamic>>();
      expect(kv.isNotEmpty, true, reason: '${p['id']} keyVerses');
      for (final v in kv) {
        expect(refRe.hasMatch(v['ref'] as String), true,
            reason: '${p['id']} ${v['ref']}');
        expect((v['why'] as String).isNotEmpty, true);
      }
      for (final q in (p['quranLayer'] as List).cast<Map<String, dynamic>>()) {
        expect(refRe.hasMatch(q['ref'] as String), true,
            reason: '${p['id']} ${q['ref']}');
      }
    }
  });
}
