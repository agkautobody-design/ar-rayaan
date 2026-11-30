/// A calm summary of what one child has learned in the Academy, worked out
/// from the lessons the child has finished.
///
/// Pure Dart: no Flutter, no storage, no network. It only counts what it is
/// given, so it can never show more than exists. It has no streaks, points,
/// badges, rankings or targets, and nothing here compares one child with
/// another. It never holds a name, an e-mail or a grade.
///
/// Review-due counts are NOT part of this summary on purpose: the Academy
/// keeps its review queue on the child's own device and nothing about it is
/// synced to the parent, so there is no real number to show.
library;

import 'package:flutter/foundation.dart' show immutable;

import '../../academy/domain/letters_meta.dart';

/// One finished lesson: its id and the moment it was finished.
@immutable
class MasteryLesson {
  const MasteryLesson({required this.lessonId, required this.completedAt});
  final String lessonId;
  final DateTime completedAt;
}

/// How many lessons a child has finished in one school.
@immutable
class SchoolCount {
  const SchoolCount({required this.label, required this.lessons});
  final String label;
  final int lessons;
}

/// Lesson-id prefix -> school name, in the order the schools are listed when
/// counts are equal. Ids come from the Academy's own content files
/// (`letters-NN`, `path.u1.l1`, `aqid.u1.l1`, ...).
const List<(String, String)> kMasterySchoolPrefixes = <(String, String)>[
  ('letters-', 'Letters'),
  ('path.', 'The Path'),
  ('arabic.', 'Arabic Language'),
  ('hfz.', 'Hifz'),
  ('aqid.', 'Aqeedah'),
  ('und.', 'Understanding'),
  ('char.', 'Character'),
  ('fam.', 'Family Life'),
  ('yth.', 'Youth'),
  ('wmns.', 'Women’s'),
  ('trx.', 'Transactions'),
  ('eol.', 'End of Life'),
  ('daw.', 'Dawah'),
  ('hlth.', 'Health & Ruqyah'),
];

/// Heading used for any lesson id that matches no known school.
const String kMasteryOtherSchool = 'Other lessons';

/// The id without any `school/` front part some writers add.
String _bareId(String lessonId) {
  final int slash = lessonId.lastIndexOf('/');
  return slash >= 0 ? lessonId.substring(slash + 1) : lessonId;
}

/// School name for [lessonId] ([kMasteryOtherSchool] when unknown).
String masterySchoolOf(String lessonId) {
  final String id = _bareId(lessonId);
  for (final (String prefix, String label) in kMasterySchoolPrefixes) {
    if (id.startsWith(prefix)) return label;
  }
  return kMasteryOtherSchool;
}

/// 1..[kLettersAlphabetCount] when [lessonId] is one of the 28 letter
/// lessons (`letters-01` .. `letters-28`), otherwise null.
int? alphabetLetterNumber(String lessonId) {
  final String id = _bareId(lessonId);
  if (!id.startsWith('letters-')) return null;
  final int? n = int.tryParse(id.substring('letters-'.length));
  if (n == null || n < 1 || n > kLettersAlphabetCount) return null;
  return n;
}

/// What a parent sees for one child.
@immutable
class MasterySummary {
  const MasterySummary({
    required this.lessonsFinished,
    required this.lettersLearned,
    required this.lettersSchoolLessons,
    required this.schools,
    required this.lastActive,
  });

  /// Different lessons finished, over all schools.
  final int lessonsFinished;

  /// Different alphabet letters met, out of [kLettersAlphabetCount].
  final int lettersLearned;

  /// Letters-school lessons finished, out of [kLettersLessonCount].
  final int lettersSchoolLessons;

  /// Lessons finished per school, most first (ties by school order).
  final List<SchoolCount> schools;

  /// When something was last finished; null when nothing has been.
  final DateTime? lastActive;

  bool get isEmpty => lessonsFinished == 0;

  static const MasterySummary empty = MasterySummary(
    lessonsFinished: 0,
    lettersLearned: 0,
    lettersSchoolLessons: 0,
    schools: <SchoolCount>[],
    lastActive: null,
  );

  /// Counts [lessons]. A lesson id seen twice counts once (its latest time
  /// is the one kept), so a repeated record can never inflate a number.
  factory MasterySummary.fromLessons(Iterable<MasteryLesson> lessons) {
    final Map<String, DateTime> latest = <String, DateTime>{};
    for (final MasteryLesson l in lessons) {
      final DateTime? prev = latest[l.lessonId];
      if (prev == null || l.completedAt.isAfter(prev)) {
        latest[l.lessonId] = l.completedAt;
      }
    }
    if (latest.isEmpty) return empty;

    final Set<int> letters = <int>{};
    int lettersLessons = 0;
    final Map<String, int> perSchool = <String, int>{};
    DateTime? last;
    for (final MapEntry<String, DateTime> e in latest.entries) {
      final int? n = alphabetLetterNumber(e.key);
      if (n != null) letters.add(n);
      final String school = masterySchoolOf(e.key);
      perSchool[school] = (perSchool[school] ?? 0) + 1;
      if (school == 'Letters') lettersLessons++;
      if (last == null || e.value.isAfter(last)) last = e.value;
    }

    final List<String> order = <String>[
      for (final (_, String label) in kMasterySchoolPrefixes) label,
      kMasteryOtherSchool,
    ];
    final List<SchoolCount> schools = <SchoolCount>[
      for (final MapEntry<String, int> e in perSchool.entries)
        SchoolCount(label: e.key, lessons: e.value),
    ]..sort((SchoolCount a, SchoolCount b) {
        final int byCount = b.lessons.compareTo(a.lessons);
        return byCount != 0
            ? byCount
            : order.indexOf(a.label).compareTo(order.indexOf(b.label));
      });

    return MasterySummary(
      lessonsFinished: latest.length,
      lettersLearned: letters.length,
      lettersSchoolLessons:
          lettersLessons > kLettersLessonCount ? kLettersLessonCount : lettersLessons,
      schools: schools,
      lastActive: last,
    );
  }
}

const List<String> _months = <String>[
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// Plain words for when a child last finished a lesson. Days are counted on
/// the calendar, not in 24-hour blocks. No count of days away is ever shown.
String lastActiveLabel(DateTime? last, DateTime now) {
  if (last == null) return 'No lessons finished yet';
  final DateTime d = DateTime(last.year, last.month, last.day);
  final DateTime today = DateTime(now.year, now.month, now.day);
  final int days = today.difference(d).inDays;
  if (days <= 0) return 'Today';
  if (days == 1) return 'Yesterday';
  return '${d.day} ${_months[d.month - 1]} ${d.year}';
}

/// "1 lesson" / "3 lessons".
String lessonsWord(int n) => n == 1 ? '1 lesson' : '$n lessons';

/// First word of a name, trimmed; null for a blank name. Only the first name
/// is ever shown in the summary.
String? firstNameOf(String? name) {
  final String t = (name ?? '').trim();
  if (t.isEmpty) return null;
  return t.split(RegExp(r'\s+')).first;
}
