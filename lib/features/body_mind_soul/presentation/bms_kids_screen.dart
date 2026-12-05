/// For children: a short, gentle set (washing, teeth, nails, thanks, being
/// kind). Read with a grown-up. No alcohol, no illness claims, no quiz.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/bms_providers.dart';
import '../domain/bms_models.dart';
import 'bms_widgets.dart';

class BmsKidsScreen extends ConsumerWidget {
  const BmsKidsScreen({super.key});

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
              const ScreenHeader(title: 'For children'),
              const BmsReviewLabels(reviewKey: 'bms.kids'),
              Text(
                'Read this with a grown-up. Small ways to look after the body '
                'Allah gave us. If you feel unwell, tell a grown-up.',
                style: AppText.body.copyWith(height: 1.6, fontSize: 16),
              ),
              const SizedBox(height: 12),
              data.when(
                loading: () => const BmsLoading(),
                error: (Object e, StackTrace s) => BmsLoadError(
                  onRetry: () => ref.invalidate(bmsDataProvider),
                ),
                data: (BmsData d) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    for (final BmsTopic t in d.kidsTopics)
                      if (t.kidsLine != null && t.kidsTry != null)
                        _KidCard(
                          topic: t,
                          done: progress.ticked('kids.${t.id}', now),
                          onTick: () => ref
                              .read(bmsProgressProvider.notifier)
                              .toggleTick('kids.${t.id}', now),
                        ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _KidCard extends StatelessWidget {
  const _KidCard({
    required this.topic,
    required this.done,
    required this.onTick,
  });

  final BmsTopic topic;
  final bool done;
  final VoidCallback onTick;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        blur: false,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(topic.title, style: AppText.titleMedium),
            const SizedBox(height: 6),
            Text(topic.kidsLine!, style: AppText.body.copyWith(height: 1.6, fontSize: 16)),
            const SizedBox(height: 8),
            Text('Try this', style: AppText.eyebrow),
            const SizedBox(height: 2),
            Text(topic.kidsTry!, style: AppText.body.copyWith(height: 1.6, fontSize: 16)),
            const SizedBox(height: 10),
            BmsPill(
              label: done ? 'Done today' : 'I did it today',
              selected: done,
              onTap: onTick,
            ),
          ],
        ),
      ),
    );
  }
}
