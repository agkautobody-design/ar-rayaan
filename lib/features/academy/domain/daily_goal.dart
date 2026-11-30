/// A gentle, optional daily goal for the Academy. Pure logic, no Flutter.
///
/// The learner may pick 1, 2 or 3 small steps a day (a finished lesson or a
/// review sitting), or switch it off. Nothing here records a loss: a day
/// with no steps simply starts again at zero tomorrow, and no history of
/// goals met or missed is kept.
library;

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'fsrs.dart';
import 'path_ux.dart';

abstract final class DailyGoal {
  /// Stored goal: 0 = off, 1..3 = steps a day. Absent = [defaultGoal].
  static const String prefKey = 'ar.academy.dailygoal.v1';

  /// Lessons finished today: {"d": 'yyyy-mm-dd', "n": count}. One day only.
  static const String tallyKey = 'ar.academy.dailygoal.lessons.v1';

  static const int minGoal = 1;
  static const int maxGoal = 3;
  static const int defaultGoal = 1;

  /// Answers closer together than this belong to one review sitting.
  static const Duration sittingGap = Duration(minutes: 30);

  /// A goal inside 0..3. Null or garbage gives [defaultGoal]; 0 means off.
  static int clamp(int? v) {
    if (v == null) return defaultGoal;
    if (v <= 0) return 0;
    if (v > maxGoal) return maxGoal;
    return v;
  }

  static int read(SharedPreferences prefs) {
    try {
      return clamp(prefs.getInt(prefKey));
    } catch (_) {
      return defaultGoal;
    }
  }

  /// Lessons finished on [now]'s day, from the stored tally.
  static int lessonsToday(String? raw, DateTime now) {
    if (raw == null || raw.isEmpty) return 0;
    try {
      final Map<String, dynamic> m =
          Map<String, dynamic>.from(jsonDecode(raw) as Map);
      if (m['d'] != ActivityLog.dayKey(now)) return 0;
      final int n = (m['n'] as num?)?.toInt() ?? 0;
      return n < 0 ? 0 : n;
    } catch (_) {
      return 0;
    }
  }

  /// [raw] with one more lesson counted for [now]'s day (a new day restarts).
  static String addLesson(String? raw, DateTime now) => jsonEncode(
        <String, Object>{
          'd': ActivityLog.dayKey(now),
          'n': lessonsToday(raw, now) + 1,
        },
      );

  /// Count one finished lesson. Never throws.
  static void recordLesson(SharedPreferences prefs, [DateTime? now]) {
    try {
      prefs.setString(
        tallyKey,
        addLesson(prefs.getString(tallyKey), now ?? DateTime.now()),
      );
    } catch (_) {}
  }

  /// Review sittings on [now]'s day: answers grouped by [sittingGap].
  static int reviewSittingsToday(List<ReviewLogEntry> log, DateTime now) {
    final String today = ActivityLog.dayKey(now);
    final List<DateTime> times = <DateTime>[
      for (final ReviewLogEntry e in log)
        if (ActivityLog.dayKey(e.at) == today) e.at,
    ]..sort();
    int sittings = 0;
    DateTime? prev;
    for (final DateTime t in times) {
      if (prev == null || t.difference(prev) > sittingGap) sittings++;
      prev = t;
    }
    return sittings;
  }

  /// Today's steps: lessons finished plus review sittings.
  static int todayCount(SharedPreferences prefs, DateTime now) {
    int lessons = 0;
    int sittings = 0;
    try {
      lessons = lessonsToday(prefs.getString(tallyKey), now);
    } catch (_) {}
    try {
      sittings = reviewSittingsToday(
        ReviewLog.decode(prefs.getString(ReviewLog.prefKey)),
        now,
      );
    } catch (_) {}
    return lessons + sittings;
  }

  /// One quiet line. Past the goal it just says so; it never shows a deficit.
  static String progressText(int count, int goal) {
    final int c = count < 0 ? 0 : count;
    if (goal <= 0) return 'Daily goal is off';
    if (c >= goal) {
      return 'Today: $c · you have done your step, alhamdulillah';
    }
    return 'Today: $c of $goal · a small step is enough, in shaa Allah';
  }
}
