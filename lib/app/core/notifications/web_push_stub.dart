import 'prayer_notification_scheduler.dart';

/// Non-web stub: the phone apps schedule their own notifications.
class WebPush {
  /// True when this build can deliver prayer times to a closed browser.
  static bool get available => false;

  static Future<void> sync(List<PlannedPrayerNotification> plan) async {}
}
