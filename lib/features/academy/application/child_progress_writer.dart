import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart' hide Family;

import '../../auth/application/auth_providers.dart';
import '../../family/application/family_providers.dart';
import '../data/academy_progress_repository.dart';
import 'academy_progress_providers.dart';

/// What kind of thing a parent-visible progress entry records. The entry
/// model has no kind field, so the kind is kept in the entry's `notes` text.
enum ChildProgressKind {
  lesson('Lesson'),
  lettersLesson('Letters lesson'),
  exam('Exam');

  const ChildProgressKind(this.label);
  final String label;
}

/// Prefix of the entry id used for exams, so an exam can never share an id
/// with a lesson and the parent summary can leave exams out of lesson counts.
const String kExamEntryPrefix = 'exam.';

/// True when [lessonId] is an exam entry written by [ChildProgressWriter].
bool isExamEntryId(String lessonId) => lessonId.startsWith(kExamEntryPrefix);

/// Whole minutes between [start] and [end]; null when under a minute (an
/// honest "unknown" beats a made-up 0) or when the clock went backwards.
int? minutesBetween(DateTime start, DateTime end) {
  final int m = end.difference(start).inMinutes;
  return m >= 1 ? m : null;
}

/// 0..100 whole-number percent of [score] out of [total]; null when [total]
/// is not positive. Clamped so a bad input can never write an odd number.
int? percentScore(int score, int total) {
  if (total <= 0) return null;
  return (score * 100 / total).round().clamp(0, 100);
}

/// Writes one progress entry to `academy_progress/{childUid}/entries` when a
/// signed-in family CHILD account finishes a lesson, a letters lesson or an
/// exam. For anyone else (adult, anonymous, no family) it does nothing.
///
/// It never throws and never blocks the lesson for long: offline or rejected
/// writes are dropped silently (no queue). Only fields the entry model has
/// are written: id, title, date, optional score, optional minutes, kind.
class ChildProgressWriter {
  ChildProgressWriter({
    required AcademyProgressRepository repository,
    required Future<String?> Function() childUid,
    DateTime Function()? now,
    this.timeout = const Duration(seconds: 6),
  })  : _repo = repository,
        _childUid = childUid,
        _now = now ?? DateTime.now;

  final AcademyProgressRepository _repo;
  final Future<String?> Function() _childUid;
  final DateTime Function() _now;
  final Duration timeout;

  /// Returns true only when an entry was actually written.
  Future<bool> record({
    required String id,
    required String title,
    required ChildProgressKind kind,
    int? score,
    int? minutes,
  }) async {
    try {
      final String? uid = await _childUid().timeout(timeout);
      if (uid == null || uid.isEmpty) return false;
      final String docId = _docId(kind == ChildProgressKind.exam ? '$kExamEntryPrefix$id' : id);
      if (docId.isEmpty) return false;
      final String t = title.trim().isEmpty ? id : title.trim();
      await _repo
          .recordProgress(
            uid,
            AcademyProgressEntry(
              lessonId: docId,
              lessonTitle: t,
              completedAt: _now(),
              score: score,
              timeSpentMinutes: minutes,
              notes: kind.label,
            ),
          )
          .timeout(timeout);
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Firestore document ids cannot contain '/'.
  static String _docId(String id) => id.replaceAll('/', '_');
}

/// The signed-in user's uid when that user is a child of a family, else null.
final Provider<ChildProgressWriter> childProgressWriterProvider =
    Provider<ChildProgressWriter>((ref) {
  return ChildProgressWriter(
    repository: ref.read(academyProgressRepositoryProvider),
    childUid: () async {
      final user = await ref.read(authStateProvider.future);
      if (user == null || user.uid.isEmpty) return null;
      final family = await ref.read(familyRepositoryProvider).getFamilyForUser(user.uid);
      if (family == null) return null;
      return family.children.any((c) => c.id == user.uid) ? user.uid : null;
    },
  );
});
