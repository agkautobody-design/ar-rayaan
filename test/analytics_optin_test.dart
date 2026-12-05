// Usage statistics are off until the person switches them on, and the choice
// is saved. The privacy page says so.
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ar_rayaan/app/analytics.dart';
import 'package:ar_rayaan/features/legal/presentation/legal_screens.dart';

void main() {
  test('off by default, saved when switched on and off', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences p = await SharedPreferences.getInstance();
    expect(p.getBool(AppAnalytics.optInPref), isNull);
    AppAnalytics.configure(p);
    await AppAnalytics.setEnabled(p, true);
    expect(p.getBool(AppAnalytics.optInPref), isTrue);
    await AppAnalytics.setEnabled(p, false);
    expect(p.getBool(AppAnalytics.optInPref), isFalse);
    // Logging while off must never throw.
    AppAnalytics.logScreenView('x');
  });

  test('privacy policy discloses optional usage statistics', () {
    final String all = kPrivacySections
        .map((LegalSection s) => '${s.heading} ${s.body}')
        .join(' ');
    expect(all, contains('Anonymous usage statistics'));
    expect(all, contains('off unless you switch it on'));
  });
}
