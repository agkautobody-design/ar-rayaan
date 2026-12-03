import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/app/core/scholar_review.dart';
import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/academy/presentation/tajweed_cards_screen.dart';

void main() {
  test('the deck is a real beginner-to-intermediate set', () {
    expect(kTajweedCards.length, inInclusiveRange(30, 40));
  });

  test('ids are unique and titles are unique', () {
    final Set<String> ids = kTajweedCards.map((TajweedCard c) => c.id).toSet();
    final Set<String> titles =
        kTajweedCards.map((TajweedCard c) => c.title).toSet();
    expect(ids.length, kTajweedCards.length);
    expect(titles.length, kTajweedCards.length);
  });

  test('no card has an empty field', () {
    for (final TajweedCard c in kTajweedCards) {
      expect(c.id.trim(), isNotEmpty, reason: c.title);
      expect(c.title.trim(), isNotEmpty, reason: c.id);
      expect(c.rule.trim(), isNotEmpty, reason: c.id);
      expect(c.jaliKhafi.trim(), isNotEmpty, reason: c.id);
      expect(c.source.trim(), isNotEmpty, reason: c.id);
      expect(c.examples, isNotEmpty, reason: c.id);
      for (final String e in c.examples) {
        expect(e.trim(), isNotEmpty, reason: c.id);
      }
    }
  });

  test('every card has a register entry, so it carries the review flag', () {
    final Map<String, dynamic> reg = jsonDecode(
            File('tool/scholar_review/register.json').readAsStringSync())
        as Map<String, dynamic>;
    final Map<String, Map<String, dynamic>> byId = <String, Map<String, dynamic>>{
      for (final dynamic i in reg['items'] as List<dynamic>)
        (i as Map<String, dynamic>)['id'] as String: i,
    };
    for (int i = 0; i < kTajweedCards.length; i++) {
      final String key = tajweedCardReviewKey(i);
      expect(byId.containsKey(key), isTrue, reason: key);
      expect(byId[key]!['key'], 'title: ${kTajweedCards[i].title}',
          reason: key);
      expect(scholarReviewStillNeeded(key), isTrue, reason: key);
    }
  });

  test('the rule text makes no dosing or medical claims', () {
    final RegExp bad = RegExp(r'\b(dose|dosage|mg|cure|heal)\b',
        caseSensitive: false);
    for (final TajweedCard c in kTajweedCards) {
      expect(bad.hasMatch('${c.rule} ${c.jaliKhafi}'), isFalse, reason: c.id);
    }
  });

  Future<void> pump(WidgetTester t, TextDirection dir) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    t.view.physicalSize = const Size(390 * 3, 844 * 3);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.reset);
    await t.pumpWidget(ProviderScope(
      overrides: <Override>[sharedPreferencesProvider.overrideWithValue(prefs)],
      child: MaterialApp(
        theme: AppTheme.dark(),
        builder: (BuildContext context, Widget? child) => Directionality(
          textDirection: dir,
          child: MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: const TextScaler.linear(2.0)),
            child: child!,
          ),
        ),
        home: const TajweedCardsScreen(),
      ),
    ));
    await t.pump();
  }

  for (final TextDirection dir in TextDirection.values) {
    testWidgets('renders at text scale 2.0 without overflow ($dir)',
        (WidgetTester t) async {
      await pump(t, dir);
      await t.pump(const Duration(milliseconds: 500));
      expect(find.byType(ListView), findsOneWidget);
      for (int i = 0; i < 12; i++) {
        await t.drag(find.byType(ListView), const Offset(0, -2500));
        await t.pump();
      }
      expect(t.takeException(), isNull);
      expect(find.text(kScholarReviewNeeded), findsWidgets);
    });
  }
}
