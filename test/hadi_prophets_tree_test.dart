import 'package:ar_rayaan/features/hadi/data/hadi_prophets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('the prophets family tree goes to its page', () {
    test('the question from the screenshot, typing slip and all', () async {
      const String q =
          'Show me thebfamily tree starting from Adam through all the prophets';
      expect(HadiProphets.asksTree(q), isTrue);
      final String? r = await HadiProphets.reply(q);
      expect(r, contains('[GO:/family-tree]'));
      expect(r, isNot(contains('[GO:/stories]')));
    });

    test('other ways to ask', () {
      for (final String q in <String>[
        'show me the prophets family tree',
        'lineage of the prophets',
        'genealogy of prophet Ibrahim',
        'who are the descendants of Ibrahim',
        'family tree of Adam to Muhammad',
      ]) {
        expect(HadiProphets.asksTree(q), isTrue, reason: q);
      }
    });

    test('the plain list and stories are untouched', () async {
      expect(HadiProphets.asksTree('list all the prophets in order'), isFalse);
      expect(HadiProphets.asksTree('tell me the story of Yusuf'), isFalse);
      expect(HadiProphets.asksTree('my family tree'), isFalse);
      final String? r = await HadiProphets.reply('list all the prophets in order');
      expect(r, contains('[GO:/stories]'));
    });
  });
}
