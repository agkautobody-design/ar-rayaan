import 'dart:async';

import 'package:ar_rayaan/features/academy/application/child_progress_writer.dart';
import 'package:ar_rayaan/features/academy/data/academy_progress_repository.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeProgressRepo implements AcademyProgressRepository {
  FakeProgressRepo({this.failWith, this.hang = false});
  final Object? failWith;
  final bool hang;
  final List<(String, AcademyProgressEntry)> writes = [];

  @override
  Future<void> recordProgress(String childUid, AcademyProgressEntry entry) {
    if (hang) return Completer<void>().future;
    if (failWith != null) return Future.error(failWith!);
    writes.add((childUid, entry));
    return Future.value();
  }

  @override
  Stream<List<AcademyProgressEntry>> watchProgress(String childUid) =>
      const Stream.empty();

  @override
  Future<AcademyProgressEntry?> getLatestProgress(String childUid) async => null;
}

void main() {
  final DateTime fixed = DateTime(2026, 12, 1, 10);
  ChildProgressWriter writer(FakeProgressRepo repo, String? uid) =>
      ChildProgressWriter(
        repository: repo,
        childUid: () async => uid,
        now: () => fixed,
        timeout: const Duration(milliseconds: 200),
      );

  test('child session writes one lesson entry with only model fields', () async {
    final repo = FakeProgressRepo();
    final ok = await writer(repo, 'kid1').record(
      id: 'path.u1.l1',
      title: 'First lesson',
      kind: ChildProgressKind.lesson,
      minutes: 4,
    );
    expect(ok, isTrue);
    expect(repo.writes, hasLength(1));
    final (uid, e) = repo.writes.single;
    expect(uid, 'kid1');
    expect(e.lessonId, 'path.u1.l1');
    expect(e.lessonTitle, 'First lesson');
    expect(e.completedAt, fixed);
    expect(e.score, isNull);
    expect(e.timeSpentMinutes, 4);
    expect(e.notes, 'Lesson');
    expect(e.toJson().keys.toSet(),
        {'lessonId', 'lessonTitle', 'completedAt', 'timeSpentMinutes', 'notes'});
  });

  test('letters lesson is labelled and keeps its id', () async {
    final repo = FakeProgressRepo();
    await writer(repo, 'kid1').record(
        id: 'letters-03', title: 'Thaa', kind: ChildProgressKind.lettersLesson);
    expect(repo.writes.single.$2.lessonId, 'letters-03');
    expect(repo.writes.single.$2.notes, 'Letters lesson');
    expect(repo.writes.single.$2.timeSpentMinutes, isNull);
  });

  test('exam gets exam. prefix and a score', () async {
    final repo = FakeProgressRepo();
    await writer(repo, 'kid1').record(
        id: 'ex1',
        title: 'Unit exam',
        kind: ChildProgressKind.exam,
        score: percentScore(8, 10));
    final e = repo.writes.single.$2;
    expect(e.lessonId, 'exam.ex1');
    expect(isExamEntryId(e.lessonId), isTrue);
    expect(e.score, 80);
    expect(e.notes, 'Exam');
  });

  test('slash in an id never reaches the document id', () async {
    final repo = FakeProgressRepo();
    await writer(repo, 'kid1').record(
        id: 'school/les1', title: 'X', kind: ChildProgressKind.lesson);
    expect(repo.writes.single.$2.lessonId, 'school_les1');
  });

  test('no child (adult or signed out) writes nothing', () async {
    final repo = FakeProgressRepo();
    expect(
        await writer(repo, null)
            .record(id: 'a', title: 'A', kind: ChildProgressKind.lesson),
        isFalse);
    expect(
        await writer(repo, '')
            .record(id: 'a', title: 'A', kind: ChildProgressKind.lesson),
        isFalse);
    expect(repo.writes, isEmpty);
  });

  test('repository failure is swallowed', () async {
    final repo = FakeProgressRepo(failWith: StateError('offline'));
    expect(
        await writer(repo, 'kid1')
            .record(id: 'a', title: 'A', kind: ChildProgressKind.lesson),
        isFalse);
  });

  test('uid lookup failure is swallowed', () async {
    final w = ChildProgressWriter(
      repository: FakeProgressRepo(),
      childUid: () async => throw StateError('no family'),
    );
    expect(
        await w.record(id: 'a', title: 'A', kind: ChildProgressKind.lesson),
        isFalse);
  });

  test('a hanging write times out instead of blocking', () async {
    final repo = FakeProgressRepo(hang: true);
    expect(
        await writer(repo, 'kid1')
            .record(id: 'a', title: 'A', kind: ChildProgressKind.lesson),
        isFalse);
  });

  test('blank title falls back to the id', () async {
    final repo = FakeProgressRepo();
    await writer(repo, 'kid1')
        .record(id: 'a1', title: '  ', kind: ChildProgressKind.lesson);
    expect(repo.writes.single.$2.lessonTitle, 'a1');
  });

  test('helpers', () {
    expect(minutesBetween(fixed, fixed.add(const Duration(seconds: 59))), isNull);
    expect(minutesBetween(fixed, fixed.add(const Duration(minutes: 3))), 3);
    expect(minutesBetween(fixed, fixed.subtract(const Duration(minutes: 3))),
        isNull);
    expect(percentScore(1, 0), isNull);
    expect(percentScore(7, 7), 100);
    expect(percentScore(1, 3), 33);
  });
}
