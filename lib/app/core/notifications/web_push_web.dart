import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:web/web.dart' as web;

import 'prayer_notification_scheduler.dart';
import 'web_push_payload.dart';

/// Prayer-time web push for the browser build: subscribes this browser to the
/// community service's push channel and hands it the next days of prayer
/// times (computed here, on the device), so the browser is woken at each
/// time even when the page is closed. Every step is guarded: a failure
/// leaves the in-app alerts exactly as they were.
///
/// The push service is set at build time with
/// `--dart-define=PUSH_API_URL=https://...`; without it nothing happens.
class WebPush {
  static const String _api = String.fromEnvironment('PUSH_API_URL');
  static String _lastSent = '';

  static bool get available {
    if (_api.isEmpty) return false;
    try {
      return web.Notification.permission.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static Uint8List _key(String b64url) {
    final String padded = b64url.padRight((b64url.length + 3) & ~3, '=');
    return base64Url.decode(padded);
  }

  static Future<void> sync(List<PlannedPrayerNotification> plan) async {
    if (!available) return;
    try {
      if (web.Notification.permission != 'granted') return;
      final web.ServiceWorkerRegistration reg = await web
          .window
          .navigator
          .serviceWorker
          .ready
          .toDart
          .timeout(const Duration(seconds: 5));
      web.PushSubscription? sub = await reg.pushManager.getSubscription().toDart;
      if (plan.isEmpty) {
        if (sub != null) {
          final String endpoint = sub.endpoint;
          await http.delete(
            Uri.parse('$_api/v1/push/subscription'),
            headers: <String, String>{'content-type': 'application/json'},
            body: jsonEncode(<String, String>{'endpoint': endpoint}),
          );
          await sub.unsubscribe().toDart;
        }
        _lastSent = '';
        return;
      }
      if (sub == null) {
        final http.Response k = await http.get(Uri.parse('$_api/v1/push/key'));
        if (k.statusCode != 200) return;
        final String pub =
            (jsonDecode(k.body) as Map<String, dynamic>)['publicKey'] as String;
        sub = await reg.pushManager
            .subscribe(
              web.PushSubscriptionOptionsInit(
                userVisibleOnly: true,
                applicationServerKey: _key(pub).toJS,
              ),
            )
            .toDart;
      }
      final Map<String, dynamic> json =
          jsonDecode(jsonEncode(_toMap(sub))) as Map<String, dynamic>;
      final List<Map<String, String>> items = webPushItems(plan);
      final String body = jsonEncode(<String, dynamic>{
        'subscription': json,
        'items': items,
      });
      if (body == _lastSent) return;
      final http.Response r = await http.put(
        Uri.parse('$_api/v1/push/schedule'),
        headers: <String, String>{'content-type': 'application/json'},
        body: body,
      );
      if (r.statusCode == 200) _lastSent = body;
    } catch (_) {
      // Leave the in-app alerts as they are.
    }
  }

  static Map<String, dynamic> _toMap(web.PushSubscription s) {
    String enc(String name) {
      final JSArrayBuffer? b = s.getKey(name);
      if (b == null) return '';
      return base64Url.encode(b.toDart.asUint8List()).replaceAll('=', '');
    }

    return <String, dynamic>{
      'endpoint': s.endpoint,
      'keys': <String, String>{'p256dh': enc('p256dh'), 'auth': enc('auth')},
    };
  }
}
