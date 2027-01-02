import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/features/huda/presentation/huda_screens.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every thing a Huda guide has the person say shows its Arabic, a
/// transliteration, the meaning and a source; Qur'an recitations are exactly
/// the ayat of assets/quran/quran.json; and a recitation whose wording was not
/// verified shows no Arabic at all.
void main() {
  final List<Map<String, dynamic>> raw = (json.decode(
    File('assets/guides/guides.json').readAsStringSync(),
  ) as List<dynamic>)
      .cast<Map<String, dynamic>>();
  final List<Map<String, dynamic>> surahs = (json.decode(
    File('assets/quran/quran.json').readAsStringSync(),
  ) as List<dynamic>)
      .cast<Map<String, dynamic>>();

  String ayah(String ref) {
    final List<String> p = ref.split(':');
    final Map<String, dynamic> s =
        surahs.firstWhere((Map<String, dynamic> x) => x['n'] == int.parse(p[0]));
    final List<String> range = p[1].split('-');
    final int a = int.parse(range.first);
    final int b = int.parse(range.last);
    return (s['v'] as List<dynamic>)
        .cast<List<dynamic>>()
        .where((List<dynamic> v) => (v[0] as int) >= a && (v[0] as int) <= b)
        .map((List<dynamic> v) => v[1] as String)
        .join('\n');
  }

  final RegExp arabicOnly = RegExp(r'^[؀-ۿ\s]+$');

  test('the Guide model reads recitations', () {
    final List<Guide> guides = raw.map(Guide.fromJson).toList();
    final int total = guides.fold<int>(0, (int n, Guide g) => n + g.recitations.length);
    expect(total, greaterThan(40));
  });

  test('every verified recitation has Arabic, transliteration, meaning and source', () {
    for (final Map<String, dynamic> g in raw) {
      for (final Map<String, dynamic> r
          in ((g['recitations'] as List<dynamic>?) ?? const <dynamic>[])
              .cast<Map<String, dynamic>>()) {
        final String where = '${g['id']}: ${r['when']}';
        if (r['status'] == 'verified') {
          expect(r['arabic'], isA<String>(), reason: where);
          expect(arabicOnly.hasMatch(r['arabic'] as String), isTrue,
              reason: '$where: Arabic holds a non-Arabic character');
          expect((r['translit'] as String? ?? '').trim(), isNotEmpty, reason: where);
          expect((r['meaning'] as String? ?? '').trim(), isNotEmpty, reason: where);
          expect((r['sources'] as List<dynamic>? ?? <dynamic>[]), isNotEmpty,
              reason: where);
          expect(r['needsScholarReview'], isTrue, reason: where);
        } else {
          expect(r['status'], 'unverified', reason: where);
          expect(r['arabic'], isNull, reason: '$where: unverified wording shows no Arabic');
          expect((r['note'] as String? ?? '').trim(), isNotEmpty, reason: where);
        }
      }
    }
  });

  test('Qur\'an recitations are exactly the ayat of quran.json', () {
    int seen = 0;
    for (final Map<String, dynamic> g in raw) {
      for (final Map<String, dynamic> r
          in ((g['recitations'] as List<dynamic>?) ?? const <dynamic>[])
              .cast<Map<String, dynamic>>()) {
        if (r['kind'] == 'quran') {
          seen++;
          expect(r['arabic'], ayah(r['ref'] as String),
              reason: '${g['id']}: ${r['ref']}');
        }
      }
    }
    expect(seen, greaterThan(5));
  });

  test('guides that tell the person to say something carry recitations', () {
    final Map<String, Map<String, dynamic>> byId = <String, Map<String, dynamic>>{
      for (final Map<String, dynamic> g in raw) g['id'] as String: g,
    };
    for (final String id in <String>[
      'huda-prayer', 'huda-wudu', 'huda-adhan', 'huda-istikhara', 'huda-travel',
      'huda-sleep', 'huda-food', 'huda-janazah-prayer', 'huda-witr', 'huda-ihram',
      'huda-hardship', 'huda-adhkar', 'huda-illness', 'huda-fasting',
    ]) {
      expect((byId[id]!['recitations'] as List<dynamic>? ?? <dynamic>[]), isNotEmpty,
          reason: id);
    }
  });

  test('every guide photo exists, sits under a real step and has a caption', () {
    int photos = 0;
    for (final Map<String, dynamic> g in raw) {
      final List<dynamic> steps = g['steps'] as List<dynamic>;
      for (final Map<String, dynamic> a
          in ((g['art'] as List<dynamic>?) ?? const <dynamic>[])
              .cast<Map<String, dynamic>>()) {
        photos++;
        final String where = '${g['id']}: ${a['file']}';
        expect(File('assets/guides/art/${a['file']}').existsSync(), isTrue,
            reason: where);
        expect(a['step'] as int, inInclusiveRange(0, steps.length - 1),
            reason: where);
        expect((a['caption'] as String).trim(), isNotEmpty, reason: where);
        if (a.containsKey('label')) {
          expect((a['label'] as String).trim(), isNotEmpty, reason: where);
          expect((a['label'] as String).length, lessThanOrEqualTo(24), reason: where);
        }
        if ((a['file'] as String).startsWith('prayer-')) {
          expect(a.containsKey('label'), isTrue, reason: where);
        }
      }
    }
    expect(photos, greaterThanOrEqualTo(10));
  });

  test('the prayer photos are labelled Hanafi and none is left unused', () {
    final Set<String> used = <String>{};
    for (final Map<String, dynamic> g in raw) {
      for (final Map<String, dynamic> a
          in ((g['art'] as List<dynamic>?) ?? const <dynamic>[])
              .cast<Map<String, dynamic>>()) {
        used.add(a['file'] as String);
      }
    }
    final Map<String, dynamic> prayer =
        raw.firstWhere((Map<String, dynamic> g) => g['id'] == 'huda-prayer');
    expect(
      (prayer['art'] as List<dynamic>).length,
      greaterThanOrEqualTo(15),
    );
    expect(prayer['madhhabNote'] as String, contains('Hanafi way'));
    for (final FileSystemEntity f in Directory('assets/guides/art').listSync()) {
      final String name = f.path.split('/').last;
      expect(used.contains(name), isTrue, reason: 'unused photo: $name');
    }
  });

  test('the funeral and Eid guides give every recitation in order', () {
    final Map<String, Map<String, dynamic>> byId = <String, Map<String, dynamic>>{
      for (final Map<String, dynamic> g in raw) g['id'] as String: g,
    };
    List<String> whens(String id) => <String>[
          for (final dynamic r in byId[id]!['recitations'] as List<dynamic>)
            (r as Map<String, dynamic>)['when'] as String,
        ];
    final List<String> funeral = whens('huda-janazah-prayer');
    expect(funeral.length, 4);
    expect(funeral.first, 'After the first takbir');
    expect(funeral[1], 'After the second takbir');
    final List<String> eid = whens('huda-eid');
    expect(eid.any((String w) => w.startsWith('The takbir of Eid')), isTrue);
    final Map<String, dynamic> takbir =
        (byId['huda-eid']!['recitations'] as List<dynamic>)
            .cast<Map<String, dynamic>>()
            .firstWhere((Map<String, dynamic> r) =>
                (r['when'] as String).startsWith('The takbir of Eid'));
    expect(takbir['status'], 'verified');
    expect(takbir['arabic'], isNotEmpty);
  });
}
