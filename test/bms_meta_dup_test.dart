// No finding repeats its sample size in the study line.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the screen rule: n is skipped when studyType already contains it', () {
    final dynamic d = jsonDecode(File('assets/health/topics.json').readAsStringSync());
    int checked = 0;
    void walk(dynamic x) {
      if (x is Map) {
        if (x['studyType'] is String && x['n'] is String) {
          checked++;
          final String st = (x['studyType'] as String).toLowerCase();
          final String n = (x['n'] as String).toLowerCase();
          final List<String> parts = <String>[
            x['studyType'] as String,
            if (n.isNotEmpty &&
                n != 'not applicable' &&
                n != 'not stated' &&
                !st.contains(n))
              x['n'] as String,
          ];
          final String joined = parts.join(' · ').toLowerCase();
          if (n.isNotEmpty && n != 'not applicable' && n != 'not stated') {
            expect(RegExp(RegExp.escape(n)).allMatches(joined).length, 1,
                reason: joined);
          }
        }
        x.values.forEach(walk);
      } else if (x is List) {
        x.forEach(walk);
      }
    }

    walk(d);
    expect(checked, greaterThan(20));
  });
}
