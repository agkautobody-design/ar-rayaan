import 'package:ar_rayaan/features/hadi/data/hadi_routing.dart';
import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  ramadanGames();
  sittingPrayer();
  otherFaiths();
  sameGodAndFriday();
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

void otherFaiths() {
  test('Hadi knows other faiths and never wavers on Islam', () async {
    expect(HadiRouting.faithGuidesFor('what do sikhs believe and how is it different from islam'),
        <String>['faith-sikhism']);
    expect(HadiRouting.faithGuidesFor('is islam the only true religion'),
        <String>['huda-islam-other-faiths']);
    final String a = await const OfflineHadiProvider()
        .ask('what do sikhs believe and how is it different from islam', const []);
    expect(a, contains('Sikhism'));
    expect(a, contains('Which one is true? Islam.'));
    expect(a, contains('[GO:/new-muslim]'));
    expect(a, isNot(contains('not a proof')));
    expect(a, isNot(contains('[GO:/huda/guide?id=faith-')));
  });
}

void sameGodAndFriday() {
  test('the same-God and Friday questions get their own answers', () async {
    const OfflineHadiProvider h = OfflineHadiProvider();
    final String a = await h.ask(
        'Why do Muslims have Friday news Saturday and Christians Sunday dont we all believe in the same god',
        const []);
    expect(a, contains('Qur\'an 62:9'));
    expect(a, isNot(startsWith('The app has guides')));
    final String b = await h.ask('dont we all believe in the same god', const []);
    expect(b, contains('Qur\'an 29:46'));
    expect(b, contains('one true religion'));
  });
}
