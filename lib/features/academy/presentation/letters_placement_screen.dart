/// "Where shall we start?": a short, gentle letter-recognition check that
/// ends with a suggested starting lesson in the Letters school.
///
/// A letter is shown, the learner picks its name from three. No marks, no
/// timer, no streaks or badges; a wrong choice just moves on and nothing is
/// stored. The check can be skipped at any time. The result only suggests a
/// lesson and a button opens it: the Letters school never locks lessons, and
/// this screen unlocks or skips nothing. Letter names come only from
/// kHijaiLetters (see letters_placement.dart).
library;

import 'package:flutter/material.dart' hide Text;
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../domain/letters_data.dart';
import '../domain/letters_placement.dart';

/// The route of the check.
const String kLettersPlacementRoute = '/academy/letters/placement';

/// A card at the top of the Letters school that opens the check.
class LettersPlacementCard extends StatelessWidget {
  const LettersPlacementCard({super.key});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      semanticsLabel:
          'Know some letters already? A short check of a few letters.',
      onTap: () => context.push(kLettersPlacementRoute),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 48),
        child: Row(
          children: <Widget>[
            const Icon(Icons.explore_outlined, color: AppColors.gold),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('Know some letters already?', style: AppText.body),
                  const SizedBox(height: 2),
                  Text(
                    'A few letters, no marks. Already know some? We will '
                    'find a good lesson to begin with.',
                    style: AppText.caption,
                  ),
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

class LettersPlacementScreen extends StatefulWidget {
  const LettersPlacementScreen({super.key, this.onOpenLesson, this.onExit});

  /// Opens a letters lesson by id (`letters-NN`). Defaults to the Letters
  /// school lesson route.
  final void Function(String lessonId)? onOpenLesson;

  /// Leaves the check without a result. Defaults to going back to the
  /// Letters school.
  final VoidCallback? onExit;

  @override
  State<LettersPlacementScreen> createState() => _LettersPlacementScreenState();
}

class _LettersPlacementScreenState extends State<LettersPlacementScreen> {
  final List<PlacementQuestion> _questions = buildPlacementQuestions();
  final List<bool> _correct = <bool>[];

  bool get _done => _correct.length >= _questions.length;

  void _answer(bool right) => setState(() => _correct.add(right));

  void _exit() {
    if (widget.onExit != null) {
      widget.onExit!();
      return;
    }
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/academy/letters');
    }
  }

  void _open(String lessonId) {
    if (widget.onOpenLesson != null) {
      widget.onOpenLesson!(lessonId);
      return;
    }
    context.go('/academy/letters/lesson/$lessonId');
  }

  @override
  Widget build(BuildContext context) {
    return ScenicScaffold.pattern(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: IconButton(
                    key: const Key('placement-close'),
                    tooltip: 'Close',
                    icon: const Icon(Icons.close, color: AppColors.gold),
                    onPressed: _exit,
                  ),
                ),
              ),
              Semantics(
                header: true,
                child: Text('Where shall we start?',
                    style: AppText.titleMedium, textAlign: TextAlign.center),
              ),
              const SizedBox(height: 16),
              if (_done) _result(context) else _question(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _question(BuildContext context) {
    final int i = _correct.length;
    final PlacementQuestion q = _questions[i];
    final List<String> names = q.optionNames;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text('Letter ${i + 1} of ${_questions.length}',
            style: AppText.caption, textAlign: TextAlign.center),
        const SizedBox(height: 8),
        Text('What is this letter called?',
            style: AppText.body, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        Semantics(
          label: 'An Arabic letter. Choose its name.',
          excludeSemantics: true,
          child: GlassCard(
            child: Center(
              child: Text(
                q.glyph,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  fontFamily: 'Amiri',
                  fontSize: 96,
                  color: AppColors.gold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        for (int k = 0; k < names.length; k++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Semantics(
              button: true,
              label: names[k],
              excludeSemantics: true,
              child: OutlinedButton(
                key: ValueKey<String>('placement-opt-$k'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(48, 56),
                ),
                onPressed: () => _answer(k == q.answerAt),
                child: Text(names[k], style: AppText.label),
              ),
            ),
          ),
        const SizedBox(height: 6),
        Align(
          child: TextButton(
            key: const Key('placement-skip'),
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: () => _answer(false),
            child: const Text('Not sure, next one'),
          ),
        ),
        Align(
          child: TextButton(
            key: const Key('placement-exit'),
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: _exit,
            child: const Text('Skip the check'),
          ),
        ),
      ],
    );
  }

  Widget _result(BuildContext context) {
    final PlacementResult r = placementResultFor(_correct);
    final String line = r.allKnown
        ? 'You know the letters we looked at. Lesson ${r.lessonNumber} is '
            'where the 28 letters end and reading with vowels begins.'
        : 'Lesson ${r.lessonNumber} teaches '
            '${kHijaiLetters[r.lessonNumber - 1].name}. It is a good place '
            'to begin.';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        GlassCard(
          child: Column(
            children: <Widget>[
              Semantics(
                header: true,
                child: Text('Start at Lesson ${r.lessonNumber}',
                    style: AppText.titleMedium, textAlign: TextAlign.center),
              ),
              const SizedBox(height: 8),
              Text(line, style: AppText.body, textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                'Every lesson stays open. You can start anywhere, any time.',
                style: AppText.caption,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          key: const Key('placement-open-lesson'),
          style: FilledButton.styleFrom(minimumSize: const Size(48, 56)),
          onPressed: () => _open(r.lessonId),
          child: Text('Open Lesson ${r.lessonNumber}'),
        ),
        const SizedBox(height: 8),
        Align(
          child: TextButton(
            key: const Key('placement-back'),
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: _exit,
            child: const Text('Back to the lessons'),
          ),
        ),
      ],
    );
  }
}

