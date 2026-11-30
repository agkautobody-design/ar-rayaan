/// A small "Check yourself" quiz that closes a static school page.
///
/// Rules (Academy is deliberately non-competitive, see
/// docs/academy/lesson_format_v3.md):
///  * every question, option and answer comes from text already on the page;
///  * no timer, no points, no streaks, no badges, nothing is saved or counted;
///  * a wrong pick shows the right answer and the page's own words, then the
///    learner carries on.
///
/// This file is pure Dart so it can be unit-tested without a widget tree.
library;

/// One multiple-choice question.
class SchoolQuizQuestion {
  const SchoolQuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
    required this.source,
    required this.evidence,
  });

  /// The question, in plain words.
  final String question;

  /// Two to four options. Exactly one is right.
  final List<String> options;

  /// Index into [options] of the right answer.
  final int answer;

  /// The title of the lesson or chapter on the page that the question comes
  /// from. Shown as "From this page: ...". Must be a title on that page.
  final String source;

  /// The page's own words (a phrase copied from that lesson) that give the
  /// answer. Shown after a pick, and checked against the page by a test.
  final String evidence;

  /// The text of the right option.
  String get answerText => options[answer];
}

/// A page's quiz: its questions and the register key its review label uses.
class SchoolQuiz {
  const SchoolQuiz({required this.reviewKey, required this.questions});

  /// A Scholar review register id (for example `school.seerah`).
  final String reviewKey;
  final List<SchoolQuizQuestion> questions;
}

/// Whether [pick] is the right option of [q]. No score is kept anywhere.
bool schoolQuizIsCorrect(SchoolQuizQuestion q, int pick) => pick == q.answer;

/// Words an Academy quiz must never use (the academy is non-competitive).
const List<String> kSchoolQuizBannedWords = <String>[
  'points',
  'score',
  'streak',
  'badge',
  'leaderboard',
  'timer',
  'hurry',
];

/// Null when [q] is well formed, otherwise a short reason. Used by tests.
String? schoolQuizProblem(SchoolQuizQuestion q) {
  if (q.question.trim().isEmpty) return 'empty question';
  if (q.options.length < 2 || q.options.length > 4) {
    return 'needs 2 to 4 options: ${q.question}';
  }
  if (q.answer < 0 || q.answer >= q.options.length) {
    return 'answer index out of range: ${q.question}';
  }
  if (q.options.toSet().length != q.options.length) {
    return 'duplicate options: ${q.question}';
  }
  for (final String o in q.options) {
    if (o.trim().isEmpty) return 'empty option: ${q.question}';
  }
  if (q.source.trim().isEmpty) return 'missing source: ${q.question}';
  if (q.evidence.trim().isEmpty) return 'missing evidence: ${q.question}';
  final String all =
      '${q.question} ${q.options.join(' ')} ${q.source}'.toLowerCase();
  for (final String w in kSchoolQuizBannedWords) {
    if (all.contains(w)) return 'banned word "$w": ${q.question}';
  }
  return null;
}

/// Lower-cases and flattens quotes, dashes and spacing so a phrase can be
/// matched against page text however the page happens to type it.
String schoolQuizNormalize(String s) => s
    .replaceAll('’', "'")
    .replaceAll('‘', "'")
    .replaceAll('“', '"')
    .replaceAll('”', '"')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim()
    .toLowerCase();
