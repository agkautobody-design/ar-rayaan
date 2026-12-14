import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/features/academy/data/offline_wasia_provider.dart';
import 'package:ar_rayaan/features/academy/domain/letters_data.dart';
import 'package:ar_rayaan/features/hadi/application/hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

/// One name per letter, everywhere a learner sees it: the lesson, the letters
/// reference and Wasia's own answers must spell each letter the same way, and
/// that spelling must be plain letters a child can read aloud.
void main() {
  final Map<String, dynamic> cur = jsonDecode(
          File('assets/academy/letters_curriculum.json').readAsStringSync())
      as Map<String, dynamic>;
  final List<Map<String, dynamic>> lessons = <Map<String, dynamic>>[
    for (final dynamic u in cur['units'] as List<dynamic>)
      for (final dynamic l
          in (u as Map<String, dynamic>)['lessons'] as List<dynamic>)
        l as Map<String, dynamic>,
  ];

  test('the 28 letters have one name across lessons, reference and Wasia',
      () async {
    expect(lessons.length, 28);
    expect(kHijaiLetters.length, 28);
    for (int i = 0; i < 28; i++) {
      final Map<String, dynamic> l = lessons[i];
      final Map<String, dynamic> card = (l['steps'] as List<dynamic>)
          .cast<Map<String, dynamic>>()
          .firstWhere((Map<String, dynamic> s) => s['type'] == 'card');
      final String name = card['translit'] as String;
      final String glyph = l['arabic'] as String;
      expect(l['title'], 'Lesson ${i + 1}: $name — $glyph');
      expect(kHijaiLetters[i].name, name, reason: 'letters reference, $glyph');
      expect(RegExp(r'^[A-Za-z ()]+$').hasMatch(name), isTrue, reason: name);
      final String a = await const OfflineWasiaProvider().ask(
        'how many dots does this one have',
        <HadiMessage>[],
        hereLesson: i + 1,
      );
      expect(a, startsWith('$name has '), reason: 'Wasia, lesson ${i + 1}');
    }
  });
}
