import 'package:flutter/material.dart' hide Text;

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../academy/domain/letters_meta.dart';
import '../domain/mastery_summary.dart';

/// The calm top of a parent's progress screen: what one child has learned in
/// the Academy. Shows a first name (when known), counts and a last day. It
/// has no streak, points, badge, ranking or target, no red, and never
/// compares children. Text wraps instead of clipping, so it holds at large
/// text sizes and in right-to-left screens.
class MasterySummaryHeader extends StatelessWidget {
  const MasterySummaryHeader({
    super.key,
    required this.summary,
    this.firstName,
    this.now,
  });

  final MasterySummary summary;

  /// First name only, as the family area already shows it. Null: "your child".
  final String? firstName;

  /// Test hook for "Today" / "Yesterday"; defaults to the device clock.
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final String who = firstName ?? 'your child';
    final String title = firstName == null
        ? 'What your child has learned'
        : 'What $firstName has learned';
    final DateTime clock = now ?? DateTime.now();
    return Semantics(
      container: true,
      label: title,
      child: Container(
        key: const Key('mastery-summary-header'),
        width: double.infinity,
        padding: const EdgeInsetsDirectional.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.gold.withValues(alpha: 0.35)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ExcludeSemantics(
              child: Text(title, style: AppText.titleMedium),
            ),
            const SizedBox(height: 14),
            if (summary.isEmpty)
              _Stat(
                key: const Key('mastery-empty'),
                label: 'Lessons finished',
                value: 'None yet',
                note: 'When $who finishes a lesson in the Academy, it will '
                    'appear here.',
              )
            else ...<Widget>[
              _Stat(
                key: const Key('mastery-letters'),
                label: 'Letters learned',
                value: '${summary.lettersLearned} of $kLettersAlphabetCount',
                progress: summary.lettersLearned / kLettersAlphabetCount,
              ),
              const SizedBox(height: 14),
              _Stat(
                key: const Key('mastery-letters-lessons'),
                label: 'Letters school lessons',
                value:
                    '${summary.lettersSchoolLessons} of $kLettersLessonCount',
                progress: summary.lettersSchoolLessons / kLettersLessonCount,
              ),
              const SizedBox(height: 14),
              _Stat(
                key: const Key('mastery-total'),
                label: 'Lessons finished in all schools',
                value: lessonsWord(summary.lessonsFinished),
              ),
              const SizedBox(height: 14),
              _Schools(schools: summary.schools),
              const SizedBox(height: 14),
              _Stat(
                key: const Key('mastery-last-active'),
                label: 'Last learned',
                value: lastActiveLabel(summary.lastActive, clock),
              ),
            ],
            const SizedBox(height: 14),
            Text(
              'Review reminders stay on $who’s own device, so they are '
              'not shown here.',
              key: const Key('mastery-review-note'),
              style: AppText.caption.copyWith(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}

/// One label, one value, an optional quiet bar and an optional note. Read
/// out as a single sentence.
class _Stat extends StatelessWidget {
  const _Stat({
    super.key,
    required this.label,
    required this.value,
    this.progress,
    this.note,
  });

  final String label;
  final String value;
  final double? progress;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: '$label: $value${note == null ? '' : '. $note'}',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label, style: AppText.caption.copyWith(color: Colors.white70)),
          const SizedBox(height: 2),
          Text(value, style: AppText.label.copyWith(color: Colors.white)),
          if (progress != null) ...<Widget>[
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress!.clamp(0.0, 1.0),
                minHeight: 6,
                backgroundColor: Colors.white.withValues(alpha: 0.10),
                valueColor: const AlwaysStoppedAnimation<Color>(AppColors.gold),
              ),
            ),
          ],
          if (note != null) ...<Widget>[
            const SizedBox(height: 4),
            Text(note!, style: AppText.caption.copyWith(color: Colors.white70)),
          ],
        ],
      ),
    );
  }
}

/// Lessons finished in each school, as plain rows.
class _Schools extends StatelessWidget {
  const _Schools({required this.schools});
  final List<SchoolCount> schools;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const Key('mastery-schools'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text('Lessons finished in each school',
            style: AppText.caption.copyWith(color: Colors.white70)),
        const SizedBox(height: 4),
        for (final SchoolCount s in schools)
          Semantics(
            container: true,
            label: '${s.label}: ${lessonsWord(s.lessons)}',
            excludeSemantics: true,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(top: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: Text(s.label,
                        style: AppText.body.copyWith(color: Colors.white)),
                  ),
                  const SizedBox(width: 12),
                  Text(lessonsWord(s.lessons),
                      style: AppText.label.copyWith(color: Colors.white)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
