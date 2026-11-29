import 'package:flutter_test/flutter_test.dart';

import 'package:ar_rayaan/app/core/notifications/prayer_notification_scheduler.dart';
import 'package:ar_rayaan/app/core/notifications/web_push_payload.dart';

void main() {
  test('the browser schedule carries instants and short text only', () {
    final List<Map<String, String>> items = webPushItems(<PlannedPrayerNotification>[
      PlannedPrayerNotification(
        id: 1,
        prayer: 'Maghrib',
        at: DateTime.utc(2026, 11, 29, 21, 42),
        title: 'It is now Maghrib time',
        body: 'Ar-Rayaan',
      ),
    ]);
    expect(items, <Map<String, String>>[
      <String, String>{
        'at': '2026-11-29T21:42:00.000Z',
        'title': 'It is now Maghrib time',
        'body': 'Ar-Rayaan',
        'tag': 'maghrib',
      },
    ]);
    expect(items.single.keys.toSet(), <String>{'at', 'title', 'body', 'tag'});
  });
}
