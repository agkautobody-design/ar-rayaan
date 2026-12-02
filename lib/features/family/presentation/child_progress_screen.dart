import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../academy/application/academy_progress_providers.dart';
import '../../academy/application/child_progress_writer.dart';
import '../../academy/data/academy_progress_repository.dart';
import '../application/family_providers.dart';
import '../domain/family_models.dart';
import '../domain/mastery_summary.dart';
import 'mastery_summary_header.dart';

/// A parent's view of one child: a calm "what has been learned" summary on
/// top, then the finished lessons, newest first.
/// Reached from Family management → "Learning summary" (or "View Progress").
///
/// DATA: both parts are built only from the synced entries behind
/// [childProgressProvider] (`academy_progress/{childUid}/entries`). Lesson
/// progress and the review queue the Academy keeps while a child learns are
/// stored on that child's own device, so review-due counts are not available
/// here and are not shown.
class ChildProgressScreen extends ConsumerWidget {
  const ChildProgressScreen({super.key, required this.childId});
  final String childId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(childProgressProvider(childId));
    return Scaffold(
      backgroundColor: AppColors.night,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text('Progress', style: AppText.displayMedium),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          tooltip: 'Back',
          onPressed: () => context.pop(),
        ),
      ),
      body: progress.when(
        data: (entries) => _Body(
          childId: childId,
          entries: [...entries]..sort((a, b) => b.completedAt.compareTo(a.completedAt)),
        ),
        loading: () => const Center(child: CircularProgressIndicator(color: AppColors.gold)),
        error: (e, _) => const Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Text(
              'Progress could not be loaded right now. Please try again in a moment.',
              style: AppText.body,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}

class _Body extends ConsumerWidget {
  const _Body({required this.childId, required this.entries});
  final String childId;
  final List<AcademyProgressEntry> entries;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String? name;
    for (final c in ref.watch(childrenProvider).valueOrNull ?? const <Child>[]) {
      if (c.id == childId) name = firstNameOf(c.name);
    }
    final summary = MasterySummary.fromLessons([
      for (final e in entries)
        if (!isExamEntryId(e.lessonId))
          MasteryLesson(lessonId: e.lessonId, completedAt: e.completedAt),
    ]);
    return ListView.separated(
      padding: const EdgeInsetsDirectional.all(16),
      itemCount: entries.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (_, i) {
        if (i == 0) return MasterySummaryHeader(summary: summary, firstName: name);
        return _LessonCard(entry: entries[i - 1]);
      },
    );
  }
}

class _LessonCard extends StatelessWidget {
  const _LessonCard({required this.entry});
  final AcademyProgressEntry entry;

  @override
  Widget build(BuildContext context) {
    final e = entry;
    final d = e.completedAt;
    final when = '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
    final bits = <String>[
      when,
      if (e.score != null) 'Score ${e.score}/100',
      if (e.timeSpentMinutes != null) '${e.timeSpentMinutes} min',
    ];
    return Container(
      padding: const EdgeInsetsDirectional.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(e.lessonTitle, style: AppText.label.copyWith(color: Colors.white)),
          const SizedBox(height: 4),
          Text(bits.join('  ·  '), style: AppText.caption.copyWith(color: Colors.white70)),
          if (e.notes != null && e.notes!.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(e.notes!, style: AppText.caption.copyWith(color: Colors.white54)),
          ],
        ],
      ),
    );
  }
}
