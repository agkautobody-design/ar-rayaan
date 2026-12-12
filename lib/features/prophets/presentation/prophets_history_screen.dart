import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/core/scholar_review.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/needs_internet_view.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../data/prophets_history_provider.dart';
import 'prophets_widgets.dart';

/// The History of the Prophets: one card per prophet, in order, from Adam to
/// Muhammad. Era text only; no dates are invented.
class ProphetsHistoryScreen extends ConsumerStatefulWidget {
  const ProphetsHistoryScreen({super.key});

  @override
  ConsumerState<ProphetsHistoryScreen> createState() => _State();
}

class _State extends ConsumerState<ProphetsHistoryScreen> {
  final TextEditingController _c = TextEditingController();
  String _q = '';

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<ProphetsHistoryData> data = ref.watch(prophetsHistoryProvider);
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: data.when(
            loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.gold)),
            error: (Object e, StackTrace s) => Column(
              key: const Key('prophets-history-error'),
              children: <Widget>[
                const ScreenHeader(title: 'History of the Prophets', close: true),
                Expanded(
                  child: NeedsInternetView(
                    what: 'the History of the Prophets',
                    hint: 'It could not be loaded. Check your connection and try again.',
                    onRetry: () => ref.invalidate(prophetsHistoryProvider),
                  ),
                ),
              ],
            ),
            data: _body,
          ),
        ),
      ),
    );
  }

  Widget _body(ProphetsHistoryData d) {
    final String q = _q.trim().toLowerCase();
    final List<ProphetHistory> shown =
        d.prophets.where((ProphetHistory p) => p.matches(q)).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      children: <Widget>[
        const ScreenHeader(
            title: 'History of the Prophets', close: true, titleMaxLines: 3),
        if (d.reviewNeeded)
          const ScholarReviewNote(
            reviewKey: 'story.prophets',
            padding: EdgeInsets.only(bottom: 8),
          ),
        if (d.note != null)
          Text(d.note!, style: AppText.bodyMuted.copyWith(height: 1.55)),
        if (d.quranNote != null) ...<Widget>[
          const SizedBox(height: 10),
          GlassCard(
            blur: false,
            padding: const EdgeInsets.all(14),
            child: Text(d.quranNote!,
                key: const Key('prophets-quran-note'),
                style: AppText.bodyMuted.copyWith(height: 1.55)),
          ),
        ],
        const SizedBox(height: 14),
        TextField(
          key: const Key('prophets-search'),
          controller: _c,
          onChanged: (String v) => setState(() => _q = v),
          style: const TextStyle(fontSize: 16),
          decoration: InputDecoration(
            hintText: 'Find a prophet (English, familiar name or Arabic)',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: _q.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    constraints: const BoxConstraints(minWidth: 56, minHeight: 56),
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      _c.clear();
                      setState(() => _q = '');
                    },
                  ),
          ),
        ),
        const SizedBox(height: 14),
        if (shown.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Text('No prophet in this list matches that name.',
                key: const Key('prophets-no-match'), style: AppText.bodyMuted),
          ),
        for (int i = 0; i < shown.length; i++)
          _TimelineRow(p: shown[i], last: i == shown.length - 1),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.p, required this.last});
  final ProphetHistory p;
  final bool last;

  @override
  Widget build(BuildContext context) {
    // The line between cards is plain: the data carries no "gap" marker.
    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: <Widget>[
        SizedBox(
          width: 22,
          child: Column(children: <Widget>[
            const SizedBox(height: 22),
            Container(
              width: 12,
              height: 12,
              decoration: const BoxDecoration(
                  color: AppColors.gold, shape: BoxShape.circle),
            ),
            if (!last)
              Expanded(
                child: Container(
                    width: 2, color: AppColors.gold.withValues(alpha: 0.5)),
              ),
          ]),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GlassCard(
              key: Key('prophet-card-${p.id}'),
              blur: false,
              padding: const EdgeInsets.all(16),
              semanticsLabel: 'Open the page for ${p.name}',
              onTap: () => context.open('${AppRoutes.prophetsHistory}/${p.id}'),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 56),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                  Wrap(
                    spacing: 10,
                    runSpacing: 2,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: <Widget>[
                      Text(p.name, style: AppText.titleMedium),
                      if (p.nameAr != null)
                        Text(p.nameAr!,
                            style: AppText.arabic
                                .copyWith(fontSize: 20, color: AppColors.gold)),
                    ],
                  ),
                  if (p.eraText != null) ...<Widget>[
                    const SizedBox(height: 4),
                    Text(p.eraText!, style: AppText.eyebrow),
                  ],
                  if (p.summary != null) ...<Widget>[
                    const SizedBox(height: 6),
                    Text(p.summary!,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.bodyMuted.copyWith(height: 1.5)),
                  ],
                  if (p.sourceLabel != null) ...<Widget>[
                    const SizedBox(height: 8),
                    ProphetLabelChip(p.sourceLabel),
                  ],
                ]),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
