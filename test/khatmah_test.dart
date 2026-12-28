import 'package:ar_rayaan/app/core/sound/sound_services.dart'
    show kSurahAyahCounts;
import 'package:ar_rayaan/features/quran/domain/khatmah.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the ayah counts add up to the whole Qur\u2019an', () {
    expect(kSurahAyahCounts.reduce((int a, int b) => a + b), kQuranAyahTotal);
  });

  test('ayat reached: opened surahs count up to their saved place', () {
    expect(ayahsReached(<int, int>{}, kSurahAyahCounts), 0);
    expect(ayahsReached(<int, int>{1: 7, 2: 100}, kSurahAyahCounts), 107);
    // A place past the end of a surah counts as the whole surah.
    expect(ayahsReached(<int, int>{1: 99}, kSurahAyahCounts), 7);
    expect(
      ayahsReached(<int, int>{
        for (int s = 1; s <= 114; s++) s: 9999,
      }, kSurahAyahCounts),
      kQuranAyahTotal,
    );
  });

  test('a 30 day plan asks for about 208 ayat a day at the start', () {
    final KhatmahPlan p = KhatmahPlan(start: DateTime(2026, 12, 1), days: 30);
    final KhatmahStatus s = khatmahStatus(
      plan: p,
      reached: 0,
      now: DateTime(2026, 12, 1, 9),
    );
    expect(s.daysLeft, 30);
    expect(s.perDay, 208);
    expect(s.onPace, isTrue, reason: 'day 0 expects nothing yet');
    expect(p.finishDate, DateTime(2026, 12, 31));
  });

  test('being behind raises the daily size and clears when caught up', () {
    final KhatmahPlan p = KhatmahPlan(start: DateTime(2026, 12, 1), days: 30);
    final DateTime now = DateTime(2026, 12, 16);
    final KhatmahStatus behind = khatmahStatus(plan: p, reached: 1000, now: now);
    expect(behind.onPace, isFalse);
    expect(behind.perDay, greaterThan(208));
    final KhatmahStatus ahead = khatmahStatus(plan: p, reached: 4000, now: now);
    expect(ahead.onPace, isTrue);
  });

  test('finished plan asks for nothing', () {
    final KhatmahPlan p = KhatmahPlan(start: DateTime(2026, 12, 1), days: 30);
    final KhatmahStatus s = khatmahStatus(
      plan: p,
      reached: kQuranAyahTotal,
      now: DateTime(2027, 2, 1),
    );
    expect(s.finished, isTrue);
    expect(s.perDay, 0);
    expect(s.daysLeft, 0);
  });

  test('plan survives a round trip and rejects junk', () {
    final KhatmahPlan p = KhatmahPlan(start: DateTime(2026, 12, 1, 15), days: 60);
    final KhatmahPlan? back = KhatmahPlan.fromJson(p.toJson());
    expect(back!.days, 60);
    expect(back.start, DateTime(2026, 12, 1));
    expect(KhatmahPlan.fromJson(null), isNull);
    expect(KhatmahPlan.fromJson(<String, Object>{'start': 'x', 'days': 5}), isNull);
    expect(KhatmahPlan.fromJson(<String, Object>{'start': '2026-12-01', 'days': 0}), isNull);
  });
}
