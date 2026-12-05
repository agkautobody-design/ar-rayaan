/// Khutbah outlines: a list, and a reader. Original drafts. Worship first;
/// what research found sits in its own labelled box with its strength.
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
import '../domain/bms_extra_models.dart';
import '../domain/bms_models.dart';
import 'bms_routes.dart';
import 'bms_widgets.dart';

class BmsKhutbahListScreen extends ConsumerWidget {
  const BmsKhutbahListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<BmsKhutbahs> k = ref.watch(bmsKhutbahsProvider);
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              const ScreenHeader(title: 'Khutbah outlines'),
              const BmsReviewLabels(reviewKey: 'bms.khutbahs'),
              k.when(
                loading: () => const BmsLoading(),
                error: (Object e, StackTrace s) =>
                    BmsLoadError(onRetry: () => ref.invalidate(bmsKhutbahsProvider)),
                data: (BmsKhutbahs d) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(d.intro, style: AppText.body.copyWith(height: 1.55)),
                    const SizedBox(height: 12),
                    for (final BmsKhutbah x in d.items)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: GlassCard(
                          blur: false,
                          padding: const EdgeInsets.all(14),
                          semanticsLabel:
                              '${x.title}. ${x.summary} About ${x.minutes} minutes.',
                          onTap: () => context.push(BmsRoutes.khutbahOf(x.id)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(x.title, style: AppText.titleMedium),
                              const SizedBox(height: 4),
                              Text(x.summary,
                                  style: AppText.bodyMuted
                                      .copyWith(fontSize: 14, height: 1.45)),
                              const SizedBox(height: 8),
                              Text('About ${x.minutes} minutes · ${x.occasion}',
                                  style: AppText.caption.copyWith(fontSize: 12)),
                            ],
                          ),
                        ),
                      ),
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

class BmsKhutbahScreen extends ConsumerWidget {
  const BmsKhutbahScreen({required this.khutbahId, super.key});

  final String khutbahId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<BmsKhutbahs> k = ref.watch(bmsKhutbahsProvider);
    final BmsData? topics = ref.watch(bmsDataProvider).valueOrNull;
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              const ScreenHeader(title: 'Khutbah outline'),
              const BmsReviewLabels(reviewKey: 'bms.khutbahs'),
              k.when(
                loading: () => const BmsLoading(),
                error: (Object e, StackTrace s) =>
                    BmsLoadError(onRetry: () => ref.invalidate(bmsKhutbahsProvider)),
                data: (BmsKhutbahs d) {
                  final BmsKhutbah? x = d.byId(khutbahId);
                  if (x == null) {
                    return Column(children: <Widget>[
                      const BmsEmpty('That khutbah was not found.'),
                      GoldButton(
                        label: 'See all khutbahs',
                        onPressed: () => context.go(BmsRoutes.khutbahs),
                      ),
                    ]);
                  }
                  return _body(context, x, topics);
                },
              ),
              const BmsNotAdvice(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context, BmsKhutbah x, BmsData? topics) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(x.title, style: AppText.titleMedium.copyWith(fontSize: 22, height: 1.3)),
        const SizedBox(height: 4),
        Text('About ${x.minutes} minutes · ${x.occasion}',
            style: AppText.caption.copyWith(fontSize: 12)),
        const SizedBox(height: 12),
        for (final BmsKhutbahSection s in x.sections) ...<Widget>[
          BmsSectionTitle(s.heading),
          for (final String p in s.paragraphs)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(p, style: AppText.body.copyWith(height: 1.6)),
            ),
          for (final BmsKhutbahRef r in s.refs)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                blur: false,
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(r.ref, style: AppText.eyebrow),
                    const SizedBox(height: 4),
                    Text(r.text, style: AppText.body.copyWith(fontSize: 14, height: 1.5)),
                  ],
                ),
              ),
            ),
          if (s.science != null) _scienceBox(context, s.science!, topics),
          const SizedBox(height: 8),
        ],
        const BmsSectionTitle('To do this week'),
        Text(x.closingAction, style: AppText.body.copyWith(height: 1.6)),
        const SizedBox(height: 12),
        const BmsSectionTitle('Closing dua, in plain English'),
        Text(x.closingDua, style: AppText.body.copyWith(height: 1.6)),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _scienceBox(BuildContext context, BmsKhutbahScience sc, BmsData? topics) {
    final BmsTopic? t = topics?.topic(sc.topic);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GlassCard(
        blur: false,
        padding: const EdgeInsets.all(12),
        onTap: t == null ? null : () => context.push(BmsRoutes.topicOf(t.id)),
        semanticsLabel: 'What research found. ${sc.line}',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('What research found (separate from the teaching)',
                style: AppText.eyebrow.copyWith(color: AppColors.gold)),
            const SizedBox(height: 4),
            Text(sc.line, style: AppText.body.copyWith(fontSize: 14, height: 1.5)),
            if (t != null) ...<Widget>[
              const SizedBox(height: 8),
              BmsEvidenceChip(t.evidence),
              const SizedBox(height: 4),
              Text('Tap to read the full topic',
                  style: AppText.caption.copyWith(fontSize: 12)),
            ],
          ],
        ),
      ),
    );
  }
}
