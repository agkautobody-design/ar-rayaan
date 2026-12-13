import 'package:ar_rayaan/features/academy/domain/academy_models.dart';
import 'package:ar_rayaan/features/academy/presentation/wasia_lessons.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const Map<String, LessonProgress> device = <String, LessonProgress>{
    'letters-01': LessonProgress(completed: true),
  };

  test('a chosen child sees only their own ticks', () {
    final Set<String> mine = <String>{'letters-02'};
    expect(lessonTicked('letters-01', mine, device), isFalse);
    expect(lessonTicked('letters-02', mine, device), isTrue);
  });

  test('a chosen child with no lessons has no ticks, whatever the device has',
      () {
    expect(lessonTicked('letters-01', <String>{}, device), isFalse);
  });

  test('with nobody chosen the device record is used', () {
    expect(lessonTicked('letters-01', null, device), isTrue);
    expect(lessonTicked('letters-02', null, device), isFalse);
  });
}
