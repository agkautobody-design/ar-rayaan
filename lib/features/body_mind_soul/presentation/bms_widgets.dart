/// Small pieces shared by the Body, Mind and Soul screens.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:go_router/go_router.dart';

import '../../../app/core/open_link.dart';
import '../../../app/core/scholar_review.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/gold_button.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../domain/bms_models.dart';
import 'bms_routes.dart';

/// The evidence label as a chip. Five looks, one per step of the scale, and
/// the word is always written, so colour is never the only signal.
class BmsEvidenceChip extends StatelessWidget {
  const BmsEvidenceChip(this.evidence, {super.key});

  final BmsEvidence evidence;

  @override
  Widget build(BuildContext context) {
    Color fill;
    Color border;
    Color text;
    switch (evidence) {
      case BmsEvidence.strong:
        fill = AppColors.gold;
        border = AppColors.gold;
        text = AppColors.night;
      case BmsEvidence.promising:
        fill = AppColors.gold.withValues(alpha: 0.20);
        border = AppColors.gold;
        text = AppColors.goldLight;
      case BmsEvidence.mixed:
        fill = AppColors.sand.withValues(alpha: 0.15);
        border = Colors.transparent;
        text = AppColors.sand;
      case BmsEvidence.observational:
        fill = Colors.transparent;
        border = AppColors.gold.withValues(alpha: 0.40);
        text = AppColors.sand;
      case BmsEvidence.little:
        fill = Colors.transparent;
        border = AppColors.sand.withValues(alpha: 0.30);
        text = AppColors.textFaint;
    }
    return Semantics(
      label: 'Evidence: ${evidence.label}',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: border),
        ),
        child: Text(
          evidence.label,
          style: AppText.caption.copyWith(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: text,
          ),
        ),
      ),
    );
  }
}

/// The two review labels every topic carries until a named reviewer and a
/// date are recorded: the scholar's and the clinician's.
class BmsReviewLabels extends StatelessWidget {
  const BmsReviewLabels({required this.reviewKey, super.key});

  final String reviewKey;

  @override
  Widget build(BuildContext context) {
    final String clinician = clinicianReviewText(reviewKey);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        ScholarReviewNote(
          reviewKey: reviewKey,
          padding: const EdgeInsets.only(bottom: 4),
        ),
        Semantics(
          container: true,
          label: clinician,
          child: ExcludeSemantics(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Padding(
                  padding: EdgeInsets.only(top: 1),
                  child: Icon(Icons.medical_information_outlined,
                      size: 14, color: AppColors.sand),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    clinician,
                    style: AppText.caption.copyWith(
                      fontSize: 12,
                      height: 1.4,
                      color: AppColors.sand,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}

/// "Not medical advice" line, shown on every screen that gives health
/// information.
class BmsNotAdvice extends StatelessWidget {
  const BmsNotAdvice({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        'This is information, not medical advice. For your own health, ask '
        'a doctor or pharmacist. For a ruling, ask a scholar you trust.',
        style: AppText.caption.copyWith(fontSize: 12, height: 1.5),
      ),
    );
  }
}

class BmsSectionTitle extends StatelessWidget {
  const BmsSectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Semantics(
        header: true,
        child: Text(text, style: AppText.titleMedium.copyWith(color: AppColors.gold)),
      ),
    );
  }
}

/// One topic as a tappable card: title, one line, the evidence label.
class BmsTopicTile extends StatelessWidget {
  const BmsTopicTile(this.topic, {super.key, this.showPillar = true});

  final BmsTopic topic;
  final bool showPillar;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: SizedBox(
        width: double.infinity,
        child: GlassCard(
        blur: false,
        padding: const EdgeInsets.all(14),
        semanticsLabel:
            '${topic.title}. ${topic.summary} Evidence: ${topic.evidence.label}.',
        onTap: () => context.push(BmsRoutes.topicOf(topic.id)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(topic.title, style: AppText.titleMedium),
            const SizedBox(height: 4),
            Text(topic.summary, style: AppText.bodyMuted.copyWith(fontSize: 14, height: 1.45)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                BmsEvidenceChip(topic.evidence),
                if (showPillar)
                  Text(topic.pillar.title,
                      style: AppText.caption.copyWith(fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
      ),
    );
  }
}

/// A filter button. Never shorter than 48 so it is easy to hit, and it says
/// "selected" to a screen reader.
class BmsPill extends StatelessWidget {
  const BmsPill({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: selected
                  ? AppColors.gold.withValues(alpha: 0.22)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: selected
                    ? AppColors.gold
                    : AppColors.sand.withValues(alpha: 0.35),
              ),
            ),
            child: Center(
              widthFactor: 1,
              child: Text(
                label,
                style: AppText.body.copyWith(
                  fontSize: 14,
                  color: selected ? AppColors.goldLight : AppColors.sand,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Shown while a screen reads its data.
class BmsLoading extends StatelessWidget {
  const BmsLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: Semantics(
          label: 'Loading',
          child: const CircularProgressIndicator(color: AppColors.gold),
        ),
      ),
    );
  }
}

/// Shown when the cards could not be read.
class BmsLoadError extends StatelessWidget {
  const BmsLoadError({required this.onRetry, super.key});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: GlassCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Something went wrong', style: AppText.titleMedium),
            const SizedBox(height: 6),
            Text(
              'The cards could not be read. Nothing you saved is lost.',
              style: AppText.body.copyWith(height: 1.5),
            ),
            const SizedBox(height: 14),
            GoldButton(label: 'Try again', onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}

/// A quiet line for an empty list.
class BmsEmpty extends StatelessWidget {
  const BmsEmpty(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Text(message, style: AppText.bodyMuted.copyWith(fontSize: 14, height: 1.5)),
    );
  }
}

/// A source link: the title, and what kind of study it is. Opens outside the
/// app, and says so when it could not open.
class BmsSourceLink extends StatelessWidget {
  const BmsSourceLink(this.finding, {super.key});

  final BmsFinding finding;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      button: true,
      label: 'Open source: ${finding.sourceTitle}',
      excludeSemantics: true,
      onTap: () => openLinkWithFeedback(context, Uri.tryParse(finding.url)),
      child: InkWell(
        onTap: () => openLinkWithFeedback(context, Uri.tryParse(finding.url)),
        borderRadius: BorderRadius.circular(8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            children: <Widget>[
              const Icon(Icons.open_in_new, size: 16, color: AppColors.gold),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  finding.sourceTitle,
                  style: AppText.body.copyWith(
                    fontSize: 14,
                    color: AppColors.gold,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.gold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


/// The page every Body, Mind and Soul screen sits on: the app's pattern
/// background with a darker layer over it, so text stays easy to read where
/// the gold pattern is bold (tablets and desktops).
class BmsScaffold extends StatelessWidget {
  const BmsScaffold({required this.body, super.key});

  final Widget body;

  @override
  Widget build(BuildContext context) {
    return ScenicScaffold.pattern(
      body: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          const IgnorePointer(
            child: ColoredBox(color: Color(0x9905090F)),
          ),
          body,
        ],
      ),
    );
  }
}
