/// The quiet daily-goal line on the Academy home, with a small change
/// control. Optional and gentle: no loss, no history, nothing red.
library;

import 'package:flutter/material.dart' hide Text;
import '../../../../app/theme/widgets/tr_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../app/core/providers.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../application/academy_providers.dart';
import '../../domain/daily_goal.dart';

/// The learner's goal (0 = off, 1..3), kept on this device.
class DailyGoalController extends StateNotifier<int> {
  DailyGoalController(this._prefs) : super(DailyGoal.read(_prefs));

  final SharedPreferences _prefs;

  Future<void> set(int goal) async {
    final int g = DailyGoal.clamp(goal);
    state = g;
    try {
      await _prefs.setInt(DailyGoal.prefKey, g);
    } catch (_) {}
  }
}

final dailyGoalProvider = StateNotifierProvider<DailyGoalController, int>(
  (Ref ref) => DailyGoalController(ref.read(sharedPreferencesProvider)),
);

class DailyGoalCard extends ConsumerWidget {
  const DailyGoalCard({super.key, this.now});

  /// Injected for tests.
  final DateTime? now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Re-read when a lesson is finished; the tally itself is plain prefs.
    try {
      ref.watch(academyProgressProvider);
    } catch (_) {}
    final int goal = ref.watch(dailyGoalProvider);
    int count = 0;
    try {
      count = DailyGoal.todayCount(
        ref.read(sharedPreferencesProvider),
        now ?? DateTime.now(),
      );
    } catch (_) {}
    final String line = DailyGoal.progressText(count, goal);
    final String control = goal == 0 ? 'Set a goal' : 'Change';
    return Row(
      key: const ValueKey<String>('daily-goal'),
      children: <Widget>[
        Expanded(
          child: Semantics(
            container: true,
            label: line,
            child: ExcludeSemantics(child: Text(line, style: AppText.caption)),
          ),
        ),
        Semantics(
          button: true,
          label: goal == 0
              ? 'Set a daily goal'
              : 'Change your daily goal, now $goal a day',
          child: ExcludeSemantics(
            child: TextButton(
              key: const ValueKey<String>('daily-goal-change'),
              style: TextButton.styleFrom(
                minimumSize: const Size(48, 48),
                foregroundColor: AppColors.gold,
              ),
              onPressed: () => _pick(context, ref, goal),
              child: Text(control),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _pick(BuildContext context, WidgetRef ref, int current) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext c) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text('A small daily goal', style: AppText.titleMedium),
              const SizedBox(height: 4),
              Text(
                'A lesson or a review sitting each counts as one step. '
                'It is only a gentle guide, and you can change it any time.',
                style: AppText.bodyMuted,
              ),
              const SizedBox(height: 8),
              for (final int g in <int>[1, 2, 3, 0])
                _Option(
                  goal: g,
                  selected: g == current,
                  onPick: () {
                    ref.read(dailyGoalProvider.notifier).set(g);
                    Navigator.of(c).pop();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({
    required this.goal,
    required this.selected,
    required this.onPick,
  });

  final int goal;
  final bool selected;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final String label = goal == 0
        ? 'No daily goal'
        : goal == 1
            ? '1 step a day'
            : '$goal steps a day';
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: ExcludeSemantics(
        child: InkWell(
          key: ValueKey<String>('daily-goal-opt-$goal'),
          onTap: onPick,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
            child: Row(
              children: <Widget>[
                Expanded(child: Text(label, style: AppText.body)),
                if (selected)
                  const Icon(Icons.check, color: AppColors.gold),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
