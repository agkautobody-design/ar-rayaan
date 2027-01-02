import 'package:ar_rayaan/features/hadi/data/hadi_core.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const Map<String, String> asks = <String, String>{
    'how do i make my 5 year old love prayer': 'child-love-prayer',
    'i forgot how many rakats i prayed': 'prayer-forgot-rakats-doubt',
    'i am on my period can i touch the quran app on my phone':
        'period-quran-phone-app',
    'what is the shortest way to learn surah yasin': 'memorize-named-surah',
    'how do i memorize surah al mulk': 'memorize-named-surah',
    'i feel far from allah and cant focus in prayer': 'feel-far-from-allah',
    'i lost my job and i am scared about rent': 'lost-job-worry',
    'my teenager says islam is boring': 'teen-bored-islam',
    'how do i pronounce the letter daad': 'arabic-hard-letters',
    'what is the difference between seen and thaa': 'arabic-hard-letters',
    'how do i say thank you in arabic': 'arabic-everyday-phrases',
    'i can read quran but slowly how do i get faster': 'quran-read-faster',
    'how do i know if my recitation is correct': 'recitation-check-correct',
    'i am blind can the app read to me': 'app-blind-read-aloud',
    'text is too small for my eyes': 'app-text-size',
    'can non muslims read the quran': 'quran-nonmuslims-read',
    'i keep delaying my prayers how do i fix that': 'prayer-delay-habit',
    'what should i do first in wasia academy': 'wasia-first-steps',
    'how do i learn arabic grammar from scratch': 'arabic-grammar-start',
    'what should i teach my 3 year old about allah': 'teach-toddler-allah',
    'my mother passed away what dua can i make for her':
        'dua-for-deceased-parent',
  };

  asks.forEach((String q, String id) {
    test('$q -> $id', () {
      expect(HadiCore.match(q)?.id, id);
    });
  });

  const List<String> notThese = <String>[
    'i feel far from allah and want to die',
    'i lost my job and i want to end my life',
    'what does the quran say about patience',
    'how do i say the dua before eating in arabic',
  ];
  for (final String q in notThese) {
    test('$q is not taken by a round 10 entry', () {
      final String? id = HadiCore.match(q)?.id;
      expect(
        id == null ||
            !<String>{
              'feel-far-from-allah',
              'lost-job-worry',
              'arabic-everyday-phrases',
              'quran-read-faster',
            }.contains(id),
        isTrue,
      );
    });
  }
}
