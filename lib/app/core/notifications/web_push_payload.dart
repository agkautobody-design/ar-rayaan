import 'prayer_notification_scheduler.dart';

/// The schedule a browser sends to the push service: instants and short text
/// only. No location, no name, no account. Pure, so it can be tested.
List<Map<String, String>> webPushItems(List<PlannedPrayerNotification> plan) {
  return <Map<String, String>>[
    for (final PlannedPrayerNotification p in plan)
      <String, String>{
        'at': p.at.toUtc().toIso8601String(),
        'title': p.title,
        'body': p.body,
        'tag': p.prayer.toLowerCase(),
      },
  ];
}
