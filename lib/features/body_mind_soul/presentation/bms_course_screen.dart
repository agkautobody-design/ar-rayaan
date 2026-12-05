/// "Healthy living in Islam, 7 days": one small step a day. The course keeps
/// its own progress on the device, and each day links to its topic cards.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/gold_button.dart';
import '../../../app/theme/widgets/icon_tile.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/bms_providers.dart';
import '../domain/bms_models.dart';
import 'bms_routes.dart';
import 'bms_widgets.dart';

class BmsCourseScreen extends ConsumerWidget {
  const BmsCourseScreen({super.key, this.day});

  /// 1 to 7 for a day page; null for the overview.
  final int? day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<BmsData> data = ref.watch(bmsDataProvider);
    final BmsProgress progress = ref.watch(bmsProgressProvider);
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: data.when(
            loading: () => ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              children: const <Widget>[
                ScreenHeader(title: '7-day course'),
                BmsLoading(),
              ],
            ),
            error: (Object e, StackTrace s) => ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              children: <Widget>[
                const ScreenHeader(title: '7-day course'),
                BmsLoadError(onRetry: () => ref.invalidate(bmsDataProvider)),
              ],
            ),
            data: (BmsData d) {
              final int? n = day;
              BmsCourseDay? found;
              if (n != null) {
                for (final BmsCourseDay c in d.course) {
                  if (c.day == n) found = c;
                }
              }
              return ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                children: found == null
                    ? _overview(context, d, progress)
                    : _dayPage(context, ref, d, found, progress),
              );
            },
          ),
        ),
      ),
    );
  }

  List<Widget> _overview(BuildContext context, BmsData d, BmsProgress p) {
    return <Widget>[
      const ScreenHeader(title: '7-day course'),
      const BmsReviewLabels(reviewKey: 'bms.course'),
      Text(
        'Healthy living in Islam, one small step a day. Each day has a topic '
        'to read and one thing to try. Nothing is counted against you: a missed day '
        'costs nothing.',
        style: AppText.body.copyWith(height: 1.55),
      ),
      const SizedBox(height: 8),
      Text(
        '${p.courseDone.length} of ${d.course.length} days done',
        style: AppText.titleMedium.copyWith(color: AppColors.gold),
      ),
      const SizedBox(height: 12),
      for (final BmsCourseDay c in d.course)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: GlassCard(
            blur: false,
            padding: const EdgeInsets.all(14),
            semanticsLabel:
                'Day ${c.day}: ${c.title}. ${p.courseDone.contains(c.day) ? 'Done.' : 'Not done yet.'}',
            onTap: () => context.push(BmsRoutes.courseDay(c.day)),
            child: Row(
              children: <Widget>[
                IconTile(
                  icon: p.courseDone.contains(c.day)
                      ? Icons.check
                      : Icons.circle_outlined,
                  size: 40,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text('Day ${c.day}', style: AppText.eyebrow),
                      Text(c.title, style: AppText.titleMedium),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.gold),
              ],
            ),
          ),
        ),
      const BmsNotAdvice(),
    ];
  }

  List<Widget> _dayPage(BuildContext context, WidgetRef ref, BmsData d,
      BmsCourseDay c, BmsProgress p) {
    final bool done = p.courseDone.contains(c.day);
    final bool hasNext = d.course.any((BmsCourseDay x) => x.day == c.day + 1);
    return <Widget>[
      ScreenHeader(title: 'Day ${c.day}'),
      Text(c.title, style: AppText.displayMedium.copyWith(fontSize: 24)),
      const SizedBox(height: 12),
      const BmsSectionTitle('Read'),
      for (final String id in c.topics)
        if (d.topic(id) != null) BmsTopicTile(d.topic(id)!, showPillar: false),
      const BmsSectionTitle('Try today'),
      GlassCard(
        strong: true,
        padding: const EdgeInsets.all(16),
        child: Text(c.doToday, style: AppText.body.copyWith(height: 1.6, fontSize: 16)),
      ),
      const BmsSectionTitle('Think about it'),
      Text(c.reflect, style: AppText.body.copyWith(height: 1.55)),
      const SizedBox(height: 16),
      GoldButton(
        label: done ? 'Marked done. Tap to undo' : 'Mark this day done',
        onPressed: () => ref
            .read(bmsProgressProvider.notifier)
            .setCourseDay(c.day, !done),
      ),
      if (hasNext)
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: GoldButton(
            label: 'Next day',
            onPressed: () => context.pushReplacement(BmsRoutes.courseDay(c.day + 1)),
          ),
        ),
      const BmsNotAdvice(),
    ];
  }
}
