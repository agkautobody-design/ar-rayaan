import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';
import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  typoTests();
  kindnessTests();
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
