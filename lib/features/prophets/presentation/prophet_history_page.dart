import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/core/scholar_review.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/needs_internet_view.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../elder/application/elder_mode.dart';
import '../data/prophets_history_provider.dart';
import 'prophets_widgets.dart';

/// One prophet's page. Everything shown comes from history.json; a field the
/// file leaves empty is not drawn.
class ProphetHistoryPage extends ConsumerWidget {
  const ProphetHistoryPage({required this.prophetId, super.key});
  final String prophetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<ProphetsHistoryData> data = ref.watch(prophetsHistoryProvider);
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: data.when(
            loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.gold)),
            error: (Object e, StackTrace s) => Column(children: <Widget>[
              const ScreenHeader(title: 'History of the Prophets'),
              Expanded(
                child: NeedsInternetView(
                  what: 'this prophet’s page',
                  hint: 'It could not be loaded. Check your connection and try again.',
                  onRetry: () => ref.invalidate(prophetsHistoryProvider),
                ),
              ),
            ]),
            data: (ProphetsHistoryData d) {
              final ProphetHistory? p = d.byId(prophetId);
              if (p == null) {
                return Column(children: <Widget>[
                  const ScreenHeader(title: 'History of the Prophets'),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text('That prophet is not in this list.',
                        key: const Key('prophet-not-found'),
                        style: AppText.bodyMuted),
                  ),
                ]);
              }
              return _Page(d: d, p: p);
            },
          ),
        ),
      ),
    );
  }
}

class _Page extends ConsumerWidget {
  const _Page({required this.d, required this.p});
  final ProphetsHistoryData d;
  final ProphetHistory p;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool elder = ref.watch(elderModeProvider);
    final int i = d.prophets.indexOf(p);
    final ProphetHistory? prev = i > 0 ? d.prophets[i - 1] : null;
    final ProphetHistory? next = i < d.prophets.length - 1 ? d.prophets[i + 1] : null;
    final List<(String, String?)> facts = <(String, String?)>[
      ('Sent to', p.sentTo),
      ('Place', p.place),
      ('Sign or mission', p.signOrMission),
    ].where(((String, String?) f) => f.$2 != null).toList();
    final bool little = p.quranLayer.length <= 2 && p.traditionLayer.isEmpty;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      children: <Widget>[
        ScreenHeader(title: p.name, titleMaxLines: 3),
        if (d.reviewNeeded)
          const ScholarReviewNote(
            reviewKey: 'story.prophets',
            padding: EdgeInsets.only(bottom: 8),
          ),
        if (p.nameAr != null)
          Text(p.nameAr!,
              key: const Key('prophet-name-ar'),
              style: AppText.arabic.copyWith(fontSize: 30, color: AppColors.gold)),
        if (p.familiar.isNotEmpty) ...<Widget>[
          const SizedBox(height: 4),
          Text('Also known as: ${p.familiar.join(', ')}', style: AppText.bodyMuted),
        ],
        if (p.eraText != null) ...<Widget>[
          const SizedBox(height: 6),
          Text(p.eraText!, style: AppText.eyebrow),
        ],
        if (p.sourceLabel != null) ...<Widget>[
          const SizedBox(height: 8),
          Align(alignment: Alignment.centerLeft, child: ProphetLabelChip(p.sourceLabel)),
        ],
        if (p.summary != null) ...<Widget>[
          const SizedBox(height: 14),
          Text(p.summary!, style: AppText.bodyMuted.copyWith(height: 1.6, fontSize: 15)),
        ],
        if (facts.isNotEmpty) ...<Widget>[
          const SizedBox(height: 14),
          GlassCard(
            blur: false,
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
              for (final (String, String?) f in facts)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                    Text(f.$1.toUpperCase(), style: AppText.eyebrow),
                    const SizedBox(height: 2),
                    Text(f.$2!, style: AppText.bodyMuted.copyWith(height: 1.5)),
                  ]),
                ),
            ]),
          ),
        ],
        if (p.keyVerses.any((ProphetVerse v) => v.why != null)) ...<Widget>[
          const SizedBox(height: 16),
          Text('KEY VERSES', style: AppText.eyebrow),
          const SizedBox(height: 6),
          for (final ProphetVerse v in p.keyVerses.where((ProphetVerse v) => v.why != null))
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassCard(
                blur: false,
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                  if (v.ref != null)
                    Text(v.ref!, style: AppText.titleMedium.copyWith(fontSize: 15)),
                  if (v.why != null)
                    Text(v.why!, style: AppText.bodyMuted.copyWith(height: 1.5)),
                  if (parseVerseRef(v.ref) != null) VerseText(ref: v.ref!),
                ]),
              ),
            ),
        ],
        if (p.quranLayer.isNotEmpty) ...<Widget>[
          const SizedBox(height: 16),
          LayerBox(
              key: const Key('layer-quran'),
              title: 'What the Qur’an says',
              rows: <Widget>[
                for (final ProphetQuranItem q in p.quranLayer)
                  QuranRow(ref: q.ref, note: q.note),
              ],
              collapseAfter: 6,
              moreNoun: 'lines',
              dashed: false),
        ],
        if (little) ...<Widget>[
          const SizedBox(height: 16),
          Container(
            key: const Key('prophet-little-data'),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.gold.withValues(alpha: 0.4)),
            ),
            child: Text('The Qur\u2019an tells us little more.',
                style: AppText.bodyMuted.copyWith(height: 1.5)),
          ),
        ],
        if (p.traditionLayer.isNotEmpty) ...<Widget>[
          const SizedBox(height: 16),
          LayerBox(
              key: const Key('layer-tradition'),
              title: 'What tradition adds (could not be checked here)',
              rows: <Widget>[
                for (final ProphetTraditionItem t in p.traditionLayer)
                  HadithRow(item: t),
              ],
              collapseAfter: 3,
              moreNoun: 'hadith',
              dashed: true),
        ],
        const SizedBox(height: 16),
        if (p.storyId != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
              key: const Key('prophet-read-story'),
              onPressed: () => context.open(
                  '${AppRoutes.storyReader}?id=${Uri.encodeQueryComponent(p.storyId!)}'),
              icon: const Icon(Icons.auto_stories_outlined, size: 18),
              label: const Text('Read the full story'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(56, 56),
                backgroundColor: AppColors.gold,
                foregroundColor: const Color(0xFF0A0F18),
              ),
            ),
            ),
          ),
        if (p.treeNodeId != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                key: const Key('prophet-open-tree'),
                onPressed: () => context.open(AppRoutes.familyTreeFocus(p.treeNodeId)),
                icon: const Icon(Icons.account_tree_outlined, size: 18),
                label: const Text('See in Family Trees'),
                style: OutlinedButton.styleFrom(minimumSize: const Size(56, 56)),
              ),
            ),
          ),
        if (p.sources.isNotEmpty) ...<Widget>[
          const SizedBox(height: 8),
          Text('SOURCES', style: AppText.eyebrow),
          const SizedBox(height: 6),
          for (final String s in p.sources)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(s, style: AppText.bodyMuted.copyWith(fontSize: 12.5)),
            ),
        ],
        const SizedBox(height: 16),
        Wrap(spacing: 10, runSpacing: 10, children: <Widget>[
          if (prev != null)
            _NavButton(
              full: elder,
              child: OutlinedButton.icon(
                key: const Key('prophet-prev'),
                onPressed: () => context
                    .pushReplacement('${AppRoutes.prophetsHistory}/${prev.id}'),
                icon: const Icon(Icons.chevron_left),
                label: Text('Before: ${prev.name}'),
                style: OutlinedButton.styleFrom(minimumSize: const Size(56, 56)),
              ),
            ),
          if (next != null)
            _NavButton(
              full: elder,
              child: OutlinedButton.icon(
                key: const Key('prophet-next'),
                onPressed: () => context
                    .pushReplacement('${AppRoutes.prophetsHistory}/${next.id}'),
                icon: const Icon(Icons.chevron_right),
                label: Text('Next: ${next.name}'),
                style: OutlinedButton.styleFrom(minimumSize: const Size(56, 56)),
              ),
            ),
        ]),
      ],
    );
  }
}

/// Full width in elder mode, so the label never has to share a line.
class _NavButton extends StatelessWidget {
  const _NavButton({required this.child, required this.full});
  final Widget child;
  final bool full;

  @override
  Widget build(BuildContext context) =>
      full ? SizedBox(width: double.infinity, child: child) : child;
}
