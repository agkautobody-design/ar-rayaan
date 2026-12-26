import 'package:flutter_test/flutter_test.dart';

import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';

void main() {
  test('a plain fact question is a change of subject, not more listening', () {
    expect(HadiController.isFactQuestion('who was khadija'), isTrue);
    expect(HadiController.isFactQuestion('when is eid'), isTrue);
    expect(HadiController.isFactQuestion('what is the dua for anxiety'), isTrue);
  });

  test('a message with a speaker in it stays in the conversation', () {
    expect(HadiController.isFactQuestion('what can i do'), isFalse);
    expect(HadiController.isFactQuestion('yes please'), isFalse);
    expect(HadiController.isFactQuestion('what should we do about my fear'),
        isFalse);
    expect(HadiController.isFactQuestion('thanks'), isFalse);
  });
}
