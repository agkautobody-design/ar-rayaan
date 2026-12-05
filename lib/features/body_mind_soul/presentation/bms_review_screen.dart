/// Review: the quiz questions that are due. Right answers come back later,
/// wrong answers sooner (the same scheduler the Academy uses).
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
import '../../academy/domain/spaced_repetition.dart';
import '../application/bms_providers.dart';
import '../domain/bms_models.dart';
import 'bms_routes.dart';
import 'bms_widgets.dart';

class BmsReviewScreen extends ConsumerStatefulWidget {
  const BmsReviewScreen({super.key});

  @override
  ConsumerState<BmsReviewScreen> createState() => _BmsReviewScreenState();
}

class _BmsReviewScreenState extends ConsumerState<BmsReviewScreen> {
  /// The cards due when this screen opened, so answering one does not make
  /// the list shift under the person.
  List<String>? _queue;
  int _i = 0;
  int? _picked;

  /// Splits `topic-id.2` into the topic id and the question index.
  static (String, int)? splitKey(String key) {
    final int dot = key.lastIndexOf('.');
    if (dot <= 0) return null;
    final int? idx = int.tryParse(key.substring(dot + 1));
    if (idx == null) return null;
    return (key.substring(0, dot), idx);
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<BmsData> data = ref.watch(bmsDataProvider);
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              const ScreenHeader(title: 'Review'),
              data.when(
                loading: () => const BmsLoading(),
                error: (Object e, StackTrace s) => BmsLoadError(
                  onRetry: () => ref.invalidate(bmsDataProvider),
                ),
                data: (BmsData d) => _body(context, d),
              ),
              const BmsNotAdvice(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context, BmsData d) {
    final BmsProgress p = ref.read(bmsProgressProvider);
    _queue ??= <String>[
      for (final ReviewCard c in p.due(DateTime.now()))
        if (_lookup(d, c.wordKey) != null) c.wordKey,
    ];
    final List<String> queue = _queue!;
    if (queue.isEmpty || _i >= queue.length) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          GlassCard(
            strong: true,
            padding: const EdgeInsets.all(16),
            child: Text(
              queue.isEmpty
                  ? 'Nothing to review today. Finish a topic quiz and its '
                      'questions will come back here later.'
                  : 'All done for today. Well done.',
              style: AppText.body.copyWith(height: 1.55),
            ),
          ),
          const SizedBox(height: 14),
          GoldButton(
            label: 'Browse topics',
            onPressed: () => context.push(BmsRoutes.topics),
          ),
        ],
      );
    }
    final String key = queue[_i];
    final (BmsTopic, BmsQuizItem) item = _lookup(d, key)!;
    final BmsQuizItem q = item.$2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text('Question ${_i + 1} of ${queue.length} · ${item.$1.title}',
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
              semanticsLabel: q.options[k],
              onTap: _picked == null ? () => _answer(item.$1.id, key, q, k) : null,
              child: Row(
                children: <Widget>[
                  if (_picked != null && k == q.answer)
                    const Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Icon(Icons.check_circle, color: AppColors.gold),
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
            label: _i + 1 >= queue.length ? 'Finish' : 'Next question',
            onPressed: () => setState(() {
              _i++;
              _picked = null;
            }),
          ),
        ],
      ],
    );
  }

  (BmsTopic, BmsQuizItem)? _lookup(BmsData d, String key) {
    final (String, int)? parts = splitKey(key);
    if (parts == null) return null;
    final BmsTopic? t = d.topic(parts.$1);
    if (t == null || parts.$2 < 0 || parts.$2 >= t.quiz.length) return null;
    return (t, t.quiz[parts.$2]);
  }

  void _answer(String topicId, String key, BmsQuizItem q, int choice) {
    final (String, int)? parts = splitKey(key);
    if (parts == null) return;
    setState(() => _picked = choice);
    ref
        .read(bmsProgressProvider.notifier)
        .gradeCard(topicId, parts.$2, choice == q.answer, DateTime.now());
  }
}
