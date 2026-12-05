/// Home: one small card, a different topic each day, from the ones that are
/// fit for everyone. It says nothing while the cards load and shows nothing if
/// they cannot be read, so Home never has a hole or an error because of it.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/bms_providers.dart';
import '../domain/bms_models.dart';
import 'bms_routes.dart';
import 'bms_widgets.dart';

class BmsHomeCard extends ConsumerWidget {
  const BmsHomeCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<BmsData> data = ref.watch(bmsDataProvider);
    return data.maybeWhen(
      data: (BmsData d) {
        final BmsTopic t = d.dailyTopic(DateTime.now());
        return GlassCard(
          key: const Key('home-bms-card'),
          blur: false,
          padding: const EdgeInsets.all(16),
          semanticsLabel:
              'Body, Mind and Soul. Today: ${t.title}. ${t.summary}',
          onTap: () => context.push(BmsRoutes.topicOf(t.id)),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('BODY, MIND AND SOUL', style: AppText.eyebrow),
                    const SizedBox(height: 6),
                    Text(t.title, style: AppText.titleMedium),
                    const SizedBox(height: 4),
                    Text(t.summary,
                        style: AppText.bodyMuted.copyWith(fontSize: 14, height: 1.45)),
                    const SizedBox(height: 8),
                    BmsEvidenceChip(t.evidence),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              const Icon(Icons.chevron_right, color: AppColors.gold),
            ],
          ),
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}
