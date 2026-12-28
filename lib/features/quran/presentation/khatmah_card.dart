import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/core/sound/sound_services.dart' show kSurahAyahCounts;
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/quran_providers.dart';
import '../domain/khatmah.dart';

/// Reading the whole Qur'an once, at the pace the person chooses. Gentle by
/// design: it shows how far they have read and a daily size that would finish
/// on time, never a count of missed days.
class KhatmahCard extends ConsumerWidget {
  const KhatmahCard({super.key});

  static String _words(int days) => switch (days) {
    30 => '30 days (one juz a day)',
    60 => '60 days',
    90 => '90 days',
    180 => '6 months',
    _ => '$days days',
  };

  static String _date(DateTime d) {
    const List<String> m = <String>[
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${d.day} ${m[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final KhatmahPlan? plan = ref.watch(khatmahProvider);
    // Rebuild when the reading place moves.
    ref.watch(readingPositionProvider);
    if (plan == null) {
      return GlassCard(
        semanticsLabel: 'Start a khatmah, reading the whole Quran',
        onTap: () => _choose(context, ref),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: <Widget>[
            const Icon(Icons.flag_outlined, color: AppColors.gold, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Start a khatmah', style: AppText.body),
                  Text(
                    'Read the whole Qur\u2019an at a pace you choose',
                    style: AppText.caption,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.gold, size: 18),
          ],
        ),
      );
    }
    final int reached = ayahsReached(
      ref.read(readingPositionProvider.notifier).positions,
      kSurahAyahCounts,
    );
    final DateTime now = DateTime.now();
    final KhatmahStatus s = khatmahStatus(plan: plan, reached: reached, now: now);
    final int pct = (s.fraction * 100).floor();
    final String line = s.finished
        ? 'You have read through the whole Qur\u2019an. Alhamdulillah.'
        : s.daysLeft == 0
        ? 'Your date has come. Finish at your own pace, there is no rush.'
        : s.onPace
        ? 'About ${s.perDay} ayat a day finishes by ${_date(plan.finishDate)}.'
        : 'A little behind, and that is fine. About ${s.perDay} ayat a day '
              'finishes by ${_date(plan.finishDate)}.';
    return GlassCard(
      semanticsLabel: 'Khatmah progress $pct percent',
      padding: const EdgeInsets.fromLTRB(16, 14, 8, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.flag, color: AppColors.gold, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Khatmah \u00b7 $pct% \u00b7 ${s.reached} of $kQuranAyahTotal ayat',
                  style: AppText.body.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              PopupMenuButton<String>(
                tooltip: 'Khatmah options',
                icon: const Icon(Icons.more_vert, color: AppColors.gold),
                onSelected: (String v) {
                  if (v == 'change') _choose(context, ref);
                  if (v == 'stop') ref.read(khatmahProvider.notifier).clear();
                },
                itemBuilder: (_) => const <PopupMenuEntry<String>>[
                  PopupMenuItem<String>(
                    value: 'change',
                    child: Text('Start again'),
                  ),
                  PopupMenuItem<String>(
                    value: 'stop',
                    child: Text('Remove khatmah'),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: s.fraction,
              minHeight: 8,
              color: AppColors.gold,
              backgroundColor: AppColors.gold.withValues(alpha: 0.18),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Text(line, style: AppText.caption),
          ),
        ],
      ),
    );
  }

  Future<void> _choose(BuildContext context, WidgetRef ref) async {
    final int? days = await showModalBottomSheet<int>(
      context: context,
      builder: (BuildContext ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Finish the Qur\u2019an in\u2026'),
            ),
            for (final int d in kKhatmahChoices)
              ListTile(
                title: Text(_words(d)),
                onTap: () => Navigator.of(ctx).pop(d),
              ),
          ],
        ),
      ),
    );
    if (days != null) await ref.read(khatmahProvider.notifier).start(days);
  }
}
