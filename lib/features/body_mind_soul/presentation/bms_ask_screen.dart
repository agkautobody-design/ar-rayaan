/// Ask: type a question, get the closest topic cards. No AI is used and
/// nothing leaves the device. Distress words go to the support route, never
/// to a card; personal medical questions are sent to a doctor.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart' show AppRoutes;
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/gold_button.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/bms_providers.dart';
import '../domain/bms_models.dart';
import '../domain/bms_search.dart';
import 'bms_widgets.dart';

const List<String> kBmsAskSuggestions = <String>[
  'wudu and germs',
  'fasting and blood pressure',
  'sleep and Fajr',
  'dhikr and mood',
  'honey',
  'dates',
];

class BmsAskScreen extends ConsumerStatefulWidget {
  const BmsAskScreen({super.key, this.initialQuery});

  final String? initialQuery;

  @override
  ConsumerState<BmsAskScreen> createState() => _BmsAskScreenState();
}

class _BmsAskScreenState extends ConsumerState<BmsAskScreen> {
  late final TextEditingController _controller;
  String _submitted = '';

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.initialQuery ?? '');
    _submitted = (widget.initialQuery ?? '').trim();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _run([String? text]) {
    // A suggestion chip shows in the person's language but is searched by its
    // English words, which are what the topic cards are tagged with.
    if (text != null) _controller.text = context.tr(text);
    FocusScope.of(context).unfocus();
    setState(() => _submitted = text ?? _controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<BmsData> data = ref.watch(bmsDataProvider);
    return Scaffold(
      body: BmsScaffold(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              const ScreenHeader(title: 'Ask a question'),
              Text(
                'Type what you want to know. This finds the closest topic '
                'card. No AI is used and nothing leaves your device.',
                style: AppText.bodyMuted.copyWith(fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 12),
              GlassCard(
                blur: false,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: TextField(
                  controller: _controller,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _run(),
                  style: AppText.body.copyWith(fontSize: 16),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: context.tr('For example: does fasting help blood pressure?'),
                    hintStyle: AppText.bodyMuted.copyWith(fontSize: 14),
                    constraints: const BoxConstraints(minHeight: 48),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              GoldButton(label: 'Search', onPressed: _run),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  for (final String s in kBmsAskSuggestions)
                    BmsPill(label: s, selected: false, onTap: () => _run(s)),
                ],
              ),
              const SizedBox(height: 16),
              data.when(
                loading: () => const BmsLoading(),
                error: (Object e, StackTrace s) => BmsLoadError(
                  onRetry: () => ref.invalidate(bmsDataProvider),
                ),
                data: (BmsData d) => _answer(context, d),
              ),
              const BmsNotAdvice(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _answer(BuildContext context, BmsData d) {
    final BmsSearchOutcome out = BmsSearch.run(_submitted, d.topics);
    switch (out.kind) {
      case BmsSearchKind.empty:
        return const SizedBox.shrink();
      case BmsSearchKind.crisis:
        return GlassCard(
          strong: true,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('You do not have to carry this alone',
                  style: AppText.titleMedium),
              const SizedBox(height: 8),
              Text(
                'What you wrote sounds like it may be about something painful '
                'or unsafe. A topic card is not the right answer. Please talk '
                'to someone now.',
                style: AppText.body.copyWith(height: 1.55),
              ),
              const SizedBox(height: 14),
              GoldButton(
                label: 'Get help now',
                onPressed: () => context.push(AppRoutes.needHelp),
              ),
            ],
          ),
        );
      case BmsSearchKind.personal:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            GlassCard(
              strong: true,
              padding: const EdgeInsets.all(16),
              child: Text(
                'This sounds like a question about your own health. I cannot '
                'advise on your medicine, symptoms or condition. Please ask '
                'your doctor or pharmacist. These cards are general reading '
                'only.',
                style: AppText.body.copyWith(height: 1.55),
              ),
            ),
            if (out.topics.isNotEmpty) const BmsSectionTitle('General reading'),
            for (final BmsTopic t in out.topics) BmsTopicTile(t),
          ],
        );
      case BmsSearchKind.results:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              '${out.topics.length} ${out.topics.length == 1 ? 'card' : 'cards'} found',
              style: AppText.caption.copyWith(fontSize: 12),
            ),
            const SizedBox(height: 8),
            for (final BmsTopic t in out.topics) BmsTopicTile(t),
          ],
        );
      case BmsSearchKind.none:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            GlassCard(
              blur: false,
              padding: const EdgeInsets.all(14),
              child: Text(
                'I could not find a card for that. For your health, ask a '
                'doctor. For a ruling, ask a scholar you trust.',
                style: AppText.body.copyWith(height: 1.55),
              ),
            ),
            if (out.topics.isNotEmpty) ...<Widget>[
              const BmsSectionTitle('Closest cards'),
              for (final BmsTopic t in out.topics) BmsTopicTile(t),
            ] else ...<Widget>[
              const SizedBox(height: 12),
              GoldButton(
                label: 'Browse all topics',
                onPressed: () => context.push('/body-mind-soul/topics'),
              ),
            ],
          ],
        );
    }
  }
}
