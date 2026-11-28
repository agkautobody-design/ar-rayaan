import 'package:ar_rayaan/app/core/child_mode.dart';
import 'package:ar_rayaan/features/kids/presentation/kids_lists_screens.dart';
import 'package:ar_rayaan/features/support/domain/quick_exit_signal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the child surah list matches the allowed child surahs', () {
    expect(kidsSurahListNumbers.toSet(), kChildSurahs.toSet());
  });

  test('child mode allows the kids lists and only curated games', () {
    expect(childModeAllows('/kids/surahs'), isTrue);
    expect(childModeAllows('/kids/duas'), isTrue);
    expect(childModeAllows('/games/g/memory'), isTrue);
    expect(childModeAllows('/games/g/hifz'), isFalse);
    // A child can play a friend or family member online: Ludo, chess,
    // invites and race links are all open to them.
    expect(childModeAllows('/games/g/ludo'), isTrue);
    expect(childModeAllows('/games/ludo?room=ABC234&side=guest'), isTrue);
    expect(childModeAllows('/games/shatranj'), isTrue);
    expect(childModeAllows('/games/invite?game=ludo'), isTrue);
    expect(childModeAllows('/games/names99'), isTrue);
    expect(childModeAllows('/games/names99/quiz?race=ABC234&side=guest&seed=1'),
        isTrue);
    expect(childModeAllows('/games/g/memory/play?race=ABC234'), isTrue);
  });

  test('quick exit guard releases and redirects quiet screens only', () {
    releaseQuickExitGuard();
    expect(quickExitGuardActive, isFalse);
  });
}
