/// One topic in four steps, like an Academy lesson: what the faith teaches,
/// what research found, caution, and something to try today. Then three
/// questions, which feed the review queue.
///
/// The three things are never blended: teaching is on its own step, research
/// on its own, and what research does NOT show sits with the caution.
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
import 'bms_evidence_sheet.dart';
import 'bms_routes.dart';
import 'bms_then_now_widgets.dart';
import 'bms_widgets.dart';

const List<String> kBmsStepNames = <String>[
  'What the faith teaches',
  'What research found',
  'Caution',
  'Try it today',
];

class BmsTopicScreen extends ConsumerStatefulWidget {
  const BmsTopicScreen({required this.topicId, super.key});

  final String topicId;

  @override
  ConsumerState<BmsTopicScreen> createState() => _BmsTopicScreenState();
}

class _BmsTopicScreenState extends ConsumerState<BmsTopicScreen> {
  int _step = 0;
  bool _quiz = false;

  void _go(int step) {
    setState(() {
      _step = step;
      _quiz = false;
    });
    if (step == kBmsStepNames.length - 1) {
      // Reaching the last step counts as having read the topic.
      Future<void>.microtask(
          () => ref.read(bmsProgressProvider.notifier).markRead(widget.topicId));
    }
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<BmsData> data = ref.watch(bmsDataProvider);
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: data.when(
            loading: () => ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              children: const <Widget>[
                ScreenHeader(title: 'Topic'),
                BmsLoading(),
              ],
            ),
            error: (Object e, StackTrace s) => ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
              children: <Widget>[
                const ScreenHeader(title: 'Topic'),
                BmsLoadError(onRetry: () => ref.invalidate(bmsDataProvider)),
              ],
            ),
            data: (BmsData d) {
              final BmsTopic? t = d.topic(widget.topicId);
              if (t == null) {
                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                  children: <Widget>[
                    const ScreenHeader(title: 'Topic'),
                    const BmsEmpty('That topic was not found.'),
                    GoldButton(
                      label: 'See all topics',
                      onPressed: () => context.go(BmsRoutes.topics),
                    ),
                  ],
                );
              }
              return _content(context, d, t);
            },
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, BmsData d, BmsTopic t) {
    final List<Widget> body = <Widget>[
      ScreenHeader(title: t.title),
      BmsReviewLabels(reviewKey: t.reviewKey),
    ];
    if (_quiz) {
      body.add(_BmsQuiz(
        topic: t,
        onDone: () => _go(kBmsStepNames.length - 1),
      ));
    } else {
      body
        ..add(_StepBar(step: _step))
        ..add(const SizedBox(height: 12))
        ..addAll(_stepBody(context, d, t))
        ..add(const SizedBox(height: 16))
        ..add(_nav(t));
    }
    body.add(const BmsNotAdvice());
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      children: body,
    );
  }

  Widget _nav(BmsTopic t) {
    final bool last = _step == kBmsStepNames.length - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (!last)
          GoldButton(label: 'Next', onPressed: () => _go(_step + 1))
        else
          GoldButton(
            label: 'Take the 3-question quiz',
            onPressed: () => setState(() => _quiz = true),
          ),
        if (_step > 0)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: _TextAction(
              label: 'Back',
              onTap: () => _go(_step - 1),
            ),
          ),
      ],
    );
  }

  List<Widget> _stepBody(BuildContext context, BmsData d, BmsTopic t) {
    switch (_step) {
      case 0:
        return <Widget>[
          Text(
            'Worship comes first. Health is a side note, never the reason.',
            style: AppText.bodyMuted.copyWith(fontSize: 14, height: 1.5),
          ),
          const SizedBox(height: 12),
          for (final BmsTeaching x in t.teaching)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                blur: false,
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(x.ref, style: AppText.eyebrow),
                    const SizedBox(height: 6),
                    Text(x.text, style: AppText.body.copyWith(height: 1.55)),
                  ],
                ),
              ),
            ),
          Text(
            'In plain words. The verses and hadith are in the Qur’an and '
            'Hadith screens.',
            style: AppText.caption.copyWith(fontSize: 12, height: 1.5),
          ),
        ];
      case 1:
        return <Widget>[
          Wrap(
            spacing: 10,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              BmsEvidenceChip(t.evidence),
              _TextAction(
                label: 'How strong is this?',
                onTap: () => showBmsEvidenceSheet(context),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (t.noResearch != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GlassCard(
                blur: false,
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('Not studied', style: AppText.eyebrow),
                    const SizedBox(height: 6),
                    Text(t.noResearch!, style: AppText.body.copyWith(height: 1.55)),
                  ],
                ),
              ),
            ),
          for (final BmsFinding f in t.findings) _FindingCard(f),
          BmsTopicThenNow(topicId: t.id),
        ];
      case 2:
        return <Widget>[
          GlassCard(
            blur: false,
            padding: const EdgeInsets.all(14),
            child: Text(t.caution, style: AppText.body.copyWith(height: 1.55)),
          ),
          if (t.askDoctorIf.isNotEmpty) ...<Widget>[
            const BmsSectionTitle('Ask a doctor if'),
            _Bullets(t.askDoctorIf),
          ],
          if (t.notShown.isNotEmpty) ...<Widget>[
            const BmsSectionTitle('What the research does not show'),
            _Bullets(t.notShown),
          ],
        ];
      default:
        final BmsProgress p = ref.watch(bmsProgressProvider);
        final bool habit = p.habits.contains(t.id);
        return <Widget>[
          GlassCard(
            strong: true,
            padding: const EdgeInsets.all(16),
            child: Text(t.tryToday, style: AppText.body.copyWith(height: 1.6, fontSize: 16)),
          ),
          const SizedBox(height: 12),
          GoldButton(
            label: habit ? 'Remove from My habits' : 'Add to My habits',
            onPressed: () =>
                ref.read(bmsProgressProvider.notifier).toggleHabit(t.id),
          ),
          if (p.best.containsKey(t.id))
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                'Quiz: best score ${p.best[t.id]} of ${t.quiz.length}',
                style: AppText.caption.copyWith(fontSize: 12),
              ),
            ),
          if (t.related.isNotEmpty) ...<Widget>[
            const BmsSectionTitle('Related'),
            for (final String id in t.related)
              if (d.topic(id) != null) BmsTopicTile(d.topic(id)!, showPillar: false),
          ],
        ];
    }
  }
}

/// "Step 2 of 4 · What research found" and four marks.
class _StepBar extends StatelessWidget {
  const _StepBar({required this.step});

  final int step;

  @override
  Widget build(BuildContext context) {
    final String name = kBmsStepNames[step];
    return Semantics(
      label: 'Step ${step + 1} of ${kBmsStepNames.length}: $name',
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              for (int i = 0; i < kBmsStepNames.length; i++)
                Expanded(
                  child: Container(
                    height: 4,
                    margin: EdgeInsets.only(right: i == kBmsStepNames.length - 1 ? 0 : 6),
                    decoration: BoxDecoration(
                      color: i <= step
                          ? AppColors.gold
                          : AppColors.sand.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Step ${step + 1} of ${kBmsStepNames.length} · $name',
            style: AppText.titleMedium.copyWith(color: AppColors.gold),
          ),
        ],
      ),
    );
  }
}

class _FindingCard extends StatelessWidget {
  const _FindingCard(this.f);

  final BmsFinding f;

  @override
  Widget build(BuildContext context) {
    final String meta = <String>[
      f.studyType,
      // Skip the sample size when the study type already says it.
      if (f.n.isNotEmpty &&
          f.n != 'not applicable' &&
          f.n != 'not stated' &&
          !f.studyType.toLowerCase().contains(f.n.toLowerCase()))
        f.n,
      '${f.year}',
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        blur: false,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            BmsEvidenceChip(f.label),
            const SizedBox(height: 8),
            Text(f.claim, style: AppText.body.copyWith(height: 1.55)),
            const SizedBox(height: 8),
            Text(meta, style: AppText.caption.copyWith(fontSize: 12, height: 1.5)),
            BmsSourceLink(f),
            Text(
              'Checked ${f.retrievedOn}',
              style: AppText.caption.copyWith(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bullets extends StatelessWidget {
  const _Bullets(this.items);

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        for (final String s in items)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Padding(
                  padding: EdgeInsets.only(top: 7, right: 10),
                  child: Icon(Icons.circle, size: 6, color: AppColors.gold),
                ),
                Expanded(child: Text(s, style: AppText.body.copyWith(height: 1.5))),
              ],
            ),
          ),
      ],
    );
  }
}

class _TextAction extends StatelessWidget {
  const _TextAction({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Center(
              widthFactor: 1,
              child: Text(
                label,
                style: AppText.body.copyWith(
                  color: AppColors.gold,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.gold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The three questions. Each answer is scheduled for review: right answers
/// come back later, wrong ones sooner.
class _BmsQuiz extends ConsumerStatefulWidget {
  const _BmsQuiz({required this.topic, required this.onDone});

  final BmsTopic topic;
  final VoidCallback onDone;

  @override
  ConsumerState<_BmsQuiz> createState() => _BmsQuizState();
}

class _BmsQuizState extends ConsumerState<_BmsQuiz> {
  int _i = 0;
  int _score = 0;
  int? _picked;
  bool _finished = false;

  void _answer(int choice) {
    if (_picked != null) return;
    final BmsQuizItem q = widget.topic.quiz[_i];
    final bool ok = choice == q.answer;
    setState(() {
      _picked = choice;
      if (ok) _score++;
    });
    ref
        .read(bmsProgressProvider.notifier)
        .gradeCard(widget.topic.id, _i, ok, DateTime.now());
  }

  void _next() {
    if (_i + 1 >= widget.topic.quiz.length) {
      ref.read(bmsProgressProvider.notifier).recordQuiz(widget.topic.id, _score);
      setState(() => _finished = true);
      return;
    }
    setState(() {
      _i++;
      _picked = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final BmsTopic t = widget.topic;
    if (t.quiz.isEmpty) {
      return Column(
        children: <Widget>[
          const BmsEmpty('There are no questions for this topic yet.'),
          GoldButton(label: 'Back to the topic', onPressed: widget.onDone),
        ],
      );
    }
    if (_finished) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          GlassCard(
            strong: true,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('$_score of ${t.quiz.length}', style: AppText.displayMedium),
                const SizedBox(height: 6),
                Text(
                  'Questions you missed come back in a day or so, and the ones '
                  'you got right come back later. Find them under Review.',
                  style: AppText.body.copyWith(height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          GoldButton(label: 'Back to the topic', onPressed: widget.onDone),
          const SizedBox(height: 8),
          _TextAction(
            label: 'All topics',
            onTap: () => context.go(BmsRoutes.topics),
          ),
        ],
      );
    }
    final BmsQuizItem q = t.quiz[_i];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text('Question ${_i + 1} of ${t.quiz.length}',
            style: AppText.eyebrow),
        const SizedBox(height: 8),
        Text(q.question, style: AppText.titleMedium.copyWith(height: 1.4)),
        const SizedBox(height: 12),
        for (int k = 0; k < q.options.length; k++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassCard(
              blur: false,
              padding: const EdgeInsets.all(14),
              semanticsLabel: _optionLabel(q, k),
              onTap: _picked == null ? () => _answer(k) : null,
              child: Row(
                children: <Widget>[
                  if (_picked != null && k == q.answer)
                    const Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Icon(Icons.check_circle, color: AppColors.gold),
                    )
                  else if (_picked == k)
                    const Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Icon(Icons.radio_button_unchecked,
                          color: AppColors.sand),
                    ),
                  Expanded(
                    child: Text(q.options[k], style: AppText.body.copyWith(height: 1.4)),
                  ),
                ],
              ),
            ),
          ),
        if (_picked != null) ...<Widget>[
          Text(
            _picked == q.answer ? 'That is right.' : 'Not quite.',
            style: AppText.titleMedium.copyWith(color: AppColors.gold),
          ),
          const SizedBox(height: 4),
          Text(q.why, style: AppText.body.copyWith(height: 1.5)),
          const SizedBox(height: 14),
          GoldButton(
            label: _i + 1 >= t.quiz.length ? 'See your score' : 'Next question',
            onPressed: _next,
          ),
        ],
      ],
    );
  }

  String _optionLabel(BmsQuizItem q, int k) {
    if (_picked == null) return q.options[k];
    if (k == q.answer) return '${q.options[k]}. Correct answer.';
    if (k == _picked) return '${q.options[k]}. Your answer.';
    return q.options[k];
  }
}
