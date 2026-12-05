/// Body, Mind and Soul: the front door. A search box, the three pillars and a
/// few ways in. Everything on it is one tap from a plain-words screen.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/icon_tile.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/bms_providers.dart';
import '../domain/bms_models.dart';
import 'bms_evidence_sheet.dart';
import 'bms_routes.dart';
import 'bms_widgets.dart';

class BmsHubScreen extends ConsumerStatefulWidget {
  const BmsHubScreen({super.key});

  @override
  ConsumerState<BmsHubScreen> createState() => _BmsHubScreenState();
}

class _BmsHubScreenState extends ConsumerState<BmsHubScreen> {
  final TextEditingController _query = TextEditingController();

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  void _search() {
    final String q = _query.text.trim();
    context.push(q.isEmpty ? BmsRoutes.ask : BmsRoutes.askOf(q));
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<BmsData> data = ref.watch(bmsDataProvider);
    final BmsProgress progress = ref.watch(bmsProgressProvider);
    final int due = progress.due(DateTime.now()).length;

    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              const ScreenHeader(title: 'Body, Mind and Soul'),
              const BmsReviewLabels(reviewKey: 'bms'),
              Text(
                'How worship and a life lived by Islam relate to the body, '
                'the mind and the soul. What the faith teaches comes first. '
                'What research found is shown separately, with how strong it is.',
                style: AppText.body.copyWith(height: 1.55),
              ),
              const SizedBox(height: 16),
              _SearchBox(controller: _query, onSearch: _search),
              const SizedBox(height: 8),
              data.when(
                loading: () => const BmsLoading(),
                error: (Object e, StackTrace s) => BmsLoadError(
                  onRetry: () => ref.invalidate(bmsDataProvider),
                ),
                data: (BmsData d) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const BmsSectionTitle('Explore'),
                    for (final BmsPillar p in BmsPillar.values)
                      _RowCard(
                        icon: _pillarIcon(p),
                        title: p.title,
                        subtitle:
                            '${p.line} · ${d.inPillar(p).length} topics',
                        onTap: () => context
                            .push(BmsRoutes.topicsOf(pillar: p.name)),
                      ),
                    const BmsSectionTitle('Learn'),
                    _RowCard(
                      icon: Icons.calendar_month_outlined,
                      title: '7-day course',
                      subtitle:
                          '${progress.courseDone.length} of ${d.course.length} days done',
                      onTap: () => context.push(BmsRoutes.course),
                    ),
                    _RowCard(
                      icon: Icons.history_edu_outlined,
                      title: 'Taught then, studied now',
                      subtitle:
                          'Dates side by side: what Islam taught, and when research looked',
                      onTap: () => context.push(BmsRoutes.timeline),
                    ),
                    _RowCard(
                      icon: Icons.mic_none_outlined,
                      title: 'Khutbah outlines',
                      subtitle:
                          'Wudu, sujood, cleanliness, calm and ease. Original drafts.',
                      onTap: () => context.push(BmsRoutes.khutbahs),
                    ),
                    _RowCard(
                      icon: Icons.fact_check_outlined,
                      title: 'Myth check',
                      subtitle:
                          '${d.myths.length} things people say, and what we found',
                      onTap: () => context.push(BmsRoutes.myths),
                    ),
                    _RowCard(
                      icon: Icons.chat_bubble_outline,
                      title: 'Ask a question',
                      subtitle:
                          'Finds the right card. No AI is used and nothing leaves your device.',
                      onTap: () => context.push(BmsRoutes.ask),
                    ),
                    if (due > 0)
                      _RowCard(
                        icon: Icons.replay_outlined,
                        title: 'Review ($due due)',
                        subtitle: 'A few quiz questions to keep it fresh',
                        onTap: () => context.push(BmsRoutes.review),
                      ),
                    const BmsSectionTitle('For you'),
                    _RowCard(
                      icon: Icons.checklist_outlined,
                      title: 'My habits',
                      subtitle: progress.habits.isEmpty
                          ? 'Pick small things to try. Missing a day costs nothing.'
                          : '${progress.habits.length} chosen',
                      onTap: () => context.push(BmsRoutes.habits),
                    ),
                    _RowCard(
                      icon: Icons.family_restroom_outlined,
                      title: 'For children',
                      subtitle: 'Short and gentle. Read it with a grown-up.',
                      onTap: () => context.push(BmsRoutes.kids),
                    ),
                    _RowCard(
                      icon: Icons.elderly_outlined,
                      title: 'For older readers',
                      subtitle: 'Topics with gentle steps',
                      onTap: () =>
                          context.push(BmsRoutes.topicsOf(elder: true)),
                    ),
                    _RowCard(
                      icon: Icons.info_outline,
                      title: 'How strong is the evidence?',
                      subtitle: 'What the five labels mean',
                      onTap: () => showBmsEvidenceSheet(context),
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

  static IconData _pillarIcon(BmsPillar p) {
    switch (p) {
      case BmsPillar.body:
        return Icons.accessibility_new_outlined;
      case BmsPillar.mind:
        return Icons.psychology_outlined;
      case BmsPillar.soul:
        return Icons.favorite_border;
    }
  }
}

class _SearchBox extends StatelessWidget {
  const _SearchBox({required this.controller, required this.onSearch});

  final TextEditingController controller;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      blur: false,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Row(
        children: <Widget>[
          const Icon(Icons.search, color: AppColors.gold),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => onSearch(),
              style: AppText.body.copyWith(fontSize: 16),
              decoration: InputDecoration(
                border: InputBorder.none,
                hintText: context.tr('Ask: wudu, fasting, sleep, dhikr'),
                hintStyle: AppText.bodyMuted.copyWith(fontSize: 14),
                constraints: const BoxConstraints(minHeight: 48),
              ),
            ),
          ),
          Semantics(
            button: true,
            label: 'Search',
            excludeSemantics: true,
            onTap: onSearch,
            child: InkWell(
              onTap: onSearch,
              borderRadius: BorderRadius.circular(24),
              child: const SizedBox(
                width: 48,
                height: 48,
                child: Icon(Icons.arrow_forward, color: AppColors.gold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RowCard extends StatelessWidget {
  const _RowCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        blur: false,
        padding: const EdgeInsets.all(14),
        semanticsLabel: '$title. $subtitle',
        onTap: onTap,
        child: Row(
          children: <Widget>[
            IconTile(icon: icon, size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: AppText.titleMedium),
                  const SizedBox(height: 2),
                  Text(subtitle,
                      style: AppText.bodyMuted.copyWith(fontSize: 14, height: 1.4)),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.gold),
          ],
        ),
      ),
    );
  }
}
