// The Bangla font licence is shipped as an asset and listed on the licences
// page; the settings link has translations; Amiri is declared once.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:ar_rayaan/app/core/i18n/ui_phrases_data.dart';

void main() {
  test('font licence is declared as an asset', () {
    final String y = File('pubspec.yaml').readAsStringSync();
    expect(y.contains('- assets/fonts/OFL-NotoSansBengali.txt'), isTrue);
    expect(File('assets/fonts/OFL-NotoSansBengali.txt').existsSync(), isTrue);
  });

  test('Amiri family is declared once', () {
    final String y = File('pubspec.yaml').readAsStringSync();
    expect('- family: Amiri'.allMatches(y).length, 1);
  });

  test('licences link has ar/ur/bn text', () {
    for (final String k in <String>[
      'Open-source licences →',
      'Open the open-source licences',
    ]) {
      expect(kUiPhrases[k], isNotNull, reason: k);
      expect(kUiPhrases[k]!.length, 3);
    }
  });
}
