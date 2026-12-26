import 'package:ar_rayaan/features/hadi/data/hadi_script_bridge.dart';
import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Arabic and Urdu topic words become the English question', () {
    expect(HadiScriptBridge.toEnglish('كيف أتوضأ'), 'how do i make wudu');
    expect(HadiScriptBridge.toEnglish('ما هي الزكاة؟'), 'what is zakat');
    expect(HadiScriptBridge.toEnglish('نماز کیسے پڑھیں'), 'how do i pray');
    expect(HadiScriptBridge.toEnglish('كيف اؤدي الحج'), isNotNull);
  });

  test('a short stem is a whole word, not part of another word', () {
    expect(HadiScriptBridge.toEnglish('ما حكم الحجاب'), isNull);
    expect(HadiScriptBridge.toEnglish('ما حكم الصلاة بدون وضوء'), isNull);
  });

  test('an unknown Arabic message is still not routed', () {
    expect(HadiScriptBridge.toEnglish('مرحبا كيف حالك'), isNull);
  });

  test('Hadi answers the wudu question written in Arabic from the shelf',
      () async {
    final String a =
        await const OfflineHadiProvider().ask('كيف أتوضأ', const []);
    expect(a.toLowerCase(), contains('wudu'));
    expect(a, isNot(contains('write')));
  });
}
