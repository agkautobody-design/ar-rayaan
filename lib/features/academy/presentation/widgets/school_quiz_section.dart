import 'package:flutter/material.dart' hide Text;
import '../../../../app/theme/widgets/tr_text.dart';

import '../../../../app/core/scholar_review.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/widgets/glass_card.dart';
import '../../domain/school_quiz.dart';

/// "Check yourself": a small, quiet quiz at the end of a school page.
///
/// Built for the Academy's non-competitive rule: no timer, no points, no
/// streaks, no badges, nothing saved. Every question names the lesson on the
/// page it comes from. A wrong pick shows the right answer and the page's own
/// words, and the learner simply carries on. The quiz carries the page's own
/// "Scholar review needed" note.
class SchoolQuizSection extends StatefulWidget {
  const SchoolQuizSection({required this.quiz, super.key});

  final SchoolQuiz quiz;

  @override
  State<SchoolQuizSection> createState() => _SchoolQuizSectionState();
}

class _SchoolQuizSectionState extends State<SchoolQuizSection> {
  int _index = 0;
  int? _picked;
  bool _finished = false;

  List<SchoolQuizQuestion> get _questions => widget.quiz.questions;

  void _pick(int option) {
    if (_picked != null) return;
    setState(() => _picked = option);
  }

  void _next() {
    setState(() {
      if (_index + 1 >= _questions.length) {
        _finished = true;
      } else {
        _index += 1;
        _picked = null;
      }
    });
  }

  void _restart() {
    setState(() {
      _index = 0;
      _picked = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 8),
      child: GlassCard(
        key: const ValueKey<String>('school-quiz'),
        strong: true,
        blur: false,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Semantics(
              header: true,
              child: Text('Check yourself'.toUpperCase(), style: AppText.eyebrow),
            ),
            const SizedBox(height: 6),
            ScholarReviewNote(
              reviewKey: widget.quiz.reviewKey,
              padding: const EdgeInsets.only(bottom: 6),
            ),
            Text(
              'A few questions that come only from this page. No timer, '
              'nothing is counted or saved. Take your time.',
              style: AppText.bodyMuted.copyWith(fontSize: 12, height: 1.55),
            ),
            const SizedBox(height: 12),
            if (_finished) _buildFinished() else _buildQuestion(),
          ],
        ),
      ),
    );
  }

  Widget _buildFinished() {
    return Column(
      key: const ValueKey<String>('school-quiz-finished'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'That is the end of the check.',
          style: AppText.body.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(
          'Read any part of the page again whenever you like.',
          style: AppText.bodyMuted.copyWith(fontSize: 12.5, height: 1.5),
        ),
        const SizedBox(height: 12),
        _ActionCard(
          key: const ValueKey<String>('school-quiz-again'),
          label: 'Go through it again',
          onTap: _restart,
        ),
      ],
    );
  }

  Widget _buildQuestion() {
    final SchoolQuizQuestion q = _questions[_index];
    final int? picked = _picked;
    final bool answered = picked != null;
    final bool right = picked != null && schoolQuizIsCorrect(q, picked);
    final bool last = _index + 1 >= _questions.length;
    return Column(
      key: ValueKey<String>('school-quiz-q$_index'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Question ${_index + 1} of ${_questions.length}',
          style: AppText.caption.copyWith(fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          q.question,
          style: AppText.body.copyWith(
            fontWeight: FontWeight.w600,
            height: 1.5,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'From this page: ${q.source}',
          style: AppText.bodyMuted.copyWith(
            fontSize: 12,
            height: 1.5,
            color: AppColors.gold,
          ),
        ),
        const SizedBox(height: 10),
        for (int i = 0; i < q.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _OptionCard(
              key: ValueKey<String>('school-quiz-option-$i'),
              text: q.options[i],
              position: i + 1,
              total: q.options.length,
              isAnswer: answered && i == q.answer,
              isPicked: answered && i == picked,
              onTap: () => _pick(i),
            ),
          ),
        if (answered) ...<Widget>[
          const SizedBox(height: 2),
          Semantics(
            liveRegion: true,
            container: true,
            child: Column(
              key: const ValueKey<String>('school-quiz-feedback'),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  right
                      ? 'Yes, that is right.'
                      : 'Not quite. The answer on this page is: '
                          '${q.answerText}',
                  style: AppText.body.copyWith(
                    fontWeight: FontWeight.w600,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'The page says: “…${q.evidence}…”',
                  style: AppText.bodyMuted.copyWith(fontSize: 12.5, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          _ActionCard(
            key: const ValueKey<String>('school-quiz-next'),
            label: last ? 'Finish' : 'Next question',
            onTap: _next,
          ),
        ],
      ],
    );
  }
}

/// One answer. The whole card is the tap target (never under 48 high), and
/// a screen reader hears the position, the text and, after a pick, which one
/// is the right answer.
class _OptionCard extends StatelessWidget {
  const _OptionCard({
    required this.text,
    required this.position,
    required this.total,
    required this.isAnswer,
    required this.isPicked,
    required this.onTap,
    super.key,
  });

  final String text;
  final int position;
  final int total;
  final bool isAnswer;
  final bool isPicked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final IconData icon = isAnswer
        ? Icons.check_circle
        : (isPicked ? Icons.radio_button_checked : Icons.radio_button_unchecked);
    final Color color = isAnswer ? AppColors.gold : AppColors.sand;
    final StringBuffer label =
        StringBuffer('Answer $position of $total: $text');
    if (isAnswer) label.write('. Right answer');
    if (isPicked) label.write('. Your pick');
    return GlassCard(
      blur: false,
      strong: isAnswer,
      semanticsLabel: label.toString(),
      onTap: onTap,
      child: Row(
        children: <Widget>[
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: AppText.body.copyWith(fontSize: 13.5, height: 1.45),
            ),
          ),
        ],
      ),
    );
  }
}

/// A plain full-width action ("Next question", "Go through it again").
class _ActionCard extends StatelessWidget {
  const _ActionCard({
    required this.label,
    required this.onTap,
    super.key,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      blur: false,
      semanticsLabel: label,
      onTap: onTap,
      child: SizedBox(
        width: double.infinity,
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppText.body.copyWith(
              fontWeight: FontWeight.w600,
              color: AppColors.gold,
            ),
          ),
        ),
      ),
    );
  }
}
