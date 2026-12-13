import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('a question about people at the masjid is not sent to the finder',
      () async {
    final String a = await const OfflineHadiProvider().ask(
        'My friend keeps ignoring me at the masjid, what should I do?',
        const []);
    expect(a.contains('Here is Masajid & Halal'), isFalse);
  });
}
