/// A khatmah is reading the whole Qur'an once. This is the plain arithmetic
/// behind the Qur'an screen's khatmah card: how far a person has got, and the
/// size of a daily reading that finishes by their chosen date. No pressure and
/// no counting of missed days; being behind only changes the suggested size.
library;

import 'dart:math' as math;

/// Total ayat in the Qur'an (standard Madani numbering).
const int kQuranAyahTotal = 6236;

/// The finish times offered, in days.
const List<int> kKhatmahChoices = <int>[30, 60, 90, 180];

class KhatmahPlan {
  const KhatmahPlan({required this.start, required this.days});

  /// The day the plan began (time of day is ignored).
  final DateTime start;

  /// How many days the person gave themselves.
  final int days;

  DateTime get finishDate => _day(start).add(Duration(days: days));

  Map<String, Object> toJson() => <String, Object>{
    'start': _day(start).toIso8601String(),
    'days': days,
  };

  static KhatmahPlan? fromJson(Object? j) {
    if (j is! Map) return null;
    final Object? s = j['start'];
    final Object? d = j['days'];
    if (s is! String || d is! int || d < 1 || d > 3650) return null;
    final DateTime? t = DateTime.tryParse(s);
    if (t == null) return null;
    return KhatmahPlan(start: t, days: d);
  }

  static DateTime _day(DateTime t) => DateTime(t.year, t.month, t.day);

  /// Whole days since the plan began (0 on the first day).
  int dayIndex(DateTime now) =>
      math.max(0, _day(now).difference(_day(start)).inDays);

  int daysLeft(DateTime now) =>
      math.max(0, finishDate.difference(_day(now)).inDays);
}

/// Ayat reached, counting each opened surah up to its saved place. A surah
/// that was never opened counts as zero.
int ayahsReached(Map<int, int> positions, List<int> surahAyahCounts) {
  int total = 0;
  positions.forEach((int surah, int ayah) {
    if (surah < 1 || surah > surahAyahCounts.length) return;
    total += ayah.clamp(0, surahAyahCounts[surah - 1]);
  });
  return math.min(total, kQuranAyahTotal);
}

class KhatmahStatus {
  const KhatmahStatus({
    required this.reached,
    required this.fraction,
    required this.daysLeft,
    required this.perDay,
    required this.finished,
    required this.onPace,
  });

  final int reached;

  /// 0.0 to 1.0.
  final double fraction;
  final int daysLeft;

  /// Ayat a day that would finish on time from here (0 when finished).
  final int perDay;
  final bool finished;

  /// True when the person has read at least what an even daily pace gives.
  final bool onPace;
}

KhatmahStatus khatmahStatus({
  required KhatmahPlan plan,
  required int reached,
  required DateTime now,
}) {
  final int r = reached.clamp(0, kQuranAyahTotal);
  final bool finished = r >= kQuranAyahTotal;
  final int left = plan.daysLeft(now);
  final int remaining = kQuranAyahTotal - r;
  final int perDay = finished
      ? 0
      : (remaining / math.max(1, left)).ceil();
  final double evenPace = kQuranAyahTotal * plan.dayIndex(now) / plan.days;
  return KhatmahStatus(
    reached: r,
    fraction: r / kQuranAyahTotal,
    daysLeft: left,
    perDay: perDay,
    finished: finished,
    onPace: r >= evenPace,
  );
}
