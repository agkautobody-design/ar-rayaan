import 'package:ar_rayaan/features/hadi/data/comparative_religion.dart';
import 'package:ar_rayaan/features/hadi/data/hosted_ai.dart';
import 'package:ar_rayaan/features/hadi/data/http_hosted_ai.dart';
import 'package:ar_rayaan/features/hadi/grounding/answer_verifier.dart';
import 'package:ar_rayaan/features/hadi/grounding/corpus.dart';
import 'package:flutter_test/flutter_test.dart';

import 'hadi_eval/corpus_fixture.dart';

/// Hādi's faith is Islam, and it is also asked about other religions. Those
/// questions run under their own rules, and nothing about another faith may
/// be taken for a Qur'an reference or a hadith grade.
void main() {
  final HadiCorpus corpus = loadRealCorpus();

  group('what counts as a question about another religion', () {
    test('words and scriptures of other faiths', () {
      for (final String q in <String>[
        'What does adonai mean',
        'Why are there different versions of the Bible?',
        'What is the difference between the Torah and the Tanakh',
        'Who wrote the gospels',
        'What do Hindus believe about karma?',
        'Explain the Trinity',
        'What is the Septuagint',
        'what are the Dead Sea Scrolls',
        'Is the Masoretic text the same as the King James Version',
        'What does Buddhism teach',
        'What did the Council of Nicaea decide',
      ]) {
        expect(isComparativeReligion(q), isTrue, reason: q);
        expect(isHostedScope(q), isTrue, reason: q);
      }
    });

    test('ordinary Islamic and daily questions are not', () {
      for (final String q in <String>[
        'How do I pray fajr?',
        'What is the dua for travelling',
        'When does Ramadan start',
        'Tell me about surah al-Kahf',
        'What time is juma',
        'I feel sad today',
      ]) {
        expect(isComparativeReligion(q), isFalse, reason: q);
      }
    });

    test('a question that asks for a ruling is still turned away', () {
      expect(isRulingShaped('Is it allowed in Christianity to eat pork?'), isTrue);
      expect(isRulingShaped('Can i attend a church service?'), isTrue);
    });
  });

  group('the request tells the service which rules apply', () {
    HostedAiRequest req(HostedMode m) => HostedAiRequest(
          question: 'q',
          history: const [],
          package: 'free',
          maxReplyChars: 900,
          mode: m,
        );

    test('the body carries the mode', () {
      expect(HttpHostedAi.bodyFor(req(HostedMode.comparative))['mode'],
          'comparative');
      expect(HttpHostedAi.bodyFor(req(HostedMode.islam))['mode'], 'islam');
    });

    test('the default is the Islamic grounding rules', () {
      final HostedAiRequest r = HostedAiRequest(
        question: 'q',
        history: const [],
        package: 'free',
        maxReplyChars: 900,
      );
      expect(r.mode, HostedMode.islam);
    });
  });

  group('another scripture is never taken for the Qur\'an', () {
    test('a Bible reference is kept and gets no Qur\'an card', () {
      final VerifiedAnswer v = AnswerVerifier.verify(
        'Christians often cite John 3:16 and Genesis 1:1 here.',
        corpus,
        comparative: true,
      );
      expect(v.text, contains('John 3:16'));
      expect(v.text, contains('Genesis 1:1'));
      expect(v.sourceIds, isEmpty);
      expect(v.removedReferences, 0);
    });

    test('even after the word "verse", a Bible reference gets no Qur\'an card',
        () {
      // "verse ... 3:16" would read as Qur'an 3:16 without the protection.
      final VerifiedAnswer v = AnswerVerifier.verify(
        'The verse in John 3:16 is quoted often, and so is 1 Corinthians 13:4-7.',
        corpus,
        comparative: true,
      );
      expect(v.sourceIds, isEmpty);
      expect(v.text, contains('John 3:16'));
      expect(v.text, contains('1 Corinthians 13:4-7'));
    });

    test('the protection holds in the Islamic mode too', () {
      final VerifiedAnswer v = AnswerVerifier.verify(
        'Compare Quran 112:1 with Deuteronomy 6:4.',
        corpus,
      );
      expect(v.sourceIds, contains('q:112:1'));
      expect(v.text, contains('Deuteronomy 6:4'));
    });

    test('an impossible Qur\'an reference is still removed', () {
      final VerifiedAnswer v = AnswerVerifier.verify(
        'See Quran 2:9999 for this.',
        corpus,
        comparative: true,
      );
      expect(v.removedReferences, greaterThan(0));
      expect(v.text, isNot(contains('2:9999')));
    });
  });

  group('judging a text is not grading a hadith', () {
    const String about =
        'Most critical scholars consider the long ending of Mark a later '
        'addition. The long ending of Mark is considered weak evidence.';

    test('kept in a comparative answer', () {
      final VerifiedAnswer v =
          AnswerVerifier.verify(about, corpus, comparative: true);
      expect(v.text, contains('long ending of Mark'));
      expect(v.text, contains('considered weak'));
      expect(v.unsupportedGrade, isFalse);
    });

    test('a hadith grade still needs a hadith from the library', () {
      final VerifiedAnswer v = AnswerVerifier.verify(
        'This hadith is considered weak by scholars. The Torah has many '
        'manuscripts.',
        corpus,
        comparative: true,
      );
      expect(v.text, isNot(contains('hadith is considered weak')));
      expect(v.text, contains('The Torah has many manuscripts'));
      expect(v.unsupportedGrade, isTrue);
    });

    test('in the Islamic mode the old rule is unchanged', () {
      final VerifiedAnswer v = AnswerVerifier.verify(about, corpus);
      expect(v.text, isNot(contains('considered weak')));
    });
  });
}
