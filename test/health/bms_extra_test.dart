import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/features/body_mind_soul/domain/bms_extra_models.dart';
import 'package:ar_rayaan/features/body_mind_soul/domain/bms_models.dart';
import 'package:flutter_test/flutter_test.dart';

/// "Taught then, studied now" and the khutbah outlines: dates and outlines,
/// never proof, cure or a health reason for worship.
void main() {
  final BmsData topics =
      BmsData.parse(File('assets/health/topics.json').readAsStringSync());
  final BmsTimeline tl =
      BmsTimeline.parse(File('assets/health/then_now.json').readAsStringSync());
  final BmsKhutbahs kh =
      BmsKhutbahs.parse(File('assets/health/khutbahs.json').readAsStringSync());

  final RegExp banned = RegExp(
    r'\b(cures?|cured|prevents?|prevented|proves?|proven|heals?|healed|healing|miracles?)\b|scientifically proven',
    caseSensitive: false,
  );
  final RegExp arabic = RegExp(r'[؀-ۿ]');

  Iterable<String> tlStrings(BmsThenNow e) sync* {
    yield e.title;
    yield e.taughtText;
    yield e.note;
    yield e.found.text;
    if (e.before != null) yield e.before!.text;
  }

  Iterable<String> khStrings(BmsKhutbah k) sync* {
    yield k.title;
    yield k.summary;
    yield k.closingAction;
    yield k.closingDua;
    for (final BmsKhutbahSection s in k.sections) {
      yield s.heading;
      yield* s.paragraphs;
      for (final BmsKhutbahRef r in s.refs) {
        yield r.text;
      }
      if (s.science != null) yield s.science!.line;
    }
  }

  group('timeline', () {
    test('has entries, unique ids, and every topic exists', () {
      expect(tl.entries.length, 11);
      expect(tl.entries.map((BmsThenNow e) => e.id).toSet().length, 11);
      for (final BmsThenNow e in tl.entries) {
        expect(topics.topic(e.topic), isNotNull, reason: '${e.id}: ${e.topic}');
      }
    });

    test('every date is real and every source is https', () {
      expect(tl.taughtYear, 610);
      for (final BmsThenNow e in tl.entries) {
        expect(e.found.url.startsWith('https://'), isTrue, reason: e.id);
        expect(e.found.sourceTitle, isNotEmpty, reason: e.id);
        expect(e.found.year, inInclusiveRange(1800, 2026), reason: e.id);
        expect(e.taughtRef, isNotEmpty, reason: e.id);
        expect(e.taughtText, isNotEmpty, reason: e.id);
        expect(e.note, isNotEmpty, reason: e.id);
      }
    });

    test('a practice older than Islam says so, and only those do', () {
      for (final BmsThenNow e in tl.entries) {
        if (e.kind == BmsThenNowKind.older) {
          expect(e.before, isNotNull, reason: e.id);
          expect(e.before!.year, lessThan(tl.taughtYear), reason: e.id);
          expect(e.before!.url.startsWith('https://'), isTrue, reason: e.id);
          expect(tl.olderByYears(e), greaterThan(0));
        } else {
          expect(e.before, isNull, reason: e.id);
        }
      }
      expect(tl.entries.where((BmsThenNow e) => e.kind == BmsThenNowKind.older),
          isNotEmpty);
    });

    test('findings the teaching never claimed are marked', () {
      final BmsThenNow r = tl.entries.firstWhere((BmsThenNow e) => e.id == 'tn-receptors');
      expect(r.kind, BmsThenNowKind.context);
      expect(r.kind.label, 'Not claimed by the teaching');
    });

    test('no cure or proof words, no Arabic script', () {
      for (final BmsThenNow e in tl.entries) {
        for (final String s in tlStrings(e)) {
          expect(banned.hasMatch(s), isFalse, reason: '${e.id}: "$s"');
          expect(arabic.hasMatch(s), isFalse, reason: '${e.id}: "$s"');
        }
      }
    });

    test('ordering and number helpers', () {
      final List<int> years = tl.byYear.map((BmsThenNow e) => e.found.year).toList();
      expect(years, List<int>.of(years)..sort());
      expect(bmsGroupedNumber(1240), '1,240');
      expect(bmsApproxYears(1237), 'about 1,240 years');
      expect(bmsApproxYears(42), 'about 42 years');
      expect(bmsYearLabel(-3500), '3,500 BC');
      expect(bmsYearLabel(1847), '1847');
    });
  });

  group('khutbahs', () {
    test('five outlines with unique ids and real topics', () {
      expect(kh.items.length, 5);
      expect(kh.items.map((BmsKhutbah k) => k.id).toSet().length, 5);
      for (final BmsKhutbah k in kh.items) {
        expect(k.sections, isNotEmpty, reason: k.id);
        expect(k.closingAction, isNotEmpty, reason: k.id);
        expect(k.closingDua, isNotEmpty, reason: k.id);
        expect(k.minutes, inInclusiveRange(5, 20), reason: k.id);
        for (final String t in k.topics) {
          expect(topics.topic(t), isNotNull, reason: '${k.id}: $t');
        }
        for (final BmsKhutbahSection s in k.sections) {
          expect(s.paragraphs, isNotEmpty, reason: '${k.id}: ${s.heading}');
          if (s.science != null) {
            expect(topics.topic(s.science!.topic), isNotNull,
                reason: '${k.id}: ${s.science!.topic}');
            expect(s.science!.line, isNotEmpty);
          }
        }
      }
    });

    test('worship comes first: wudu and sujood open with the command or the nearness', () {
      final BmsKhutbah w = kh.byId('kh-wudu')!;
      expect(w.sections.first.heading, 'Why we make wudu');
      final BmsKhutbah s = kh.byId('kh-sujood')!;
      expect(s.sections.first.refs.map((BmsKhutbahRef r) => r.ref), contains('Muslim 482'));
    });

    test('no cure or proof words, no Arabic script, no quotation marks', () {
      for (final BmsKhutbah k in kh.items) {
        for (final String s in khStrings(k)) {
          expect(banned.hasMatch(s), isFalse, reason: '${k.id}: "$s"');
          expect(arabic.hasMatch(s), isFalse, reason: '${k.id}: "$s"');
          expect(s.contains('"') || s.contains('“'), isFalse, reason: '${k.id}: "$s"');
        }
      }
    });

    test('the file says the outlines are original drafts for scholar review', () {
      expect(kh.intro, contains('original drafts'));
      expect(kh.intro, contains('scholar should review'));
    });

    test('a bad id finds nothing', () {
      expect(kh.byId('nope'), isNull);
    });
  });

  test('the new topics keep the honest line on the receptor claim', () {
    final Map<String, dynamic> j =
        json.decode(File('assets/health/topics.json').readAsStringSync())
            as Map<String, dynamic>;
    final String all = json.encode(j);
    expect(all.contains('500 receptors'), isTrue); // only as a myth claim
    final BmsMyth m = topics.myths.firstWhere((BmsMyth x) => x.id == 'm13');
    expect(m.label, BmsEvidence.little);
  });
}
