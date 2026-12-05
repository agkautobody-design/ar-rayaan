import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/core/providers.dart';
import '../../academy/domain/fsrs.dart';
import '../../academy/domain/spaced_repetition.dart';
import '../domain/bms_extra_models.dart';
import '../domain/bms_models.dart';

/// The topic cards, read once from the app bundle. A bad record throws, so
/// the screens show their error state instead of half a module.
final FutureProvider<BmsData> bmsDataProvider =
    FutureProvider<BmsData>((Ref ref) async {
  final String raw = await rootBundle.loadString('assets/health/topics.json');
  return BmsData.parse(raw);
});

/// The "Taught then, studied now" timeline, read once from the app bundle.
final FutureProvider<BmsTimeline> bmsTimelineProvider =
    FutureProvider<BmsTimeline>((Ref ref) async {
  final String raw = await rootBundle.loadString('assets/health/then_now.json');
  return BmsTimeline.parse(raw);
});

/// The khutbah outlines, read once from the app bundle.
final FutureProvider<BmsKhutbahs> bmsKhutbahsProvider =
    FutureProvider<BmsKhutbahs>((Ref ref) async {
  final String raw = await rootBundle.loadString('assets/health/khutbahs.json');
  return BmsKhutbahs.parse(raw);
});

/// Everything the module remembers on this device. Nothing leaves it.
class BmsProgress {
  const BmsProgress({
    this.read = const <String>{},
    this.best = const <String, int>{},
    this.courseDone = const <int>{},
    this.habits = const <String>{},
    this.ticks = const <String, Set<String>>{},
    this.cards = const <String, ReviewCard>{},
  });

  /// Topic ids whose four steps were read.
  final Set<String> read;

  /// Best quiz score (0 to 3) per topic id.
  final Map<String, int> best;

  /// Course days marked done.
  final Set<int> courseDone;

  /// Topic ids the person chose to practise ("My habits").
  final Set<String> habits;

  /// Date key (yyyy-mm-dd) to the ids ticked that day.
  final Map<String, Set<String>> ticks;

  /// Quiz questions scheduled for review, by `topicId.index`.
  final Map<String, ReviewCard> cards;

  BmsProgress copyWith({
    Set<String>? read,
    Map<String, int>? best,
    Set<int>? courseDone,
    Set<String>? habits,
    Map<String, Set<String>>? ticks,
    Map<String, ReviewCard>? cards,
  }) =>
      BmsProgress(
        read: read ?? this.read,
        best: best ?? this.best,
        courseDone: courseDone ?? this.courseDone,
        habits: habits ?? this.habits,
        ticks: ticks ?? this.ticks,
        cards: cards ?? this.cards,
      );

  /// Quiz cards due at [now], oldest first.
  List<ReviewCard> due(DateTime now) {
    final List<ReviewCard> out = <ReviewCard>[
      for (final ReviewCard c in cards.values)
        if (!c.dueDate.isAfter(now)) c,
    ];
    out.sort((ReviewCard a, ReviewCard b) => a.dueDate.compareTo(b.dueDate));
    return out;
  }

  /// How many of the last seven days (today included) had something ticked.
  /// Shown gently: there is no streak and nothing is lost on a missed day.
  int activeDaysInWeek(DateTime now) {
    int n = 0;
    for (int i = 0; i < 7; i++) {
      final Set<String>? t = ticks[BmsKeys.dateKey(now.subtract(Duration(days: i)))];
      if (t != null && t.isNotEmpty) n++;
    }
    return n;
  }

  bool ticked(String id, DateTime now) =>
      ticks[BmsKeys.dateKey(now)]?.contains(id) ?? false;
}

abstract final class BmsKeys {
  static const String read = 'ar.bms.read';
  static const String best = 'ar.bms.best';
  static const String course = 'ar.bms.course';
  static const String habits = 'ar.bms.habits';
  static const String ticks = 'ar.bms.ticks';
  static const String cards = 'ar.bms.cards';

  static String _two(int n) => n < 10 ? '0$n' : '$n';

  static String dateKey(DateTime d) => '${d.year}-${_two(d.month)}-${_two(d.day)}';

  static String cardKey(String topicId, int index) => '$topicId.$index';
}

/// Reads and writes [BmsProgress] as plain JSON. Pure, so it is unit-tested.
abstract final class BmsCodec {
  static Map<String, dynamic> cardToJson(ReviewCard c) => <String, dynamic>{
        'k': c.wordKey,
        'e': c.easiness,
        'i': c.intervalDays,
        'r': c.repetitions,
        'd': c.dueDate.toIso8601String(),
        's': c.stability,
        'f': c.difficulty,
        'l': c.lastReviewed?.toIso8601String(),
        'p': c.lapses,
      };

  static ReviewCard? cardFromJson(Object? raw) {
    if (raw is! Map) return null;
    try {
      final DateTime? due = DateTime.tryParse('${raw['d']}');
      if (due == null) return null;
      final Object? last = raw['l'];
      return ReviewCard(
        wordKey: '${raw['k']}',
        easiness: (raw['e'] as num?)?.toDouble() ?? 2.5,
        intervalDays: (raw['i'] as num?)?.toInt() ?? 0,
        repetitions: (raw['r'] as num?)?.toInt() ?? 0,
        dueDate: due,
        stability: (raw['s'] as num?)?.toDouble(),
        difficulty: (raw['f'] as num?)?.toDouble(),
        lastReviewed: last is String ? DateTime.tryParse(last) : null,
        lapses: (raw['p'] as num?)?.toInt() ?? 0,
      );
    } catch (_) {
      return null;
    }
  }

  static String encodeCards(Map<String, ReviewCard> cards) => json.encode(
        <String, dynamic>{
          for (final MapEntry<String, ReviewCard> e in cards.entries)
            e.key: cardToJson(e.value),
        },
      );

  static Map<String, ReviewCard> decodeCards(String? raw) {
    if (raw == null || raw.isEmpty) return <String, ReviewCard>{};
    try {
      final Object? j = json.decode(raw);
      if (j is! Map) return <String, ReviewCard>{};
      final Map<String, ReviewCard> out = <String, ReviewCard>{};
      j.forEach((Object? k, Object? v) {
        final ReviewCard? c = cardFromJson(v);
        if (c != null) out['$k'] = c;
      });
      return out;
    } catch (_) {
      return <String, ReviewCard>{};
    }
  }

  static String encodeTicks(Map<String, Set<String>> ticks) => json.encode(
        <String, dynamic>{
          for (final MapEntry<String, Set<String>> e in ticks.entries)
            e.key: e.value.toList(),
        },
      );

  static Map<String, Set<String>> decodeTicks(String? raw) {
    if (raw == null || raw.isEmpty) return <String, Set<String>>{};
    try {
      final Object? j = json.decode(raw);
      if (j is! Map) return <String, Set<String>>{};
      final Map<String, Set<String>> out = <String, Set<String>>{};
      j.forEach((Object? k, Object? v) {
        if (v is List) out['$k'] = <String>{for (final Object? x in v) '$x'};
      });
      return out;
    } catch (_) {
      return <String, Set<String>>{};
    }
  }

  static String encodeBest(Map<String, int> best) => json.encode(best);

  static Map<String, int> decodeBest(String? raw) {
    if (raw == null || raw.isEmpty) return <String, int>{};
    try {
      final Object? j = json.decode(raw);
      if (j is! Map) return <String, int>{};
      final Map<String, int> out = <String, int>{};
      j.forEach((Object? k, Object? v) {
        if (v is num) out['$k'] = v.toInt();
      });
      return out;
    } catch (_) {
      return <String, int>{};
    }
  }

  /// Keeps only the last [days] days of ticks so the list never grows.
  static Map<String, Set<String>> trimTicks(
      Map<String, Set<String>> ticks, DateTime now,
      {int days = 30}) {
    final Set<String> keep = <String>{
      for (int i = 0; i < days; i++)
        BmsKeys.dateKey(now.subtract(Duration(days: i))),
    };
    return <String, Set<String>>{
      for (final MapEntry<String, Set<String>> e in ticks.entries)
        if (keep.contains(e.key)) e.key: e.value,
    };
  }
}

class BmsProgressNotifier extends Notifier<BmsProgress> {
  SharedPreferences? _prefs;

  @override
  BmsProgress build() {
    try {
      final SharedPreferences p = ref.read(sharedPreferencesProvider);
      _prefs = p;
      return BmsProgress(
        read: (p.getStringList(BmsKeys.read) ?? const <String>[]).toSet(),
        best: BmsCodec.decodeBest(p.getString(BmsKeys.best)),
        courseDone: <int>{
          for (final String s in p.getStringList(BmsKeys.course) ?? const <String>[])
            if (int.tryParse(s) != null) int.parse(s),
        },
        habits: (p.getStringList(BmsKeys.habits) ?? const <String>[]).toSet(),
        ticks: BmsCodec.decodeTicks(p.getString(BmsKeys.ticks)),
        cards: BmsCodec.decodeCards(p.getString(BmsKeys.cards)),
      );
    } catch (_) {
      // No stored preferences (a bare widget test): start empty.
      return const BmsProgress();
    }
  }

  void _save() {
    final SharedPreferences? p = _prefs;
    if (p == null) return;
    final BmsProgress s = state;
    p.setStringList(BmsKeys.read, s.read.toList());
    p.setString(BmsKeys.best, BmsCodec.encodeBest(s.best));
    p.setStringList(
        BmsKeys.course, <String>[for (final int d in s.courseDone) '$d']);
    p.setStringList(BmsKeys.habits, s.habits.toList());
    p.setString(BmsKeys.ticks, BmsCodec.encodeTicks(s.ticks));
    p.setString(BmsKeys.cards, BmsCodec.encodeCards(s.cards));
  }

  void markRead(String topicId) {
    if (state.read.contains(topicId)) return;
    state = state.copyWith(read: <String>{...state.read, topicId});
    _save();
  }

  void recordQuiz(String topicId, int score) {
    final int old = state.best[topicId] ?? -1;
    if (score <= old) return;
    state = state.copyWith(best: <String, int>{...state.best, topicId: score});
    _save();
  }

  /// Schedules a quiz question for review: right answers come back later,
  /// wrong answers come back sooner.
  void gradeCard(String topicId, int index, bool correct, DateTime now) {
    final String key = BmsKeys.cardKey(topicId, index);
    final ReviewCard base = state.cards[key] ??
        ReviewCard(wordKey: key, dueDate: now);
    final ReviewCard next = Fsrs.schedule(
        base, correct ? ReviewGrade.good : ReviewGrade.again, now);
    state = state.copyWith(cards: <String, ReviewCard>{...state.cards, key: next});
    _save();
  }

  void setCourseDay(int day, bool done) {
    final Set<int> next = <int>{...state.courseDone};
    if (done) {
      next.add(day);
    } else {
      next.remove(day);
    }
    state = state.copyWith(courseDone: next);
    _save();
  }

  void toggleHabit(String topicId) {
    final Set<String> next = <String>{...state.habits};
    if (!next.remove(topicId)) next.add(topicId);
    state = state.copyWith(habits: next);
    _save();
  }

  /// Ticks or un-ticks [id] for today.
  void toggleTick(String id, DateTime now) {
    final String key = BmsKeys.dateKey(now);
    final Map<String, Set<String>> all = <String, Set<String>>{
      for (final MapEntry<String, Set<String>> e in state.ticks.entries)
        e.key: <String>{...e.value},
    };
    final Set<String> today = all.putIfAbsent(key, () => <String>{});
    if (!today.remove(id)) today.add(id);
    state = state.copyWith(ticks: BmsCodec.trimTicks(all, now));
    _save();
  }
}

final NotifierProvider<BmsProgressNotifier, BmsProgress> bmsProgressProvider =
    NotifierProvider<BmsProgressNotifier, BmsProgress>(BmsProgressNotifier.new);
