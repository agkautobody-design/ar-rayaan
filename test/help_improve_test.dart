import 'package:ar_rayaan/app/core/route_titles.dart';
import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/feedback/application/feedback_providers.dart';
import 'package:ar_rayaan/features/feedback/domain/feedback_kinds.dart';
import 'package:ar_rayaan/features/feedback/presentation/feedback_screen.dart';
import 'package:ar_rayaan/features/feedback/presentation/help_improve_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('feedback kinds round-trip by id and have hints', () {
    for (final FeedbackKind k in FeedbackKind.values) {
      expect(FeedbackKindInfo.fromId(k.id), k);
      expect(k.label, isNotEmpty);
      expect(k.hint, isNotEmpty);
    }
    expect(FeedbackKindInfo.fromId('nope'), isNull);
    expect(FeedbackKindInfo.fromId(null), isNull);
  });

  test('status labels are readable', () {
    expect(ideaStatusLabel('review'), 'Under review');
    expect(ideaStatusLabel('planned'), 'Planned');
    expect(ideaStatusLabel('done'), 'Done');
    expect(feedbackStatusLabel('new'), 'New');
    expect(feedbackStatusLabel('declined'), 'Won\u2019t do');
    expect(kFeedbackStatuses.first, 'new');
  });

  test('the Help improve routes have document titles', () {
    expect(RouteTitles.forPath('/help-improve'), 'Help improve · Ar-Rayaan');
    expect(RouteTitles.forPath('/help-improve/rate'),
        'Rate Ar-Rayaan · Ar-Rayaan');
    expect(RouteTitles.forPath('/help-improve/ideas'),
        'Ideas people want · Ar-Rayaan');
  });

  Future<void> pump(WidgetTester tester, Widget home,
      {required bool enabled}) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          feedbackEnabledProvider.overrideWithValue(enabled),
        ],
        child: MaterialApp(theme: AppTheme.dark(), home: home),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
  }

  testWidgets('Help improve shows its four doors when the cloud is there',
      (tester) async {
    await pump(tester, const HelpImproveScreen(), enabled: true);
    expect(find.byKey(const Key('help-rate')), findsOneWidget);
    expect(find.byKey(const Key('help-suggest')), findsOneWidget);
    expect(find.byKey(const Key('help-content')), findsOneWidget);
    expect(find.byKey(const Key('help-ideas')), findsOneWidget);
  });

  testWidgets('Help improve says so when this build has no cloud',
      (tester) async {
    await pump(tester, const HelpImproveScreen(), enabled: false);
    expect(find.byKey(const Key('help-rate')), findsNothing);
  });

  testWidgets('the suggest form opens on the chosen kind', (tester) async {
    await pump(
        tester, const FeedbackScreen(initialKind: FeedbackKind.content),
        enabled: true);
    expect(find.byKey(const Key('feedback-kind-content')), findsOneWidget);
    expect(find.byKey(const Key('feedback-kind-rating')), findsNothing);
    final ChoiceChip chip = tester
        .widget<ChoiceChip>(find.byKey(const Key('feedback-kind-content')));
    expect(chip.selected, isTrue);
  });

  testWidgets('the rating screen has five stars and a send button',
      (tester) async {
    await pump(tester, const RateAppScreen(), enabled: true);
    for (int i = 1; i <= 5; i++) {
      expect(find.byKey(Key('rate-star-$i')), findsOneWidget);
    }
    expect(find.byKey(const Key('rate-send')), findsOneWidget);
  });
}
