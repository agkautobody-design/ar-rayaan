/// Myth check: things people say, and what the research and the faith
/// actually say. The claim is quoted so it can be checked; it is never
/// presented as true.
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

class BmsMythScreen extends ConsumerStatefulWidget {
  const BmsMythScreen({super.key});

  @override
  ConsumerState<BmsMythScreen> createState() => _BmsMythScreenState();
}

class _BmsMythScreenState extends ConsumerState<BmsMythScreen> {
  final Set<String> _open = <String>{};

  @override
  Widget build(BuildContext context) {
    final AsyncValue<BmsData> data = ref.watch(bmsDataProvider);
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              const ScreenHeader(title: 'Myth check'),
              const BmsReviewLabels(reviewKey: 'bms.myths'),
              Text(
                'Things people say. Tap one to see what we found. A myth is '
                'shown so it can be checked, not because it is true.',
                style: AppText.body.copyWith(height: 1.55),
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
                    for (final BmsMyth m in d.myths) _card(context, d, m),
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

  Widget _card(BuildContext context, BmsData d, BmsMyth m) {
    final bool open = _open.contains(m.id);
    final BmsTopic? topic = d.topic(m.topic);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        blur: false,
        padding: const EdgeInsets.all(14),
        semanticsLabel:
            'Claim: ${m.claim} ${open ? 'What we found: ${m.truth}' : 'Tap to see what we found.'}',
        onTap: () => setState(() {
          if (!_open.remove(m.id)) _open.add(m.id);
        }),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('People say', style: AppText.eyebrow),
            const SizedBox(height: 4),
            Text('“${m.claim}”',
                style: AppText.titleMedium.copyWith(height: 1.4)),
            const SizedBox(height: 8),
            if (!open)
              Row(
                children: <Widget>[
                  Flexible(
                    child: Text('Tap to see what we found',
                        style: AppText.body.copyWith(color: AppColors.gold)),
                  ),
                  const SizedBox(width: 6),
                  const Icon(Icons.expand_more, color: AppColors.gold),
                ],
              )
            else ...<Widget>[
              Text('What we found', style: AppText.eyebrow),
              const SizedBox(height: 4),
              Text(m.truth, style: AppText.body.copyWith(height: 1.55)),
              const SizedBox(height: 8),
              BmsEvidenceChip(m.label),
              if (topic != null) ...<Widget>[
                const SizedBox(height: 12),
                GoldButton(
                  label: 'Read the full card',
                  onPressed: () => context.push(BmsRoutes.topicOf(topic.id)),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
