import 'package:ar_rayaan/features/hadi/grounding/hadi_trust.dart';
import 'package:ar_rayaan/features/hadi/presentation/hadi_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// Hādi says, under every reply, what was checked and that a mistake is ours.
/// It must never claim more than a program can show.
void main() {
  test('the notice owns the mistake and does not blame the sources', () {
    final String n = HadiAccountability.notice;
    expect(n, contains('mistake is ours'));
    expect(n, contains('Qur’an'));
    expect(n, contains('Sunnah'));
    expect(n, contains('Report'));
    expect(n, contains('qualified scholar'));
  });

  test('no line ever says a reply is verified, correct or authentic', () {
    for (final HadiTrust t in HadiTrust.values) {
      final String line = HadiAccountability.line(t)!.toLowerCase();
      // "verified" may appear only as "not verified".
      expect(RegExp(r'(?<!not )\bverified\b').hasMatch(line), isFalse,
          reason: '$t');
      expect(line, isNot(contains('is correct')), reason: '$t');
      expect(line, isNot(contains('guaranteed')), reason: '$t');
      expect(line, isNot(contains('authentic')), reason: '$t');
    }
  });

  test('live replies are labelled by what the checks did', () {
    expect(
      HadiAccountability.forLive(changed: false, sources: <String>['q:2:255']),
      HadiTrust.liveChecked,
    );
    expect(
      HadiAccountability.forLive(changed: false, sources: const <String>[]),
      HadiTrust.liveUnchecked,
    );
    // Anything removed outranks a matching reference left in the reply.
    expect(
      HadiAccountability.forLive(changed: true, sources: <String>['q:2:255']),
      HadiTrust.livePartly,
    );
    expect(
      HadiAccountability.forLive(changed: true, sources: const <String>[]),
      HadiTrust.livePartly,
    );
  });

  test('an unknown trust has no line but the notice still shows', () {
    expect(HadiAccountability.line(null), isNull);
  });

  testWidgets('the note shows the line and the notice together',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: HadiAccountabilityNote(trust: HadiTrust.liveUnchecked),
      ),
    ));
    expect(find.textContaining('general knowledge'), findsOneWidget);
    expect(find.textContaining('mistake is ours'), findsOneWidget);
  });

  testWidgets('with no trust known the notice still shows',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: HadiAccountabilityNote()),
    ));
    expect(find.textContaining('mistake is ours'), findsOneWidget);
  });
}
