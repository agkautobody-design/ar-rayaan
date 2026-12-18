import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('player search token is accepted', () {
    expect(HadiTokens.routeOf('Opening it.\n[GO:/player?q=junaid-jamshed]'),
        '/player?q=junaid-jamshed');
  });
  test('player search token rejects odd text', () {
    expect(HadiTokens.routeOf('[GO:/player?q=a.b]'), isNull);
    expect(HadiTokens.routeOf('[GO:/quran?q=abc]'), isNull);
  });
}
