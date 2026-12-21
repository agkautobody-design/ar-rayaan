import 'dart:async' show unawaited;

import 'package:flutter/material.dart' hide Text;
import 'package:go_router/go_router.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../app/theme/widgets/gold_button.dart';
import '../../app/theme/widgets/tr_text.dart';

/// Asks for a store rating only after a good moment, and only people who say
/// they are enjoying the app are sent to the store; the rest are sent to the
/// private feedback form.
///
/// What counts as a good moment is a finished lesson or a finished tasbeeh
/// round ([happyMoment]). The question itself waits for the next time the
/// person is on Home, so it never lands on top of the thing they just did.
/// Apple and Google cap how often their own prompt may show, so this asks
/// rarely: at most once in 120 days, never again once the person has rated,
/// never during onboarding, and a "Not now" waits 30 days.
class AppRatingService {
  static const String _launchCountKey = 'app_rating_launch_count';
  static const String _momentsKey = 'app_rating_happy_moments';
  static const String _lastPromptKey = 'app_rating_last_prompt';
  static const String _snoozeUntilKey = 'app_rating_snooze_until';
  static const String _hasRatedKey = 'app_rating_has_rated';
  static const int minLaunches = 3;
  static const int minMoments = 3;
  static const int minDaysBetweenPrompts = 120;
  static const int snoozeDays = 30;

  /// Set when the check has run this app session. Home rebuilds fire
  /// maybePrompt again and again; without this, the launch counter climbs
  /// several steps in a single session.
  static bool _checkedThisSession = false;

  /// Whether to ask now, from what has been counted. Pulled out so the rule
  /// can be tested without a screen.
  static bool shouldAsk({
    required bool rated,
    required bool onboarded,
    required int launches,
    required int moments,
    required DateTime now,
    DateTime? lastPrompt,
    DateTime? snoozeUntil,
  }) {
    if (rated || !onboarded) return false;
    if (launches < minLaunches || moments < minMoments) return false;
    if (snoozeUntil != null && now.isBefore(snoozeUntil)) return false;
    if (lastPrompt != null &&
        now.difference(lastPrompt).inDays < minDaysBetweenPrompts) {
      return false;
    }
    return true;
  }

  /// Call when something good just happened (a lesson finished, a tasbeeh
  /// round completed). It only counts; it never shows anything.
  static Future<void> happyMoment() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_momentsKey, (prefs.getInt(_momentsKey) ?? 0) + 1);
    } catch (_) {}
  }

  static Future<void> maybePrompt(BuildContext context) async {
    if (_checkedThisSession) return;
    _checkedThisSession = true;

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final int launches = (prefs.getInt(_launchCountKey) ?? 0) + 1;
    await prefs.setInt(_launchCountKey, launches);

    int? ms(String k) => prefs.getInt(k);
    DateTime? at(String k) {
      final int? v = ms(k);
      return v == null ? null : DateTime.fromMillisecondsSinceEpoch(v);
    }

    final bool ask = shouldAsk(
      rated: prefs.getBool(_hasRatedKey) ?? false,
      // The router's first-run gate key, set when onboarding completes.
      onboarded: prefs.getBool('ar.onboarded.v1') ?? false,
      launches: launches,
      moments: prefs.getInt(_momentsKey) ?? 0,
      now: DateTime.now(),
      lastPrompt: at(_lastPromptKey),
      snoozeUntil: at(_snoozeUntilKey),
    );
    if (!ask || !context.mounted) return;

    final _Answer? answer = await showDialog<_Answer>(
      context: context,
      barrierDismissible: true,
      builder: (_) => const _RatingDialog(),
    );
    final int now = DateTime.now().millisecondsSinceEpoch;
    switch (answer) {
      case _Answer.love:
        await prefs.setInt(_lastPromptKey, now);
        try {
          final InAppReview review = InAppReview.instance;
          if (await review.isAvailable()) await review.requestReview();
        } catch (_) {}
      case _Answer.better:
        await prefs.setInt(_lastPromptKey, now);
        if (context.mounted) unawaited(context.push('/feedback'));
      case _Answer.later:
      case null:
        await prefs.setInt(
          _snoozeUntilKey,
          DateTime.now()
              .add(const Duration(days: snoozeDays))
              .millisecondsSinceEpoch,
        );
    }
  }

  static Future<void> markRated() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_hasRatedKey, true);
  }
}

enum _Answer { love, better, later }

class _RatingDialog extends StatelessWidget {
  const _RatingDialog();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.night,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite, size: 48, color: AppColors.gold),
            const SizedBox(height: 16),
            const Text('Enjoying Ar-Rayaan?', style: AppText.titleMedium),
            const SizedBox(height: 8),
            const Text(
              'Tell us honestly. A kind word helps others find it, and '
              'something to fix helps us.',
              style: AppText.body,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            GoldButton(
              key: const Key('rating-love'),
              onPressed: () => Navigator.pop(context, _Answer.love),
              label: 'Yes, I am',
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              key: const Key('rating-better'),
              onPressed: () => Navigator.pop(context, _Answer.better),
              child: const Text('It could be better'),
            ),
            const SizedBox(height: 4),
            TextButton(
              key: const Key('rating-later'),
              onPressed: () => Navigator.pop(context, _Answer.later),
              child: const Text('Not now',
                  style: TextStyle(color: Colors.white54)),
            ),
          ],
        ),
      ),
    );
  }
}
