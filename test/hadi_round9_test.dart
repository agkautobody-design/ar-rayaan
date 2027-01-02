import 'package:ar_rayaan/features/hadi/data/hadi_core.dart';
import 'package:ar_rayaan/features/hadi/grounding/distress_signal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const Map<String, String> asks = <String, String>{
    'what is noorani qaida': 'noorani-qaida-what',
    'i am 55 and cant read arabic is it too late': 'learn-arabic-too-late',
    'what are the arabic vowels fatha kasra damma': 'arabic-vowels-harakat',
    'how long does it take to finish reading the quran': 'how-long-finish-quran',
    'my child is 6 how do i start teaching him quran': 'teach-child-quran-start',
    'what is the difference between alif and hamza': 'alif-hamza-difference',
    'which surahs should i memorize first': 'surahs-to-memorize-first',
    'where can i learn to write arabic letters': 'how-learn-write-arabic',
  };

  asks.forEach((String q, String id) {
    test('$q -> $id', () {
      expect(HadiCore.match(q)?.id, id);
    });
  });

  test('too late to learn Arabic is not a listening turn', () {
    expect(DistressSignal.packFor('i am 55 and cant read arabic is it too late'),
        isNull);
  });
}
