import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../academy/application/academy_progress_providers.dart';
import '../../academy/data/academy_progress_repository.dart';

/// A parent's view of one child's finished lessons, newest first.
/// Reached from Family management → "View Progress".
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
        data: (entries) => entries.isEmpty
            ? const _Empty()
            : _List(entries: [...entries]..sort((a, b) => b.completedAt.compareTo(a.completedAt))),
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

class _Empty extends StatelessWidget {
  const _Empty();
  @override
  Widget build(BuildContext context) => const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Text(
            'No lessons finished yet. When your child completes a lesson in the Academy, it appears here.',
            style: AppText.body,
            textAlign: TextAlign.center,
          ),
        ),
      );
}

class _List extends StatelessWidget {
  const _List({required this.entries});
  final List<AcademyProgressEntry> entries;

  @override
  Widget build(BuildContext context) => ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: entries.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final e = entries[i];
          final d = e.completedAt;
          final when = '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
          final bits = <String>[
            when,
            if (e.score != null) 'Score ${e.score}/100',
            if (e.timeSpentMinutes != null) '${e.timeSpentMinutes} min',
          ];
          return Container(
            padding: const EdgeInsets.all(14),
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
        },
      );
}
