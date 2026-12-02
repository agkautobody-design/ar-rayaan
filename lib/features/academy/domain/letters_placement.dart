/// "Where shall we start?" for the Arabic letters: a short, gentle
/// recognition check for a learner who may already know some letters.
///
/// Eight letters spread across the alphabet are shown one at a time and the
/// learner picks the name from three. Letter shapes and names come ONLY from
/// [kHijaiLetters]; nothing is written here. The order, the wrong choices and
/// where the right one sits are fixed, so the same check is asked every time
/// and tests can pin it.
///
/// Lesson `letters-NN` (NN = 1..28) teaches letter number NN of
/// [kHijaiLetters] (test/letters_placement_test.dart checks this against the
/// curriculum file). The result is the first lesson whose letter was missed
/// or skipped; when every letter is known it is the first lesson after the
/// alphabet, lesson 29 (the vowels).
///
/// This only SUGGESTS a lesson. The Letters school does not lock lessons, and
/// nothing here unlocks, skips or marks anything done.
library;

import 'letters_data.dart';
import 'letters_meta.dart';

/// Indices into [kHijaiLetters] of the letters asked, in the order asked.
const List<int> kPlacementLetterIndexes = <int>[0, 2, 5, 9, 12, 17, 20, 24];

/// One question: [letterIndex] is shown; the learner picks its name from
/// [optionIndexes] (indices into [kHijaiLetters]); [answerAt] is the position
/// of the right one.
class PlacementQuestion {
  const PlacementQuestion({
    required this.letterIndex,
    required this.optionIndexes,
    required this.answerAt,
  });

  final int letterIndex;
  final List<int> optionIndexes;
  final int answerAt;

  /// The letter's shape.
  String get glyph => kHijaiLetters[letterIndex].isolated;

  /// The three names offered, from the letters data.
  List<String> get optionNames => <String>[
        for (final int i in optionIndexes) kHijaiLetters[i].name,
      ];
}

/// The fixed list of questions. The two wrong names are the letters 9 and 18
/// places further on (wrapping round), which are never a dotted twin or other
/// look-alike of the shown letter; the right name moves along the row.
List<PlacementQuestion> buildPlacementQuestions() {
  final int n = kHijaiLetters.length;
  return <PlacementQuestion>[
    for (int q = 0; q < kPlacementLetterIndexes.length; q++)
      () {
        final int right = kPlacementLetterIndexes[q];
        final List<int> wrong = <int>[(right + 9) % n, (right + 18) % n];
        final int at = q % 3;
        return PlacementQuestion(
          letterIndex: right,
          optionIndexes: <int>[...wrong.take(at), right, ...wrong.skip(at)],
          answerAt: at,
        );
      }(),
  ];
}

/// The lesson id (`letters-NN`) that teaches the letter at [letterIndex].
String lessonIdForLetter(int letterIndex) =>
    'letters-${(letterIndex + 1).toString().padLeft(2, '0')}';

/// Where the check suggests starting.
class PlacementResult {
  const PlacementResult({required this.lessonNumber, required this.allKnown});

  /// 1-based lesson number to start at.
  final int lessonNumber;

  /// True when every letter asked was known (the suggestion is then the first
  /// lesson after the letters).
  final bool allKnown;

  String get lessonId =>
      'letters-${lessonNumber.toString().padLeft(2, '0')}';
}

/// [correct] holds, per question in order, whether the learner picked the
/// right name (a skipped question is false). Answers not given yet are
/// ignored. The first lesson whose letter was not known is the start; if all
/// were known, the first lesson after the alphabet.
PlacementResult placementResultFor(List<bool> correct) {
  for (int q = 0;
      q < correct.length && q < kPlacementLetterIndexes.length;
      q++) {
    if (!correct[q]) {
      return PlacementResult(
          lessonNumber: kPlacementLetterIndexes[q] + 1, allKnown: false);
    }
  }
  return const PlacementResult(
      lessonNumber: kLettersAlphabetCount + 1, allKnown: true);
}
