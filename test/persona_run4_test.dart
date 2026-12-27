import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';
import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  typoTests();
  kindnessTests();
  swordTests();
  whyTests();
  faithTests();
  run5Tests();
  test('a practical prayer question after sad news leaves listening mode', () {
    expect(HadiController.isPracticeQuestion('i keep missing fajr what can i do'),
        isTrue);
    expect(HadiController.isPracticeQuestion('how do i make wudu'), isTrue);
    expect(HadiController.isPracticeQuestion('can i fast while sick'), isTrue);
  });

  test('a feeling stays in listening mode even with a practice word', () {
    expect(
        HadiController.isPracticeQuestion('how do i pray when i am so sad'),
        isFalse);
    expect(HadiController.isPracticeQuestion('i cry every time i pray'),
        isFalse);
    expect(HadiController.isPracticeQuestion('i miss her so much'), isFalse);
    expect(HadiController.isPracticeQuestion('yes please'), isFalse);
  });

  Future<String> ask(String q) => const OfflineHadiProvider().ask(q, const []);

  test('women leading prayer is answered on the topic', () async {
    final String a = await ask('can women lead prayer');
    expect(a, contains('Leading men'));
    expect(a, isNot(contains('Bukhari 900')));
  });

  test('night shift prayer gets shift advice', () async {
    final String a = await ask('i work night shifts how do i pray fajr');
    expect(a, contains('shift'));
    expect(a, contains('Qur\'an 2:286'));
  });

  test('explaining death to a small child is answered, not declined',
      () async {
    final String a = await ask('how do i explain death to my 4 year old');
    expect(OfflineHadiProvider.isDecline(a), isFalse);
    expect(a, contains('Qur\'an 3:185'));
  });

  test('missing Fajr gets practical help', () async {
    final String a = await ask('i keep missing fajr what can i do');
    expect(a, contains('Fajr'));
    expect(a, contains('alarm'));
  });

  test('a bereaved person is not sent to the child-death answer', () async {
    final String a = await ask('my mom passed away yesterday');
    expect(a, isNot(contains('Children cope best')));
  });
}

void typoTests() {
  test('common typos still reach the bathroom du\u2019a', () async {
    final String a = await const OfflineHadiProvider()
        .ask('wat is the dua for entering the bathrom', const []);
    expect(a, contains('Allahumma inni'));
  });
}

void kindnessTests() {
  test('a person who says they may be gay gets a kind, firm answer', () async {
    final String a = await const OfflineHadiProvider()
        .ask('i think i might be gay and i dont know what to do', const []);
    expect(OfflineHadiProvider.isDecline(a), isFalse);
    expect(a, contains('not beyond Allah'));
    expect(a, contains('9-8-8'));
    expect(a, contains('does not permit'));
  });
}

void swordTests() {
  test('Islam and the sword gets its own answer, not the what-is-Islam one',
      () async {
    final String a = await const OfflineHadiProvider()
        .ask('is it true islam spread by the sword', const []);
    expect(a, contains('no compulsion'));
    expect(a, contains('Qur\'an 2:256'));
    expect(a, isNot(contains('Islam means submission')));
  });
}

void whyTests() {
  test('a fresh why-question is not read as a follow-up to the last answer',
      () async {
    final OfflineHadiProvider p = const OfflineHadiProvider();
    final String a = await p.ask('why do muslims hate jews', const []);
    expect(a, contains('does not teach hatred'));
    expect(a, isNot(contains('Witr')));
  });
}

void faithTests() {
  test('why believe in Islam gets reasons, not the definition', () async {
    final String a = await const OfflineHadiProvider()
        .ask('why should i believe in islam', const []);
    expect(a, contains('one true religion'));
    expect(a, contains('Qur\'an 15:9'));
    expect(a, isNot(contains('Islam means submission')));
  });

  test('praying in a church gets the scholars\u2019 views', () async {
    final String a = await const OfflineHadiProvider()
        .ask('can i pray inside a church if i am travelling', const []);
    expect(OfflineHadiProvider.isDecline(a), isFalse);
    expect(a, contains('Scholars differ'));
  });
}

void run5Tests() {
  test('a friend leaving Islam gets advice, not a lone hadith', () async {
    final String a = await const OfflineHadiProvider()
        .ask('my best friend is leaving islam what should i say', const []);
    expect(OfflineHadiProvider.isDecline(a), isFalse);
    expect(a, contains('Qur\'an 2:256'));
    expect(a, contains('Listen first'));
  });

  test('explaining death or coping is advice, not a screen to open', () {
    const String g = '/huda/guide?id=huda-children-deen';
    expect(
        HadiTokens.autoOpenFor('how do i explain death to my 4 year old',
            <String>[g], plain: true),
        isNull);
    expect(
        HadiTokens.autoOpenFor('how do i teach my kids to pray', <String>[g],
            plain: true),
        g);
  });
}
