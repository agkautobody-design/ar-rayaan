/// Taught then, studied now: every dated pair in one list, oldest research
/// first. Dates, not proof.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/bms_providers.dart';
import '../domain/bms_extra_models.dart';
import 'bms_then_now_widgets.dart';
import 'bms_widgets.dart';

class BmsTimelineScreen extends ConsumerWidget {
  const BmsTimelineScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<BmsTimeline> t = ref.watch(bmsTimelineProvider);
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              const ScreenHeader(title: 'Taught then, studied now'),
              const BmsReviewLabels(reviewKey: 'bms.timeline'),
              t.when(
                loading: () => const BmsLoading(),
                error: (Object e, StackTrace s) =>
                    BmsLoadError(onRetry: () => ref.invalidate(bmsTimelineProvider)),
                data: (BmsTimeline tl) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(tl.intro, style: AppText.body.copyWith(height: 1.55)),
                    const SizedBox(height: 12),
                    for (final BmsThenNow e in tl.byYear)
                      BmsThenNowCard(entry: e, timeline: tl),
                  ],
                ),
              ),
              const BmsNotAdvice(),
            ],
          ),
        ),
      ),
    );
  }
}
