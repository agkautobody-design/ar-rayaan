import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:ar_rayaan/features/hadi/grounding/distress_signal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const OfflineHadiProvider hadi = OfflineHadiProvider();

  group('practical questions with a situation word are not distress', () {
    for (final String q in <String>[
      'can i pray in my work uniform at the hospital',
      'how do i pay off debt islamically, i owe 20k on credit cards',
      'what does the quran say about debt',
    ]) {
      test('"$q" gets no listening pack', () {
        expect(DistressSignal.packFor(q), isNull);
      });
    }
    test('a person in debt who says how it feels still gets listening', () {
      expect(DistressSignal.packFor('i cant cope with my debt anymore'),
          isNotNull);
    });
  });

  group('round 5 answers', () {
    final Map<String, String> cases = <String, String>{
      'how do i pay off debt islamically, i owe 20k on credit cards': 'riba',
      'can i pray in my work uniform at the hospital': 'uniform',
      'i am 67 and never learned to pray properly, where do i start':
          'never too late',
      'is it ok to drink non alcoholic beer': 'differ',
      'new muslim here, can i keep my christmas tree for my family':
          'Christmas tree',
    };
    cases.forEach((String q, String word) {
      test('"$q"', () async {
        final String a = await hadi.ask(q, const []);
        expect(a.toLowerCase(), contains(word.toLowerCase()));
        expect(a, isNot(contains('I could not find a checked answer')));
      });
    });
  });
}
