import 'package:ar_rayaan/features/academy/domain/player.dart';
import 'package:ar_rayaan/features/hadi/data/hadi_naat.dart';
import 'package:flutter_test/flutter_test.dart';

Track _t(String id, String title, String artist) => Track(
      id: id,
      title: title,
      artist: artist,
      language: 'urdu',
      theme: 'naat',
      mood: 'calm',
      audioUrl: '',
    );

void main() {
  final List<Track> tracks = <Track>[
    _t('1', 'Tajdar-e-Haram', 'Owais Raza Qadri'),
    _t('2', 'Tajdar-e-Haram (Live)', 'Sami Yusuf'),
    _t('3', 'Mera Dil Badal De', 'Junaid Jamshed'),
    _t('4', 'Ramadan (English)', 'Maher Zain'),
  ];

  test('a title holding the word haram opens the player, not a ruling', () {
    for (final String q in <String>[
      'Tajdad e haram',
      'Tajdar e Haram',
      'tajdar-e-haram',
      'play tajdar e haram',
      'find naat tajdar e haram',
    ]) {
      final String? r = HadiNaat.replyWith(q, tracks);
      expect(r, isNotNull, reason: q);
      expect(r, contains('[GO:/player?q=tajdar-e-haram'), reason: q);
      expect(r, isNot(contains('permitted')), reason: q);
    }
  });

  test('it says how many versions and by whom', () {
    final String r = HadiNaat.replyWith('Tajdad e haram', tracks)!;
    expect(r, contains('2 versions'));
    expect(r, contains('Owais Raza Qadri'));
    expect(r, contains('Sami Yusuf'));
  });

  test('a naat request by singer opens the player with the name', () {
    final String r = HadiNaat.replyWith('find naats by junaid jamshed', tracks)!;
    expect(r, contains('[GO:/player?q=junaid-jamshed]'));
  });

  test('a naat nobody carries still opens the player with the search', () {
    final String r = HadiNaat.replyWith('find naat madina ke sultan', tracks)!;
    expect(r, contains('[GO:/player?q=madina-ke-sultan]'));
  });

  test('a general "where can I listen" opens the player without a search', () {
    final String r = HadiNaat.replyWith('where can i listen to nasheeds', tracks)!;
    expect(r, contains('[GO:/player]'));
  });

  test('real questions are left to the other answers', () {
    for (final String q in <String>[
      'is music haram',
      'what is haram',
      'is it haram to listen to tajdar e haram',
      'how do I pray',
      'what does halal mean',
      'tell me about zakat',
    ]) {
      expect(HadiNaat.replyWith(q, tracks), isNull, reason: q);
    }
  });
}
