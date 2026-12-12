import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/features/academy/application/wasia_controller.dart';
import 'package:ar_rayaan/features/academy/domain/children_privacy.dart';
import 'package:ar_rayaan/features/academy/domain/lesson_grounding.dart';
import 'package:ar_rayaan/features/hadi/application/hadi_provider.dart';
import 'package:ar_rayaan/features/hadi/data/hosted_ai.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Wasia answers a child about one lesson through the owner's service under
/// the child rules, and only then. Nothing about the child is sent but an age
/// band, and every reply is checked before it is shown.
class _Fake implements HostedAi {
  _Fake({this.text = 'Alif is the first letter. It stands tall.', this.fail = false});
  final String text;
  final bool fail;
  final List<HostedAiRequest> requests = <HostedAiRequest>[];

  @override
  bool get isAvailable => true;

  @override
  Future<HostedAiReply> ask(HostedAiRequest request) async {
    requests.add(request);
    if (fail) throw const HostedAiCapReached();
    return HostedAiReply(text, removed: 0, checked: true);
  }
}

const LessonGrounding _lesson = LessonGrounding(
  id: 'alif',
  title: 'The letter Alif',
  text: 'Alif is the first letter of the Arabic alphabet. It stands straight '
      'like a tall stick.',
);

Future<ProviderContainer> _rig(
  _Fake fake, {
  bool childAi = true,
  String band = '5-8',
}) async {
  SharedPreferences.setMockInitialValues(<String, Object>{
    if (childAi) kWasiaChildLlmPref: true,
    if (childAi) kWasiaChildLlmVersionPref: kChildrenPrivacyVersion,
    'ar.family.active': 'c1',
    'ar.family.age_band.c1': band,
  });
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final ProviderContainer c = ProviderContainer(overrides: <Override>[
    sharedPreferencesProvider.overrideWithValue(prefs),
    hostedAiProvider.overrideWithValue(fake),
  ]);
  addTearDown(c.dispose);
  return c;
}

void main() {
  test('a child in a lesson is answered by the service, by age band', () async {
    final _Fake fake = _Fake();
    final ProviderContainer c = await _rig(fake);
    final String a = await c
        .read(wasiaControllerProvider.notifier)
        .ask('what is alif', lesson: _lesson);
    expect(a, 'Alif is the first letter. It stands tall.');
    expect(fake.requests, hasLength(1));
    final HostedAiRequest r = fake.requests.single;
    expect(r.mode, HostedMode.student);
    expect(r.ageBand, '5-8');
    expect(r.question, contains('THE LESSON IN FRONT OF THE STUDENT'));
    expect(r.question, contains('Student asks: what is alif'));
    expect(r.question, contains('tall stick'));
    expect(r.maxReplyChars, 700);
    final List<HadiMessage> m = c.read(wasiaControllerProvider).messages;
    expect(m.last.live, isTrue);
    expect(m.last.fromHadi, isTrue);
  });

  test('the reply is checked: a reference the lesson lacks is removed', () async {
    final _Fake fake = _Fake(
        text: 'Alif is the first letter. See Sahih Bukhari 1234 for more.');
    final ProviderContainer c = await _rig(fake);
    final String a = await c
        .read(wasiaControllerProvider.notifier)
        .ask('what is alif', lesson: _lesson);
    expect(a, isNot(contains('Bukhari 1234')));
    expect(a, contains(kWasiaRemovedNote));
  });

  test('a service that removed sentences is said to have', () async {
    final _Fake fake = _Fake(text: 'Alif is the first letter.');
    final ProviderContainer c = await _rig(fake);
    // Same reply, but the service reports a removal.
    final ProviderContainer c2 = ProviderContainer(overrides: <Override>[
      sharedPreferencesProvider
          .overrideWithValue(await SharedPreferences.getInstance()),
      hostedAiProvider.overrideWithValue(_Removing()),
    ]);
    addTearDown(c2.dispose);
    final String a = await c2
        .read(wasiaControllerProvider.notifier)
        .ask('what is alif', lesson: _lesson);
    expect(a, contains(kWasiaRemovedNote));
    expect(c, isNotNull);
  });

  test('when the service cannot answer, the lesson shelf does', () async {
    final _Fake fake = _Fake(fail: true);
    final ProviderContainer c = await _rig(fake);
    final String a = await c
        .read(wasiaControllerProvider.notifier)
        .ask('what is alif', lesson: _lesson);
    expect(a, contains('From this lesson'));
    final List<HadiMessage> m = c.read(wasiaControllerProvider).messages;
    // One question and one answer: the pending question was taken back.
    expect(m.where((HadiMessage x) => !x.fromHadi), hasLength(1));
    expect(m.last.live, isFalse);
  });

  test('never without the parent switch', () async {
    final _Fake fake = _Fake();
    final ProviderContainer c = await _rig(fake, childAi: false);
    await c
        .read(wasiaControllerProvider.notifier)
        .ask('what is alif', lesson: _lesson);
    expect(fake.requests, isEmpty);
  });

  test('never outside a lesson', () async {
    final _Fake fake = _Fake();
    final ProviderContainer c = await _rig(fake);
    await c.read(wasiaControllerProvider.notifier).ask('what is alif');
    expect(fake.requests, isEmpty);
  });

  test('never for a ruling', () async {
    final _Fake fake = _Fake();
    final ProviderContainer c = await _rig(fake);
    final String a = await c
        .read(wasiaControllerProvider.notifier)
        .ask('is it haram to skip prayer', lesson: _lesson);
    expect(fake.requests, isEmpty);
    expect(a, kWasiaNoRulings);
  });

  test('never for a parent', () async {
    final _Fake fake = _Fake();
    final ProviderContainer c = await _rig(fake);
    await c.read(wasiaParentControllerProvider.notifier).ask(
          'what is alif',
          persona: WasiaPersona.parent,
          parentVerified: true,
          lesson: _lesson,
        );
    expect(fake.requests, isEmpty);
  });

  test('a switch set under an older privacy text is not enough', () async {
    final _Fake fake = _Fake();
    final ProviderContainer c = await _rig(fake);
    final SharedPreferences p = await SharedPreferences.getInstance();
    await p.setInt(kWasiaChildLlmVersionPref, kChildrenPrivacyVersion - 1);
    await c
        .read(wasiaControllerProvider.notifier)
        .ask('what is alif', lesson: _lesson);
    expect(fake.requests, isEmpty);
  });

  test('what a child types about themselves is removed before sending',
      () async {
    final _Fake fake = _Fake();
    final ProviderContainer c = await _rig(fake);
    await c.read(wasiaControllerProvider.notifier).ask(
        'what is alif, mail me at sara@example.com or call 416 555 0199, I live at 12 Oak Street',
        lesson: _lesson);
    final String sent = fake.requests.single.question;
    expect(sent, isNot(contains('sara@example.com')));
    expect(sent, isNot(contains('555')));
    expect(sent, isNot(contains('Oak Street')));
    expect(sent, contains('what is alif'));
  });

  test('turning it off stops the service and records the choice', () async {
    final _Fake fake = _Fake();
    final ProviderContainer c = await _rig(fake);
    await WasiaController.setChildLlmAllowed(false);
    expect(await WasiaController.childLlmAsked(), isTrue);
    await c
        .read(wasiaControllerProvider.notifier)
        .ask('what is alif', lesson: _lesson);
    expect(fake.requests, isEmpty);
    await WasiaController.setChildLlmAllowed(true);
    expect(await WasiaController.childLlmConsentedNow(), isTrue);
  });

  test('a family never asked has no consent until a parent chooses', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    expect(await WasiaController.childLlmAsked(), isFalse);
    expect(await WasiaController.childLlmConsentedNow(), isFalse);
  });

  test('the notice owns the mistake', () {
    expect(kWasiaAiNotice, contains('mistake is ours'));
    expect(kWasiaAiNotice, contains('Qur’an'));
    expect(kWasiaAiNotice, contains('parent or a teacher'));
  });
}

class _Removing implements HostedAi {
  @override
  bool get isAvailable => true;
  @override
  Future<HostedAiReply> ask(HostedAiRequest request) async =>
      const HostedAiReply('Alif is the first letter.', removed: 1, checked: true);
}
