/// The side-by-side card: what was taught, and what was studied later.
/// Dates only. The card never says the teaching was given for a health
/// reason, and says so when a practice is older than Islam or was not
/// claimed by the teaching.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/core/open_link.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/bms_providers.dart';
import '../domain/bms_extra_models.dart';
import 'bms_widgets.dart';

class BmsThenNowCard extends StatelessWidget {
  const BmsThenNowCard({required this.entry, required this.timeline, super.key});

  final BmsThenNow entry;
  final BmsTimeline timeline;

  String get _gapLine {
    switch (entry.kind) {
      case BmsThenNowKind.first:
        return 'The teaching came ${bmsApproxYears(timeline.gapYears(entry))} '
            'before this research.';
      case BmsThenNowKind.older:
        return 'People used this ${bmsApproxYears(timeline.olderByYears(entry))} '
            'before Islam. Islam did not invent it. It gave it a place in worship.';
      case BmsThenNowKind.context:
        return 'The teaching did not claim this. It is shown so it is not '
            'mistaken for a claim.';
    }
  }

  Widget _col(String eyebrow, String year, String text, {String? ref, Widget? link}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(eyebrow, style: AppText.eyebrow),
        const SizedBox(height: 2),
        Text(year, style: AppText.titleMedium.copyWith(color: AppColors.gold)),
        if (ref != null) ...<Widget>[
          const SizedBox(height: 2),
          Text(ref, style: AppText.caption.copyWith(fontSize: 12)),
        ],
        const SizedBox(height: 6),
        Text(text, style: AppText.body.copyWith(fontSize: 14, height: 1.5)),
        if (link != null) link,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final Widget taught = _col(
      'Taught',
      entry.kind == BmsThenNowKind.older ? 'Islam, from ${timeline.taughtYear} CE' : 'From ${timeline.taughtYear} CE',
      entry.taughtText,
      ref: entry.taughtRef,
    );
    final Widget studied = _col(
      'Studied',
      bmsYearLabel(entry.found.year),
      entry.found.text,
      link: _SourceLine(entry.found.sourceTitle, entry.found.url),
    );
    final bool wide = MediaQuery.sizeOf(context).width >= 560 &&
        MediaQuery.textScalerOf(context).scale(16) <= 18;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        blur: false,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(entry.kind.label, style: AppText.eyebrow),
            const SizedBox(height: 2),
            Text(entry.title, style: AppText.titleMedium),
            const SizedBox(height: 10),
            if (entry.before != null) ...<Widget>[
              _col('Before Islam', bmsYearLabel(entry.before!.year), entry.before!.text,
                  link: _SourceLine(entry.before!.sourceTitle, entry.before!.url)),
              const SizedBox(height: 10),
            ],
            if (wide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(child: taught),
                  const SizedBox(width: 16),
                  Expanded(child: studied),
                ],
              )
            else ...<Widget>[
              taught,
              const SizedBox(height: 12),
              studied,
            ],
            const SizedBox(height: 10),
            Text(_gapLine, style: AppText.body.copyWith(fontSize: 14, height: 1.5)),
            if (entry.note.isNotEmpty) ...<Widget>[
              const SizedBox(height: 6),
              Text(entry.note,
                  style: AppText.caption.copyWith(fontSize: 12, height: 1.5)),
            ],
          ],
        ),
      ),
    );
  }
}

class _SourceLine extends StatelessWidget {
  const _SourceLine(this.title, this.url);
  final String title;
  final String url;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      button: true,
      label: 'Open source: $title',
      excludeSemantics: true,
      onTap: () => openLinkWithFeedback(context, Uri.tryParse(url)),
      child: InkWell(
        onTap: () => openLinkWithFeedback(context, Uri.tryParse(url)),
        borderRadius: BorderRadius.circular(8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            children: <Widget>[
              const Icon(Icons.open_in_new, size: 16, color: AppColors.gold),
              const SizedBox(width: 8),
              Expanded(
                child: Text(title,
                    style: AppText.body.copyWith(
                      fontSize: 13,
                      color: AppColors.gold,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.gold,
                    )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The cards for one topic, or nothing when it has none.
class BmsTopicThenNow extends ConsumerWidget {
  const BmsTopicThenNow({required this.topicId, super.key});
  final String topicId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<BmsTimeline> t = ref.watch(bmsTimelineProvider);
    return t.maybeWhen(
      data: (BmsTimeline tl) {
        final List<BmsThenNow> items = tl.forTopic(topicId);
        if (items.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 8),
            const BmsSectionTitle('Taught then, studied now'),
            for (final BmsThenNow e in items) BmsThenNowCard(entry: e, timeline: tl),
          ],
        );
      },
      orElse: () => const SizedBox.shrink(),
    );
  }
}
