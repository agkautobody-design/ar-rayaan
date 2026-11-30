import 'package:flutter_test/flutter_test.dart';
import 'package:ar_rayaan/features/wasia/application/wasia_parent_bridge.dart';

void main() {
  test('greetings are matched as whole words at the start', () {
    for (final g in ['hello', 'Hi there', 'salam', 'assalamu alaykum', 'hey wasia']) {
      expect(isParentGreeting(g.toLowerCase()), isTrue, reason: g);
    }
  });

  test('words that merely contain "hi" are not greetings', () {
    for (final q in [
      'what is this lesson',
      'which course are they on',
      'how are they doing',
      'children are struggling',
      'what did they score',
    ]) {
      expect(isParentGreeting(q), isFalse, reason: q);
    }
  });
}
