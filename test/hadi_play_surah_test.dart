import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';
import 'package:ar_rayaan/features/hadi/data/hadi_play_surah.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('play a surah', () {
    const Map<String, int> yes = <String, int>{
      'Playbsirah bakarah with English transaltion': 2,
      'plya surah baqra': 2,
      'play surah yasin': 36,
      'recite surah al kahf': 18,
      'can you play surah rahman': 55,
      'play ali imran': 3,
      'play surah 67': 67,
      'listen to surah qaf': 50,
      'play surah yusuf': 12,
      'play surah fatiha with urdu translation': 1,
      'play al mulk': 67,
      'i want to hear surah maryam': 19,
      'play surah albaqarah': 2,
    };
    yes.forEach((String q, int n) {
      test('"$q" opens surah $n', () {
        final String? r = HadiPlaySurah.reply(q);
        expect(r, isNotNull);
        expect(r, matches(RegExp('\\[GO:/quran/$n\\?play=[12]\\]')));
      });
    });

    for (final String q in <String>[
      'play games',
      'how do i play a game',
      'recite the fajr dua',
      'what is surah baqarah about',
      'play yusuf islam',
      'play the adhan for fajr',
      'play sad songs',
      'play insane music',
      'What is the minimum amount of Quran recitation in prayer, must I recite Fatiha?',
      'can i listen to quran while driving',
      'can i play the quran on my phone while i sleep',
    ]) {
      test('"$q" is not a surah request', () {
        expect(HadiPlaySurah.reply(q), isNull);
      });
    }

    test('asking for the English translation turns on its voice', () {
      expect(HadiPlaySurah.reply('play surah baqarah with english translation'),
          contains('?play=2]'));
      expect(HadiPlaySurah.reply('play surah baqarah'), contains('?play=1]'));
    });

    test('route is allowed and labelled', () {
      expect(HadiTokens.isAllowed('/quran/2?play=1'), isTrue);
      expect(HadiTokens.isAllowed('/quran/2?play=2'), isTrue);
      expect(HadiTokens.isAllowed('/quran/115?play=1'), isFalse);
      expect(HadiTokens.labelFor('/quran/2?play=1'), 'Play this surah');
      expect(
        HadiTokens.autoOpenFor('play surah baqarah', <String>['/quran/2?play=1'],
            plain: true),
        '/quran/2?play=1',
      );
    });
  });
}
