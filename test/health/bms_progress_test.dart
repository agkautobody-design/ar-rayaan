import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/features/academy/domain/spaced_repetition.dart';
import 'package:ar_rayaan/features/body_mind_soul/application/bms_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What the module remembers, and that it survives a restart.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<(ProviderContainer, SharedPreferences)> make([
    Map<String, Object> values = const <String, Object>{},
  ]) async {
    SharedPreferences.setMockInitialValues(values);
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final ProviderContainer c = ProviderContainer(
      overrides: <Override>[sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(c.dispose);
    return (c, prefs);
  }

  final DateTime now = DateTime(2026, 12, 4, 9);

  test('starts empty', () async {
    final (ProviderContainer c, _) = await make();
    final BmsProgress p = c.read(bmsProgressProvider);
    expect(p.read, isEmpty);
    expect(p.habits, isEmpty);
    expect(p.due(now), isEmpty);
    expect(p.activeDaysInWeek(now), 0);
  });

  test('reading, quiz score, course days and habits are kept', () async {
    final (ProviderContainer c, SharedPreferences prefs) = await make();
    final BmsProgressNotifier n = c.read(bmsProgressProvider.notifier);
    n.markRead('honey');
    n.recordQuiz('honey', 2);
    n.recordQuiz('honey', 1); // a lower score never replaces the best
    n.setCourseDay(3, true);
    n.toggleHabit('miswak');
    final BmsProgress p = c.read(bmsProgressProvider);
    expect(p.read, <String>{'honey'});
    expect(p.best['honey'], 2);
    expect(p.courseDone, <int>{3});
    expect(p.habits, <String>{'miswak'});

    // A new container over the same preferences reads the same state back.
    final ProviderContainer again = ProviderContainer(
      overrides: <Override>[sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(again.dispose);
    final BmsProgress q = again.read(bmsProgressProvider);
    expect(q.read, <String>{'honey'});
    expect(q.best['honey'], 2);
    expect(q.courseDone, <int>{3});
    expect(q.habits, <String>{'miswak'});
  });

  test('a habit toggles off and a course day can be undone', () async {
    final (ProviderContainer c, _) = await make();
    final BmsProgressNotifier n = c.read(bmsProgressProvider.notifier);
    n.toggleHabit('miswak');
    n.toggleHabit('miswak');
    expect(c.read(bmsProgressProvider).habits, isEmpty);
    n.setCourseDay(1, true);
    n.setCourseDay(1, false);
    expect(c.read(bmsProgressProvider).courseDone, isEmpty);
  });

  test('a right answer comes back later than a wrong one', () async {
    final (ProviderContainer c, _) = await make();
    final BmsProgressNotifier n = c.read(bmsProgressProvider.notifier);
    n.gradeCard('honey', 0, true, now);
    n.gradeCard('honey', 1, false, now);
    final Map<String, ReviewCard> cards = c.read(bmsProgressProvider).cards;
    expect(cards.length, 2);
    final ReviewCard right = cards['honey.0']!;
    final ReviewCard wrong = cards['honey.1']!;
    expect(right.dueDate.isAfter(now), isTrue);
    expect(right.dueDate.isAfter(wrong.dueDate), isTrue);
  });

  test('cards come due and are listed oldest first', () async {
    final (ProviderContainer c, _) = await make();
    final BmsProgressNotifier n = c.read(bmsProgressProvider.notifier);
    n.gradeCard('honey', 0, false, now);
    n.gradeCard('dates', 2, false, now.subtract(const Duration(days: 3)));
    final BmsProgress p = c.read(bmsProgressProvider);
    final List<ReviewCard> due = p.due(now.add(const Duration(days: 30)));
    expect(due.length, 2);
    expect(due.first.wordKey, 'dates.2');
  });

  test('ticks are per day, never a streak, and old days are dropped', () async {
    final (ProviderContainer c, _) = await make();
    final BmsProgressNotifier n = c.read(bmsProgressProvider.notifier);
    n.toggleTick('miswak', now);
    expect(c.read(bmsProgressProvider).ticked('miswak', now), isTrue);
    expect(c.read(bmsProgressProvider).ticked('miswak', now.add(const Duration(days: 1))),
        isFalse);
    expect(c.read(bmsProgressProvider).activeDaysInWeek(now), 1);
    n.toggleTick('miswak', now);
    expect(c.read(bmsProgressProvider).ticked('miswak', now), isFalse);
    expect(c.read(bmsProgressProvider).activeDaysInWeek(now), 0);

    n.toggleTick('miswak', now.subtract(const Duration(days: 2)));
    n.toggleTick('miswak', now);
    expect(c.read(bmsProgressProvider).activeDaysInWeek(now), 2);
    // Forty days later the first two have dropped off.
    n.toggleTick('miswak', now.add(const Duration(days: 40)));
    expect(c.read(bmsProgressProvider).ticks.length, 1);
  });

  group('codec', () {
    test('a review card survives a round trip', () {
      final ReviewCard card = ReviewCard(
        wordKey: 'honey.0',
        easiness: 2.1,
        intervalDays: 4,
        repetitions: 2,
        dueDate: now,
        stability: 3.5,
        difficulty: 5.0,
        lastReviewed: now.subtract(const Duration(days: 4)),
        lapses: 1,
      );
      final Map<String, ReviewCard> back =
          BmsCodec.decodeCards(BmsCodec.encodeCards(<String, ReviewCard>{'honey.0': card}));
      final ReviewCard r = back['honey.0']!;
      expect(r.wordKey, 'honey.0');
      expect(r.intervalDays, 4);
      expect(r.repetitions, 2);
      expect(r.dueDate, now);
      expect(r.stability, 3.5);
      expect(r.difficulty, 5.0);
      expect(r.lastReviewed, now.subtract(const Duration(days: 4)));
      expect(r.lapses, 1);
    });

    test('damaged stored data is ignored, not fatal', () {
      expect(BmsCodec.decodeCards('not json'), isEmpty);
      expect(BmsCodec.decodeCards('[1,2]'), isEmpty);
      expect(BmsCodec.decodeCards(null), isEmpty);
      expect(BmsCodec.decodeTicks('{"a": 5}'), isEmpty);
      expect(BmsCodec.decodeBest('oops'), isEmpty);
      expect(BmsCodec.decodeCards('{"x": {"d": "not a date"}}'), isEmpty);
    });

    test('date keys are zero-padded', () {
      expect(BmsKeys.dateKey(DateTime(2026, 1, 5)), '2026-01-05');
    });
  });
}
