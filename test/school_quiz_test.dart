import 'package:ar_rayaan/features/academy/domain/school_quiz.dart';
import 'package:ar_rayaan/features/academy/domain/school_quizzes.dart';
import 'package:ar_rayaan/features/academy/presentation/character_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/dawah_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/end_of_life_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/family_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/health_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/history_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/seerah_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/stories_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/transactions_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/understanding_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/womens_school_screen.dart';
import 'package:ar_rayaan/features/academy/presentation/youth_school_screen.dart';
import 'package:flutter_test/flutter_test.dart';

/// Page text by lesson or chapter title, normalised. A question's `source`
/// must be one of these titles and its `evidence` must be inside that
/// lesson's text, so a question can never drift away from its page.
class _Page {
  final Map<String, String> sections = <String, String>{};

  void add(String title, List<String> texts) {
    final String key = schoolQuizNormalize(title);
    final String old = sections[key] ?? '';
    sections[key] =
        '$old ${schoolQuizNormalize(<String>[title, ...texts].join(' '))}';
  }
}

Map<String, _Page> _pages() {
  final _Page seerah = _Page();
  for (final era in kSeerahEras) {
    seerah.add(era.title, <String>[era.frame]);
    for (final st in era.stories) {
      seerah.add(st.title, <String>[st.note]);
    }
  }
  final _Page history = _Page();
  for (final era in kHistoryEras) {
    history.add(era.title, <String>[era.frame]);
    for (final ch in era.chapters) {
      history.add(ch.title, <String>[ch.note]);
    }
  }
  final _Page stories = _Page();
  for (final unit in kStoriesUnits) {
    stories.add(unit.title, <String>[unit.frame]);
    for (final ch in unit.chapters) {
      stories.add(ch.title, <String>[ch.virtue, ch.familyQuestion]);
    }
  }
  final _Page character = _Page();
  for (final unit in kCharacterUnits) {
    character.add(unit.title, <String>[unit.frame]);
    for (final l in unit.lessons) {
      character.add(l.title, <String>[l.body, l.practice]);
    }
  }
  final _Page family = _Page();
  for (final unit in kFamilyUnits) {
    family.add(unit.title, <String>[unit.frame]);
    for (final l in unit.lessons) {
      family.add(l.title, <String>[l.body, l.practice]);
    }
  }
  final _Page youth = _Page();
  for (final unit in kYouthUnits) {
    youth.add(unit.title, <String>[unit.frame]);
    for (final l in unit.lessons) {
      youth.add(l.title, <String>[l.body, l.practice]);
    }
  }
  final _Page womens = _Page();
  for (final unit in kWomenUnits) {
    womens.add(unit.title, <String>[unit.frame]);
    for (final l in unit.lessons) {
      womens.add(l.title, <String>[l.body, l.practice]);
    }
  }
  final _Page transactions = _Page();
  for (final unit in kTransactionUnits) {
    transactions.add(unit.title, <String>[unit.frame]);
    for (final l in unit.lessons) {
      transactions.add(l.title, <String>[l.body, l.practice]);
    }
  }
  final _Page endOfLife = _Page();
  for (final unit in kEndOfLifeUnits) {
    endOfLife.add(unit.title, <String>[unit.frame]);
    for (final l in unit.lessons) {
      endOfLife.add(l.title, <String>[l.body, l.practice]);
    }
  }
  final _Page dawah = _Page();
  for (final unit in kDawahUnits) {
    dawah.add(unit.title, <String>[unit.frame]);
    for (final l in unit.lessons) {
      dawah.add(l.title, <String>[l.body, l.practice]);
    }
  }
  final _Page health = _Page();
  for (final unit in kHealthUnits) {
    health.add(unit.title, <String>[unit.frame]);
    for (final l in unit.lessons) {
      health.add(l.title, <String>[l.body, l.practice]);
    }
  }
  final _Page understanding = _Page();
  for (final unit in kUnderstandingUnits) {
    for (final l in unit.lessons) {
      understanding.add(l.title, <String>[l.body, l.source]);
    }
  }
  return <String, _Page>{
    'seerah': seerah,
    'history': history,
    'stories': stories,
    'character': character,
    'family': family,
    'youth': youth,
    'womens': womens,
    'transactions': transactions,
    'endOfLife': endOfLife,
    'dawah': dawah,
    'health': health,
    'understanding': understanding,
  };
}

const Map<String, SchoolQuiz> _quizzes = <String, SchoolQuiz>{
  'seerah': kSeerahQuiz,
  'history': kHistoryQuiz,
  'stories': kStoriesQuiz,
  'character': kCharacterQuiz,
  'family': kFamilyQuiz,
  'youth': kYouthQuiz,
  'womens': kWomensQuiz,
  'transactions': kTransactionsQuiz,
  'endOfLife': kEndOfLifeQuiz,
  'dawah': kDawahQuiz,
  'health': kHealthQuiz,
  'understanding': kUnderstandingQuiz,
};

void main() {
  group('question model', () {
    const SchoolQuizQuestion q = SchoolQuizQuestion(
      question: 'Q?',
      options: <String>['a', 'b', 'c'],
      answer: 1,
      source: 'Lesson',
      evidence: 'the words',
    );

    test('evaluation is right or wrong, nothing else', () {
      expect(schoolQuizIsCorrect(q, 1), isTrue);
      expect(schoolQuizIsCorrect(q, 0), isFalse);
      expect(schoolQuizIsCorrect(q, 2), isFalse);
      expect(q.answerText, 'b');
    });

    test('a well formed question has no problem', () {
      expect(schoolQuizProblem(q), isNull);
    });

    test('malformed questions are caught', () {
      SchoolQuizQuestion makeQ({
        List<String> options = const <String>['a', 'b'],
        int answer = 0,
        String source = 'S',
        String evidence = 'E',
        String question = 'Q?',
      }) =>
          SchoolQuizQuestion(
            question: question,
            options: options,
            answer: answer,
            source: source,
            evidence: evidence,
          );
      expect(schoolQuizProblem(makeQ(options: <String>['a'])), isNotNull);
      expect(
          schoolQuizProblem(
              makeQ(options: <String>['a', 'b', 'c', 'd', 'e'])),
          isNotNull);
      expect(schoolQuizProblem(makeQ(answer: 2)), isNotNull);
      expect(schoolQuizProblem(makeQ(answer: -1)), isNotNull);
      expect(schoolQuizProblem(makeQ(options: <String>['a', 'a'])), isNotNull);
      expect(schoolQuizProblem(makeQ(source: ' ')), isNotNull);
      expect(schoolQuizProblem(makeQ(evidence: '')), isNotNull);
      expect(schoolQuizProblem(makeQ(question: '')), isNotNull);
    });

    test('normalize flattens quotes, spacing and case', () {
      expect(schoolQuizNormalize('  Salman’s \n IDEA '), "salman's idea");
    });
  });

  group('every school quiz', () {
    final Map<String, _Page> pages = _pages();

    test('covers the twelve static school pages', () {
      expect(_quizzes.keys.toSet(), pages.keys.toSet());
    });

    for (final MapEntry<String, SchoolQuiz> e in _quizzes.entries) {
      test('${e.key}: 3 to 5 well formed questions with a review key', () {
        final SchoolQuiz quiz = e.value;
        expect(quiz.questions.length, inInclusiveRange(3, 5));
        expect(quiz.reviewKey, startsWith('school.'));
        for (final SchoolQuizQuestion q in quiz.questions) {
          expect(schoolQuizProblem(q), isNull, reason: q.question);
        }
      });

      test('${e.key}: every question and answer comes from its page', () {
        final _Page page = pages[e.key]!;
        for (final SchoolQuizQuestion q in e.value.questions) {
          final String? text = page.sections[schoolQuizNormalize(q.source)];
          expect(text, isNotNull,
              reason: 'source "${q.source}" is not a title on the page');
          expect(text, contains(schoolQuizNormalize(q.evidence)),
              reason: 'evidence not found in "${q.source}": ${q.evidence}');
        }
      });
    }

    test('no competitive wording anywhere in a quiz', () {
      const List<String> banned = <String>[
        'points',
        'score',
        'streak',
        'badge',
        'leaderboard',
        'timer',
        'hurry',
      ];
      for (final SchoolQuiz quiz in _quizzes.values) {
        for (final SchoolQuizQuestion q in quiz.questions) {
          final String all =
              '${q.question} ${q.options.join(' ')} ${q.source} ${q.evidence}'
                  .toLowerCase();
          for (final String w in banned) {
            expect(all.contains(w), isFalse, reason: '$w in ${q.question}');
          }
        }
      }
    });

    test('the right answer is not always the first option', () {
      final Set<int> positions = <int>{
        for (final SchoolQuiz quiz in _quizzes.values)
          for (final SchoolQuizQuestion q in quiz.questions) q.answer,
      };
      expect(positions.length, greaterThanOrEqualTo(3));
    });
  });
}
