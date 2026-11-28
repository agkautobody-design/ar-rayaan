import 'package:ar_rayaan/features/academy/application/family_service.dart';
import 'package:ar_rayaan/features/games/data/online_access.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  test('a device with no child profiles may play online', () async {
    final OnlineVerdict v = await OnlineAccess().check();
    expect(v.blocked, isFalse);
    expect(v.needsParent, isFalse);
  });

  test('a child profile may play online with no switch and no parent check',
      () async {
    final FamilyService f = FamilyService();
    final String id = await f.addChild('Amal');
    await f.setActiveChild(id);
    final OnlineVerdict v = await OnlineAccess().check();
    expect(v.blocked, isFalse);
    expect(v.needsParent, isFalse);
  });

  test('children on the device but nobody chosen is not stopped either',
      () async {
    final FamilyService f = FamilyService();
    await f.addChild('Amal');
    await f.clearActiveChild();
    final OnlineVerdict v = await OnlineAccess().check();
    expect(v.blocked, isFalse);
    expect(v.needsParent, isFalse);
  });
}
