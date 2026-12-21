import 'dart:io';

import 'package:ar_rayaan/app/core/last_screen.dart';
import 'package:ar_rayaan/app/widgets/app_rating_service.dart';
import 'package:ar_rayaan/features/feedback/domain/built_for_you.dart';
import 'package:flutter_test/flutter_test.dart';

bool _ask({
  bool rated = false,
  bool onboarded = true,
  int launches = 5,
  int moments = 3,
  DateTime? last,
  DateTime? snooze,
}) =>
    AppRatingService.shouldAsk(
      rated: rated,
      onboarded: onboarded,
      launches: launches,
      moments: moments,
      now: DateTime(2026, 12, 20),
      lastPrompt: last,
      snoozeUntil: snooze,
    );

void main() {
  group('when the rating question is asked', () {
    test('only after a few good moments, not just launches', () {
      expect(_ask(), isTrue);
      expect(_ask(moments: 2), isFalse);
      expect(_ask(moments: 0, launches: 50), isFalse);
      expect(_ask(launches: 2), isFalse);
    });

    test('never during onboarding or after the person has rated', () {
      expect(_ask(onboarded: false), isFalse);
      expect(_ask(rated: true), isFalse);
    });

    test('rarely: 120 days apart, and a Not now waits', () {
      expect(_ask(last: DateTime(2026, 11, 1)), isFalse);
      expect(_ask(last: DateTime(2026, 8, 1)), isTrue);
      expect(_ask(snooze: DateTime(2027, 1, 5)), isFalse);
      expect(_ask(snooze: DateTime(2026, 12, 1)), isTrue);
    });
  });

  group('the screen a message was sent from', () {
    test('keeps the last real screen, not the screens used to send it', () {
      LastScreen.value = null;
      LastScreen.note('/prayer');
      LastScreen.note('/settings');
      LastScreen.note('/help-improve');
      LastScreen.note('/help-improve/rate');
      LastScreen.note('/feedback');
      expect(LastScreen.value, '/prayer');
      LastScreen.note('/quran/1');
      expect(LastScreen.value, '/quran/1');
    });

    test('is never longer than the rules allow', () {
      LastScreen.note('/${'a' * 200}');
      expect(LastScreen.value!.length, 80);
    });
  });

  group('You asked, we built', () {
    test('lists finished ideas the person backed and has not seen', () {
      final List<String> ids = builtForYou(
        ideaStatusById: <String, String>{
          'a': 'done',
          'b': 'planned',
          'c': 'done',
          'd': 'done',
        },
        myVotes: <String>{'a', 'b', 'c'},
        alreadySeen: <String>{'c'},
      );
      expect(ids, <String>['a']);
    });

    test('shows nothing when they backed nothing', () {
      expect(
        builtForYou(
          ideaStatusById: <String, String>{'a': 'done'},
          myVotes: <String>{},
          alreadySeen: <String>{},
        ),
        isEmpty,
      );
    });
  });

  group('the rules carry what the app now sends', () {
    final String rules = File('firestore.rules').readAsStringSync();
    final int at = rules.indexOf('match /app_feedback/');
    final String block = rules.substring(at, rules.indexOf('match /ideas/'));

    test('a message may carry the screen, bounded', () {
      expect(block.contains("'screen'"), isTrue);
      expect(block.contains('screen.size() <= 80'), isTrue);
    });

    test('people read only their own messages; founders read all', () {
      expect(block.contains('allow read: if isFounder()'), isTrue);
      expect(block.contains('resource.data.uid == request.auth.uid'), isTrue);
    });
  });
}
