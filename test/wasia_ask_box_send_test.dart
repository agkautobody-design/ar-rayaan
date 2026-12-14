import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/academy/application/wasia_controller.dart';
import 'package:ar_rayaan/features/academy/presentation/wasia_lessons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Counts questions instead of answering them.
class _Fake extends WasiaController {
  _Fake(super.ref);
  final List<String> asked = <String>[];

  @override
  Future<String> ask(String question,
      {WasiaPersona persona = WasiaPersona.student,
      bool parentVerified = false,
      int? hereLetterLesson,
      dynamic lesson}) async {
    asked.add(question);
    return 'ok';
  }
}

void main() {
  late _Fake fake;

  Future<void> pump(WidgetTester tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences sp = await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(ProviderScope(
      overrides: <Override>[
        sharedPreferencesProvider.overrideWithValue(sp),
        wasiaControllerProvider.overrideWith((Ref ref) => fake = _Fake(ref)),
      ],
      child: MaterialApp(
        theme: AppTheme.dark(),
        home: const Scaffold(body: SingleChildScrollView(child: WasiaAskBox())),
      ),
    ));
    await tester.pump();
  }

  testWidgets('Enter sends the question once and clears the field',
      (WidgetTester tester) async {
    await pump(tester);
    await tester.enterText(find.byKey(const Key('wasia-ask-field')), 'what is alif');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pump();
    expect(fake.asked, <String>['what is alif']);
    expect(
      tester.widget<TextField>(find.byKey(const Key('wasia-ask-field'))).controller!.text,
      isEmpty,
    );
  });

  testWidgets('the send button still sends, at least 48x48',
      (WidgetTester tester) async {
    await pump(tester);
    await tester.enterText(find.byKey(const Key('wasia-ask-field')), 'ba or ta');
    final Size s = tester.getSize(find.byKey(const Key('wasia-ask-send')));
    expect(s.width, greaterThanOrEqualTo(48));
    expect(s.height, greaterThanOrEqualTo(48));
    await tester.tap(find.byKey(const Key('wasia-ask-send')));
    await tester.pump();
    expect(fake.asked, <String>['ba or ta']);
  });

  testWidgets('empty Enter sends nothing', (WidgetTester tester) async {
    await pump(tester);
    await tester.tap(find.byKey(const Key('wasia-ask-field')));
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pump();
    expect(fake.asked, isEmpty);
  });
}
