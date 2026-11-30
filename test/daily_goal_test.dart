import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/features/academy/domain/daily_goal.dart';
import 'package:ar_rayaan/features/academy/domain/fsrs.dart';
import 'package:ar_rayaan/features/academy/domain/spaced_repetition.dart';
import 'package:ar_rayaan/features/academy/presentation/widgets/daily_goal_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

ReviewLogEntry _e(DateTime at) => ReviewLogEntry(
      cardId: 'c',
      grade: ReviewGrade.good,
      at: at,
      scheduledDays: 1,
    );

void main() {
  final DateTime now = DateTime(2026, 11, 30, 14);

  group('DailyGoal logic', () {
    test('clamp keeps 0..3 and defaults to 1', () {
      expect(DailyGoal.clamp(null), 1);
      expect(DailyGoal.clamp(-4), 0);
      expect(DailyGoal.clamp(0), 0);
      expect(DailyGoal.clamp(2), 2);
      expect(DailyGoal.clamp(3), 3);
      expect(DailyGoal.clamp(99), 3);
    });

    test('lesson tally counts today and restarts on a new day', () {
      String? raw;
      expect(DailyGoal.lessonsToday(raw, now), 0);
      raw = DailyGoal.addLesson(raw, now);
      raw = DailyGoal.addLesson(raw, now);
      expect(DailyGoal.lessonsToday(raw, now), 2);
      expect(DailyGoal.lessonsToday(raw, DateTime(2026, 12, 1)), 0);
      raw = DailyGoal.addLesson(raw, DateTime(2026, 12, 1));
      expect(DailyGoal.lessonsToday(raw, DateTime(2026, 12, 1)), 1);
      expect(DailyGoal.lessonsToday('garbage', now), 0);
    });

    test('review answers group into sittings, today only', () {
      final List<ReviewLogEntry> log = <ReviewLogEntry>[
        _e(DateTime(2026, 11, 29, 20)),
        _e(DateTime(2026, 11, 30, 9)),
        _e(DateTime(2026, 11, 30, 9, 10)),
        _e(DateTime(2026, 11, 30, 9, 20)),
        _e(DateTime(2026, 11, 30, 18)),
      ];
      expect(DailyGoal.reviewSittingsToday(log, now), 2);
      expect(DailyGoal.reviewSittingsToday(<ReviewLogEntry>[], now), 0);
    });

    test('todayCount adds lessons and sittings from prefs', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{
        DailyGoal.tallyKey: DailyGoal.addLesson(null, now),
        ReviewLog.prefKey: ReviewLog.encode(<ReviewLogEntry>[_e(now)]),
      });
      final SharedPreferences p = await SharedPreferences.getInstance();
      expect(DailyGoal.todayCount(p, now), 2);
    });

    test('progress text is gentle', () {
      expect(DailyGoal.progressText(1, 2),
          'Today: 1 of 2 · a small step is enough, in shaa Allah');
      expect(DailyGoal.progressText(0, 1), contains('0 of 1'));
      expect(DailyGoal.progressText(3, 2), isNot(contains('of')));
      expect(DailyGoal.progressText(0, 0), 'Daily goal is off');
      for (final String s in <String>[
        DailyGoal.progressText(0, 3),
        DailyGoal.progressText(2, 1),
        DailyGoal.progressText(0, 0),
      ]) {
        final String l = s.toLowerCase();
        for (final String bad in <String>[
          'lost', 'missed', 'broke', 'fail', 'behind', 'point', 'score',
        ]) {
          expect(l.contains(bad), isFalse, reason: '$s has $bad');
        }
      }
    });
  });

  group('DailyGoalCard', () {
    Future<SharedPreferences> pump(WidgetTester t,
        {Map<String, Object>? prefs}) async {
      SharedPreferences.setMockInitialValues(prefs ?? <String, Object>{});
      final SharedPreferences sp = await SharedPreferences.getInstance();
      await t.pumpWidget(ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(sp)],
        child: MaterialApp(
          home: Scaffold(body: Center(child: DailyGoalCard(now: now))),
        ),
      ));
      return sp;
    }

    testWidgets('shows the default goal and changes it', (WidgetTester t) async {
      final SharedPreferences sp = await pump(t, prefs: <String, Object>{
        DailyGoal.tallyKey: DailyGoal.addLesson(null, now),
      });
      expect(find.textContaining('Today: 1'), findsOneWidget);
      await t.tap(find.byKey(const ValueKey<String>('daily-goal-change')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const ValueKey<String>('daily-goal-opt-2')));
      await t.pumpAndSettle();
      expect(find.textContaining('1 of 2'), findsOneWidget);
      expect(sp.getInt(DailyGoal.prefKey), 2);
    });

    testWidgets('can be switched off', (WidgetTester t) async {
      await pump(t, prefs: <String, Object>{DailyGoal.prefKey: 0});
      expect(find.text('Daily goal is off'), findsOneWidget);
      expect(find.text('Set a goal'), findsOneWidget);
    });
  });
}
