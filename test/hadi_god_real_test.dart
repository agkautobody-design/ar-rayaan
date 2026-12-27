import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  ramadanGames();
  sittingPrayer();
  test('a doubter asking if God is real is answered, not declined', () async {
    for (final String q in <String>[
      'is god real',
      'does god exist',
      'is there a god',
      'how do i know allah is real',
    ]) {
      final String a = await const OfflineHadiProvider().ask(q, const []);
      expect(OfflineHadiProvider.isDecline(a), isFalse, reason: q);
      expect(a, isNot(contains('could not find a checked answer')), reason: q);
    }
  });
}

void ramadanGames() {
  test('a question about playing games in Ramadan gets a Ramadan answer',
      () async {
    final String a = await const OfflineHadiProvider()
        .ask('can i play games in ramadan', const []);
    expect(a, contains('Ramadan'));
    expect(a, contains('Sahih al-Bukhari 1903'));
    expect(a.toLowerCase(), isNot(contains('backgammon')));
  });
}

void sittingPrayer() {
  test('an elder who cannot stand is told how to pray sitting', () async {
    final String a = await const OfflineHadiProvider().ask(
        'how do i pray if i cannot stand because of my knees', const []);
    expect(a, contains('Sahih al-Bukhari 1117'));
    expect(a.toLowerCase(), contains('sitting'));
  });
}
