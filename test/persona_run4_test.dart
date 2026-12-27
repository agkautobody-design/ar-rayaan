import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';
import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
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
    expect(a, contains('Qur\u2019an 2:286'));
  });

  test('explaining death to a small child is answered, not declined',
      () async {
    final String a = await ask('how do i explain death to my 4 year old');
    expect(OfflineHadiProvider.isDecline(a), isFalse);
    expect(a, contains('Qur\u2019an 3:185'));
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
