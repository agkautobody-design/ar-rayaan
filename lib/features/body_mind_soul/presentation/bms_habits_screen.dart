/// My habits: small things the person chose to try. A tick is for today only.
/// No streaks and no shame: the only count shown is how many of the last
/// seven days had something ticked, and a missed day costs nothing.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/gold_button.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/bms_providers.dart';
import '../domain/bms_models.dart';
import 'bms_routes.dart';
import 'bms_widgets.dart';

class BmsHabitsScreen extends ConsumerWidget {
  const BmsHabitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<BmsData> data = ref.watch(bmsDataProvider);
    final BmsProgress progress = ref.watch(bmsProgressProvider);
    final DateTime now = DateTime.now();
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              const ScreenHeader(title: 'My habits'),
              Text(
                'Small things you chose to try. Tick one when you do it. '
                'Nothing is counted against you, and a missed day costs nothing.',
                style: AppText.body.copyWith(height: 1.55),
              ),
              const SizedBox(height: 10),
              Text(
                'Active ${progress.activeDaysInWeek(now)} of the last 7 days',
                style: AppText.titleMedium.copyWith(color: AppColors.gold),
              ),
              const SizedBox(height: 12),
              data.when(
                loading: () => const BmsLoading(),
                error: (Object e, StackTrace s) => BmsLoadError(
                  onRetry: () => ref.invalidate(bmsDataProvider),
                ),
                data: (BmsData d) {
                  final List<BmsTopic> chosen = <BmsTopic>[
                    for (final BmsTopic t in d.topics)
                      if (progress.habits.contains(t.id)) t,
                  ];
                  if (chosen.isEmpty) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const BmsEmpty(
                          'You have not picked any habits yet. Open a topic and '
                          'tap "Add to My habits" on its last step.',
                        ),
                        GoldButton(
                          label: 'Browse topics',
                          onPressed: () => context.push(BmsRoutes.topics),
                        ),
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      for (final BmsTopic t in chosen)
                        _HabitRow(
                          topic: t,
                          ticked: progress.ticked(t.id, now),
                          onTick: () => ref
                              .read(bmsProgressProvider.notifier)
                              .toggleTick(t.id, now),
                          onRemove: () => ref
                              .read(bmsProgressProvider.notifier)
                              .toggleHabit(t.id),
                        ),
                    ],
                  );
                },
              ),
              const BmsNotAdvice(),
            ],
          ),
        ),
      ),
    );
  }
}

class _HabitRow extends StatelessWidget {
  const _HabitRow({
    required this.topic,
    required this.ticked,
    required this.onTick,
    required this.onRemove,
  });

  final BmsTopic topic;
  final bool ticked;
  final VoidCallback onTick;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        blur: false,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(topic.title, style: AppText.titleMedium),
            const SizedBox(height: 4),
            Text(topic.tryToday, style: AppText.body.copyWith(height: 1.5)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                BmsPill(
                  label: ticked ? 'Done today' : 'I did this today',
                  selected: ticked,
                  onTap: onTick,
                ),
                BmsPill(label: 'Remove', selected: false, onTap: onRemove),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
