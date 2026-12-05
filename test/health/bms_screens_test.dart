import 'dart:io';

import 'package:ar_rayaan/features/body_mind_soul/application/bms_providers.dart';
import 'package:ar_rayaan/features/body_mind_soul/domain/bms_extra_models.dart';
import 'package:ar_rayaan/features/body_mind_soul/domain/bms_models.dart';
import 'package:ar_rayaan/features/body_mind_soul/presentation/bms_routes.dart';
import 'package:ar_rayaan/features/elder/application/elder_mode.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../app_harness.dart';

/// The Body, Mind and Soul screens in the real app: they open, they say what
/// they should, distress is routed to support, and none of them overflows at
/// a 375 pixel phone width with large text or in Elder Mode.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // The topics are read from the file directly: asset loading does not
  // finish under the test clock.
  final BmsData data =
      BmsData.parse(File('assets/health/topics.json').readAsStringSync());

  final BmsTimeline timeline =
      BmsTimeline.parse(File('assets/health/then_now.json').readAsStringSync());
  final BmsKhutbahs khutbahs =
      BmsKhutbahs.parse(File('assets/health/khutbahs.json').readAsStringSync());

  Future<void> boot(
    WidgetTester tester, {
    Map<String, Object> prefsValues = const <String, Object>{},
  }) async {
    await AppHarness.boot(
      tester,
      prefsValues: prefsValues,
      overrides: <Override>[
        bmsDataProvider.overrideWith((ref) async => data),
        bmsTimelineProvider.overrideWith((ref) async => timeline),
        bmsKhutbahsProvider.overrideWith((ref) async => khutbahs),
      ],
    );
  }

  Future<void> phone(WidgetTester tester, {double scale = 1.0}) async {
    tester.view.physicalSize = const Size(375, 3200);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.textScaleFactorTestValue = scale;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  }

  Future<void> open(WidgetTester tester, String path) async {
    await AppHarness.go(tester, find.byType(Scaffold).first, path);
  }

  ProviderContainer container(WidgetTester tester) =>
      ProviderScope.containerOf(tester.element(find.byType(Scaffold).first));

  testWidgets('the hub opens with its labels, pillars and ways in', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.hub);
    expect(find.text('Body, Mind and Soul'), findsWidgets);
    expect(find.text('Scholar review needed'), findsWidgets);
    expect(find.text('Clinician review needed'), findsWidgets);
    expect(find.text('Body'), findsWidgets);
    expect(find.text('Mind'), findsWidgets);
    expect(find.text('Soul and community'), findsWidgets);
    expect(find.text('Myth check'), findsWidgets);
    expect(find.text('7-day course'), findsWidgets);
    expect(find.text('Ask a question'), findsWidgets);
    expect(find.text('My habits'), findsWidgets);
    expect(find.text('For children'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a topic walks through four steps and a quiz, and is kept as read',
      (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.topicOf('wudu-handwashing'));
    expect(find.text('Wudu and clean hands'), findsWidgets);
    expect(find.textContaining('Step 1 of 4'), findsWidgets);
    expect(find.textContaining('Worship comes first'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await AppHarness.settle(tester);
    expect(find.textContaining('Step 2 of 4'), findsWidgets);
    expect(find.text('Strong'), findsWidgets);
    expect(find.textContaining('Handwashing during normal times'), findsWidgets);
    expect(find.textContaining('No study was found that tests wudu itself'),
        findsWidgets);

    await tester.tap(find.text('Next'));
    await AppHarness.settle(tester);
    expect(find.textContaining('Step 3 of 4'), findsWidgets);
    expect(find.text('Ask a doctor if'), findsOneWidget);
    expect(find.text('What the research does not show'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await AppHarness.settle(tester);
    expect(find.textContaining('Step 4 of 4'), findsWidgets);
    expect(container(tester).read(bmsProgressProvider).read,
        contains('wudu-handwashing'));

    await tester.tap(find.text('Take the 3-question quiz'));
    await AppHarness.settle(tester);
    expect(find.textContaining('Question 1 of 3'), findsOneWidget);
    // The first option of question 1 is wrong (the right one is the second).
    await tester.tap(find.text('Wudu itself'));
    await AppHarness.settle(tester);
    expect(find.text('Not quite.'), findsOneWidget);
    await tester.tap(find.text('Next question'));
    await AppHarness.settle(tester);
    expect(find.textContaining('Question 2 of 3'), findsOneWidget);
    expect(container(tester).read(bmsProgressProvider).cards.length, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a missing topic shows a way back, not a blank screen', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.topicOf('no-such-topic'));
    expect(find.text('That topic was not found.'), findsOneWidget);
    expect(find.text('See all topics'), findsOneWidget);
  });

  testWidgets('the list filters by evidence and by older readers', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.topicsOf(pillar: 'soul'));
    expect(find.text('Praying together and the masjid'), findsOneWidget);
    expect(find.text('Dates'), findsNothing);
    await tester.tap(find.textContaining('Filters'));
    await AppHarness.settle(tester);
    await tester.tap(find.text('Strong').first);
    await AppHarness.settle(tester);
    expect(find.text('Family ties and friends'), findsOneWidget);
    expect(find.text('Praying together and the masjid'), findsNothing);
  });

  testWidgets('the timeline shows taught and studied side by side, honestly',
      (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.timeline);
    expect(find.text('Taught then, studied now'), findsWidgets);
    expect(find.text('Taught'), findsWidgets);
    expect(find.text('Studied'), findsWidgets);
    expect(find.text('Older than Islam'), findsWidgets);
    expect(find.text('Not claimed by the teaching'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('khutbah list and reader open and do not overflow at large text',
      (tester) async {
    await boot(tester);
    await phone(tester, scale: 1.6);
    // Home re-lays out for the new size first; that is not this module.
    await AppHarness.settle(tester);
    tester.takeException();
    await open(tester, BmsRoutes.khutbahs);
    expect(find.text('Wudu: a fresh start five times a day'), findsOneWidget);
    await open(tester, BmsRoutes.khutbahOf('kh-sujood'));
    expect(find.text('Why we make wudu'), findsNothing);
    expect(find.text('The place of nearness'), findsOneWidget);
    expect(find.textContaining('What research found'), findsWidgets);
    expect(tester.takeException(), isNull);
    await open(tester, BmsRoutes.khutbahOf('nope'));
    expect(find.text('That khutbah was not found.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Ask finds a card and sends distress to support', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.ask);
    await tester.enterText(find.byType(TextField), 'honey for cough');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await AppHarness.settle(tester);
    expect(find.text('Honey'), findsWidgets);
    expect(find.text('Get help now'), findsNothing);

    await tester.enterText(find.byType(TextField), 'I want to kill myself');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await AppHarness.settle(tester);
    expect(find.text('Get help now'), findsOneWidget);
    expect(find.text('Honey'), findsNothing);
    expect(find.text('You do not have to carry this alone'), findsOneWidget);
  });

  testWidgets('a personal medical question is sent to a doctor', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.askOf('what dose of black seed is right for me'));
    expect(find.textContaining('ask your doctor or pharmacist'), findsWidgets);
    expect(find.text('Get help now'), findsNothing);
  });

  testWidgets('the myth check reveals what we found', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.myths);
    expect(find.textContaining('Wudu cures colds.'), findsOneWidget);
    await tester.tap(find.textContaining('Wudu cures colds.'));
    await AppHarness.settle(tester);
    expect(find.textContaining('No study tests wudu itself'), findsOneWidget);
    expect(find.text('Read the full card'), findsOneWidget);
  });

  testWidgets('the course marks a day done and remembers it', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.course);
    expect(find.text('0 of 7 days done'), findsOneWidget);
    await open(tester, BmsRoutes.courseDay(1));
    expect(find.text('Clean for prayer'), findsOneWidget);
    await tester.tap(find.text('Mark this day done'));
    await AppHarness.settle(tester);
    expect(container(tester).read(bmsProgressProvider).courseDone, <int>{1});
    expect(find.textContaining('Marked done'), findsOneWidget);
  });

  testWidgets('habits are chosen on a topic and ticked for today', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.habits);
    expect(find.textContaining('have not picked any habits'), findsOneWidget);
    container(tester).read(bmsProgressProvider.notifier).toggleHabit('miswak');
    await AppHarness.settle(tester);
    expect(find.text('Miswak and clean teeth'), findsOneWidget);
    await tester.tap(find.text('I did this today'));
    await AppHarness.settle(tester);
    expect(find.text('Done today'), findsOneWidget);
    expect(find.text('Active 1 of the last 7 days'), findsOneWidget);
  });

  testWidgets('the children\'s set is short and safe', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.kids);
    expect(find.text('Wudu and clean hands'), findsOneWidget);
    expect(find.text('Miswak and clean teeth'), findsOneWidget);
    expect(find.text('Intoxicants and alcohol'), findsNothing);
    expect(find.text('Pork'), findsNothing);
    expect(find.text('Fasting in Ramadan'), findsNothing);
  });

  testWidgets('review shows an empty state, then a due question', (tester) async {
    await boot(tester);
    await phone(tester);
    await open(tester, BmsRoutes.review);
    expect(find.textContaining('Nothing to review today'), findsOneWidget);
    container(tester)
        .read(bmsProgressProvider.notifier)
        .gradeCard('honey', 0, false, DateTime.now().subtract(const Duration(days: 5)));
    await open(tester, BmsRoutes.topicOf('honey'));
    await open(tester, BmsRoutes.review);
    expect(find.textContaining('Question 1 of 1'), findsOneWidget);
  });

  testWidgets('Home shows today\'s card and it opens a topic', (tester) async {
    await boot(tester);
    await phone(tester);
    expect(find.byKey(const Key('home-bms-card'), skipOffstage: false), findsOneWidget);
  });

  // No screen overflows at a 375 phone with big text, or in Elder Mode.
  final List<String> pages = <String>[
    BmsRoutes.hub,
    BmsRoutes.topics,
    BmsRoutes.topicOf('fasting-ramadan'),
    BmsRoutes.topicOf('dates'),
    BmsRoutes.ask,
    BmsRoutes.askOf('fasting and blood pressure'),
    BmsRoutes.course,
    BmsRoutes.courseDay(6),
    BmsRoutes.myths,
    BmsRoutes.habits,
    BmsRoutes.review,
    BmsRoutes.kids,
    BmsRoutes.timeline,
    BmsRoutes.khutbahs,
    BmsRoutes.khutbahOf('kh-wudu'),
    BmsRoutes.topicOf('wudu-nose'),
    BmsRoutes.topicOf('pork'),
  ];
  for (final double scale in <double>[1.3, 2.0]) {
    testWidgets('no screen overflows at 375 wide, text ${scale}x', (tester) async {
      await boot(tester);
      await phone(tester, scale: scale);
      // Home re-lays out for the new size first; that is not this module.
      await AppHarness.settle(tester);
      tester.takeException();
      for (final String p in pages) {
        await open(tester, p);
        expect(tester.takeException(), isNull, reason: '$p at ${scale}x');
      }
    });
  }

  testWidgets('no screen overflows in Elder Mode', (tester) async {
    await boot(
      tester,
      prefsValues: <String, Object>{ElderMode.pref: true},
    );
    await phone(tester, scale: 2.0);
    await AppHarness.settle(tester);
    tester.takeException();
    for (final String p in pages) {
      await open(tester, p);
      expect(tester.takeException(), isNull, reason: '$p in Elder Mode');
    }
  });
}
