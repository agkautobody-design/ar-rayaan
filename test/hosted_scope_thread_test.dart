import 'package:flutter_test/flutter_test.dart';
import 'package:ar_rayaan/features/hadi/data/hosted_ai.dart';
import 'package:ar_rayaan/features/hadi/application/hadi_provider.dart';

void main() {
  const String q = 'what are the differences and why are their beliefs different?';
  final List<HadiMessage> thread = <HadiMessage>[
    const HadiMessage(
        fromHadi: false,
        text: 'is it the same God as the Jews and Christians?'),
    const HadiMessage(fromHadi: true, text: 'Muslims hold that...'),
  ];

  test('a bare follow-up counts when the thread was about faith', () {
    expect(isHostedScope(q), isFalse);
    expect(isHostedScopeInThread(q, thread), isTrue);
    expect(isComparativeInThread(q, thread), isTrue);
  });

  test('a bare question with no such thread stays out', () {
    expect(isHostedScopeInThread(q, const <HadiMessage>[]), isFalse);
    expect(isComparativeInThread(q, const <HadiMessage>[]), isFalse);
  });

  test('everyday questions run under the general rules', () {
    expect(hostedModeFor('how do I get a stain out of a shirt?', const <HadiMessage>[]), HostedMode.general);
    expect(hostedModeFor('what is zakat?', const <HadiMessage>[]), HostedMode.islam);
    expect(hostedModeFor('what does Adonai mean?', const <HadiMessage>[]), HostedMode.comparative);
    expect(hostedModeFor(q, thread), HostedMode.comparative);
  });
}
