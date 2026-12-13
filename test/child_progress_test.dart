import 'package:ar_rayaan/features/academy/application/child_progress.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a child sees only their own finished lessons', () {
    final p = childLessonProgress(<String, dynamic>{
      'lessons': <String, dynamic>{
        'letters-01': <String, dynamic>{'at': 'x', 'quizCorrect': 1},
        'letters-02': <String, dynamic>{'at': 'x', 'quizCorrect': 0},
      },
    });
    expect(p.keys, unorderedEquals(<String>['letters-01', 'letters-02']));
    expect(p['letters-01']!.completed, isTrue);
    expect(p['letters-09'], isNull);
  });

  test('no record means nothing finished', () {
    expect(childLessonProgress(null), isEmpty);
    expect(childLessonProgress(<String, dynamic>{}), isEmpty);
  });
}
