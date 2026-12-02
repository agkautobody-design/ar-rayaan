import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/academy/domain/letters_data.dart';
import 'package:ar_rayaan/features/academy/domain/letters_placement.dart';
import 'package:ar_rayaan/features/academy/presentation/letters_placement_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('placement logic', () {
    test('eight questions, three distinct names each, answer in range', () {
      final List<PlacementQuestion> qs = buildPlacementQuestions();
      expect(qs.length, 8);
      for (final PlacementQuestion q in qs) {
        expect(q.optionIndexes.length, 3);
        expect(q.optionIndexes.toSet().length, 3);
        expect(q.optionIndexes[q.answerAt], q.letterIndex);
        expect(q.optionNames[q.answerAt], kHijaiLetters[q.letterIndex].name);
      }
    });

    test('order is fixed and covers the alphabet', () {
      final List<int> a =
          buildPlacementQuestions().map((q) => q.letterIndex).toList();
      final List<int> b =
          buildPlacementQuestions().map((q) => q.letterIndex).toList();
      expect(a, b);
      expect(a.first, 0);
      expect(a.last, greaterThan(20));
      expect(a, orderedEquals(<int>[...a]..sort()));
    });

    test('lesson n teaches letter n in the curriculum file', () {
      final Map<String, dynamic> d = jsonDecode(
              File('assets/academy/letters_curriculum.json').readAsStringSync())
          as Map<String, dynamic>;
      final List<Map<String, dynamic>> lessons = <Map<String, dynamic>>[
        for (final dynamic u in d['units'] as List<dynamic>)
          for (final dynamic l in (u as Map<String, dynamic>)['lessons']
              as List<dynamic>)
            l as Map<String, dynamic>,
      ];
      for (int i = 0; i < kHijaiLetters.length; i++) {
        expect(lessons[i]['id'], lessonIdForLetter(i));
        expect(lessons[i]['arabic'], kHijaiLetters[i].isolated);
      }
    });

    test('first missed letter sets the lesson', () {
      final List<bool> all = List<bool>.filled(8, true);
      expect(placementResultFor(<bool>[]).lessonNumber, 29);
      expect(placementResultFor(all).allKnown, isTrue);
      expect(placementResultFor(all).lessonNumber, 29);
      expect(placementResultFor(all).lessonId, 'letters-29');
      final List<bool> miss0 = <bool>[...all]..[0] = false;
      expect(placementResultFor(miss0).lessonNumber, 1);
      expect(placementResultFor(miss0).lessonId, 'letters-01');
      final List<bool> miss3 = <bool>[...all]
        ..[3] = false
        ..[5] = false;
      final PlacementResult r = placementResultFor(miss3);
      expect(r.lessonNumber, 10);
      expect(r.allKnown, isFalse);
    });
  });

  group('screen', () {
    Future<void> pump(WidgetTester t, List<String> opened, List<int> exits,
        {TextDirection dir = TextDirection.ltr, double scale = 1.0}) async {
      t.view.physicalSize = const Size(390, 844);
      t.view.devicePixelRatio = 1.0;
      addTearDown(t.view.resetPhysicalSize);
      addTearDown(t.view.resetDevicePixelRatio);
      await t.pumpWidget(ProviderScope(
        overrides: const <Override>[],
        child: MaterialApp(
          theme: AppTheme.dark(),
          builder: (BuildContext context, Widget? child) => Directionality(
            textDirection: dir,
            child: MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: TextScaler.linear(scale)),
              child: child!,
            ),
          ),
          home: LettersPlacementScreen(
            onOpenLesson: opened.add,
            onExit: () => exits.add(1),
          ),
        ),
      ));
      await t.pumpAndSettle();
    }

    Future<void> tapKey(WidgetTester t, String k) async {
      final Finder f = find.byKey(Key(k));
      await t.ensureVisible(f);
      await t.pumpAndSettle();
      await t.tap(f);
      await t.pumpAndSettle();
    }

    testWidgets('right answers lead to Lesson 29 and its button',
        (WidgetTester t) async {
      final List<String> opened = <String>[];
      await pump(t, opened, <int>[]);
      for (final PlacementQuestion q in buildPlacementQuestions()) {
        await tapKey(t, 'placement-opt-${q.answerAt}');
      }
      expect(find.text('Start at Lesson 29'), findsOneWidget);
      await tapKey(t, 'placement-open-lesson');
      expect(opened, <String>['letters-29']);
    });

    testWidgets('a wrong first answer starts at Lesson 1, skip works',
        (WidgetTester t) async {
      final List<String> opened = <String>[];
      final List<int> exits = <int>[];
      await pump(t, opened, exits, dir: TextDirection.rtl, scale: 2.0);
      final PlacementQuestion q0 = buildPlacementQuestions().first;
      await tapKey(t, 'placement-opt-${(q0.answerAt + 1) % 3}');
      for (final PlacementQuestion q in buildPlacementQuestions().skip(1)) {
        await tapKey(t, 'placement-opt-${q.answerAt}');
      }
      expect(find.text('Start at Lesson 1'), findsOneWidget);
      expect(t.takeException(), isNull);
      await tapKey(t, 'placement-open-lesson');
      expect(opened, <String>['letters-01']);
    });

    testWidgets('can be skipped at any time', (WidgetTester t) async {
      final List<int> exits = <int>[];
      await pump(t, <String>[], exits);
      await tapKey(t, 'placement-exit');
      expect(exits.length, 1);
    });
  });
}
