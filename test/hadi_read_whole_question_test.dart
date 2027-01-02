import 'package:ar_rayaan/features/hadi/grounding/distress_signal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('a topic word does not decide; the whole question does', () {
    for (final String q in <String>[
      'how do i perform the funeral prayer',
      'how do i pray janazah',
      'how is a funeral prayer done for a woman',
      'how do i deal with anger',
      'how can i control my anger',
      'i am in debt can i still pay zakat',
    ]) {
      test('answered from the library: $q', () {
        expect(DistressSignal.packFor(q), isNull);
      });
    }

    for (final String q in <String>[
      'my father died last week',
      'how do i cope now that my father died',
      'how do i pray janazah for my father who died yesterday',
      'i get so angry at my kids and i hate it',
      'how do i deal with my anger towards my father',
      'i am in debt and i feel hopeless',
      'i lost my job and feel hopeless',
    ]) {
      test('still listened to: $q', () {
        expect(DistressSignal.packFor(q), isNotNull);
      });
    }
  });
}
