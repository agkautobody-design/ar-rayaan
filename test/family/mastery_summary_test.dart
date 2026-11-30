import 'package:ar_rayaan/features/family/domain/mastery_summary.dart';
import 'package:flutter_test/flutter_test.dart';

MasteryLesson l(String id, DateTime at) =>
    MasteryLesson(lessonId: id, completedAt: at);

void main() {
  final DateTime t1 = DateTime(2026, 11, 10, 9);
  final DateTime t2 = DateTime(2026, 11, 12, 18);

  group('MasterySummary.fromLessons', () {
    test('no lessons gives an empty summary with no last day', () {
      final MasterySummary s = MasterySummary.fromLessons(const []);
      expect(s.isEmpty, isTrue);
      expect(s.lessonsFinished, 0);
      expect(s.lettersLearned, 0);
      expect(s.schools, isEmpty);
      expect(s.lastActive, isNull);
    });

    test('counts letters, lessons per school and the latest day', () {
      final MasterySummary s = MasterySummary.fromLessons(<MasteryLesson>[
        l('letters-01', t1),
        l('letters-02', t1),
        l('letters-30', t2), // a Letters lesson, but not one of the 28 letters
        l('path.u0.l1', t1),
        l('aqid.u1.l1', t2),
      ]);
      expect(s.lessonsFinished, 5);
      expect(s.lettersLearned, 2);
      expect(s.lettersSchoolLessons, 3);
      expect(s.lastActive, t2);
      expect(s.schools.map((e) => '${e.label}:${e.lessons}').toList(),
          <String>['Letters:3', 'The Path:1', 'Aqeedah:1']);
    });

    test('a lesson recorded twice counts once and keeps its latest time', () {
      final MasterySummary s = MasterySummary.fromLessons(<MasteryLesson>[
        l('letters-05', t1),
        l('letters-05', t2),
      ]);
      expect(s.lessonsFinished, 1);
      expect(s.lettersLearned, 1);
      expect(s.lastActive, t2);
    });

    test('an id with a school/ front part and an unknown id are handled', () {
      final MasterySummary s = MasterySummary.fromLessons(<MasteryLesson>[
        l('letters/letters-07', t1),
        l('mystery-1', t1),
      ]);
      expect(s.lettersLearned, 1);
      expect(s.schools.map((e) => e.label).toSet(),
          <String>{'Letters', kMasteryOtherSchool});
    });

    test('ties between schools follow the school order, not chance', () {
      final MasterySummary s = MasterySummary.fromLessons(<MasteryLesson>[
        l('yth.u1.l1', t1),
        l('hfz.u1.l1', t1),
        l('path.u0.l1', t1),
      ]);
      expect(s.schools.map((e) => e.label).toList(),
          <String>['The Path', 'Hifz', 'Youth']);
    });
  });

  group('helpers', () {
    test('alphabetLetterNumber only accepts letters-01..28', () {
      expect(alphabetLetterNumber('letters-01'), 1);
      expect(alphabetLetterNumber('letters-28'), 28);
      expect(alphabetLetterNumber('letters-29'), isNull);
      expect(alphabetLetterNumber('letters-00'), isNull);
      expect(alphabetLetterNumber('letters-x'), isNull);
      expect(alphabetLetterNumber('path.u0.l1'), isNull);
    });

    test('lastActiveLabel uses calendar days and never a count of days away',
        () {
      final DateTime now = DateTime(2026, 11, 30, 8);
      expect(lastActiveLabel(null, now), 'No lessons finished yet');
      expect(lastActiveLabel(DateTime(2026, 11, 30, 0, 5), now), 'Today');
      expect(lastActiveLabel(DateTime(2026, 11, 29, 23, 55), now), 'Yesterday');
      expect(lastActiveLabel(DateTime(2026, 11, 12, 18), now), '12 Nov 2026');
      // A clock a little ahead of this device still reads as today.
      expect(lastActiveLabel(DateTime(2026, 12, 1), now), 'Today');
    });

    test('lessonsWord and firstNameOf', () {
      expect(lessonsWord(1), '1 lesson');
      expect(lessonsWord(0), '0 lessons');
      expect(lessonsWord(4), '4 lessons');
      expect(firstNameOf('  Rayaan  Khokhar '), 'Rayaan');
      expect(firstNameOf('   '), isNull);
      expect(firstNameOf(null), isNull);
    });
  });
}
