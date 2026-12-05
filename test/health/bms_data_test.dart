import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/app/core/route_titles.dart';
import 'package:ar_rayaan/app/router.dart' show AppRoutes;
import 'package:ar_rayaan/features/body_mind_soul/domain/bms_models.dart';
import 'package:ar_rayaan/features/body_mind_soul/presentation/bms_routes.dart';
import 'package:flutter_test/flutter_test.dart';

import '../audit/router_source.dart';

/// The rules of the Body, Mind and Soul module, each one a test. They run on
/// the bundled data file, so a new topic that breaks a rule fails CI.
void main() {
  final String raw = File('assets/health/topics.json').readAsStringSync();
  final BmsData data = BmsData.parse(raw);
  final Map<String, dynamic> rawJson = json.decode(raw) as Map<String, dynamic>;

  // Words that promise a cure, prevention or proof. They may appear only in
  // the quoted claim of a myth, where the myth is being checked.
  final RegExp banned = RegExp(
    r'\b(cures?|cured|prevents?|prevented|proves?|proven|heals?|healed|healing|miracles?)\b|scientifically proven',
    caseSensitive: false,
  );

  Iterable<String> strings(BmsTopic t) sync* {
    yield t.title;
    yield t.summary;
    yield* t.tags;
    for (final BmsTeaching x in t.teaching) {
      yield x.ref;
      yield x.text;
    }
    for (final BmsFinding f in t.findings) {
      yield f.claim;
      yield f.studyType;
      yield f.n;
      yield f.sourceTitle;
    }
    if (t.noResearch != null) yield t.noResearch!;
    yield t.caution;
    yield* t.askDoctorIf;
    yield* t.notShown;
    yield t.tryToday;
    if (t.kidsLine != null) yield t.kidsLine!;
    if (t.kidsTry != null) yield t.kidsTry!;
    for (final BmsQuizItem q in t.quiz) {
      yield q.question;
      yield* q.options;
      yield q.why;
    }
  }

  group('the data file', () {
    test('parses, and the counts are what the screens say', () {
      expect(data.topics.length, 26);
      expect(data.myths.length, 12);
      expect(data.course.length, 7);
      expect(rawJson['version'], 1);
    });

    test('topic ids are unique and every pillar has topics', () {
      final Set<String> ids = <String>{for (final BmsTopic t in data.topics) t.id};
      expect(ids.length, data.topics.length);
      for (final BmsPillar p in BmsPillar.values) {
        expect(data.inPillar(p), isNotEmpty, reason: p.name);
      }
    });

    test('related, myth and course links point at real topics', () {
      final Set<String> ids = <String>{for (final BmsTopic t in data.topics) t.id};
      for (final BmsTopic t in data.topics) {
        for (final String r in t.related) {
          expect(ids.contains(r), isTrue, reason: '${t.id} -> $r');
          expect(r == t.id, isFalse, reason: '${t.id} relates to itself');
        }
      }
      for (final BmsMyth m in data.myths) {
        expect(ids.contains(m.topic), isTrue, reason: m.id);
      }
      for (final BmsCourseDay c in data.course) {
        expect(c.topics, isNotEmpty);
        for (final String r in c.topics) {
          expect(ids.contains(r), isTrue, reason: 'day ${c.day} -> $r');
        }
      }
      expect(<int>[for (final BmsCourseDay c in data.course) c.day],
          <int>[1, 2, 3, 4, 5, 6, 7]);
    });

    test('every topic has teaching, a caution, a try-today line and 3 questions', () {
      for (final BmsTopic t in data.topics) {
        expect(t.teaching, isNotEmpty, reason: t.id);
        for (final BmsTeaching x in t.teaching) {
          expect(x.ref.trim(), isNotEmpty, reason: t.id);
          expect(x.text.trim(), isNotEmpty, reason: t.id);
        }
        expect(t.caution.trim(), isNotEmpty, reason: t.id);
        expect(t.tryToday.trim(), isNotEmpty, reason: t.id);
        expect(t.askDoctorIf, isNotEmpty, reason: t.id);
        expect(t.quiz.length, 3, reason: t.id);
        for (final BmsQuizItem q in t.quiz) {
          expect(q.options.length, greaterThanOrEqualTo(2), reason: t.id);
          expect(q.answer, inInclusiveRange(0, q.options.length - 1), reason: t.id);
          expect(q.why.trim(), isNotEmpty, reason: t.id);
        }
      }
    });

    test('a topic with no findings says plainly that the practice is not studied', () {
      for (final BmsTopic t in data.topics) {
        if (t.findings.isEmpty) {
          expect(t.noResearch, isNotNull, reason: t.id);
          expect(t.noResearch!.trim(), isNotEmpty, reason: t.id);
          expect(<BmsEvidence>[BmsEvidence.little].contains(t.evidence), isTrue,
              reason: '${t.id} has no findings but is labelled ${t.evidence.label}');
        }
      }
    });
  });

  group('findings', () {
    test('every finding has a source link, a year, a date checked and a label', () {
      final RegExp iso = RegExp(r'^\d{4}-\d{2}-\d{2}$');
      for (final BmsTopic t in data.topics) {
        for (final BmsFinding f in t.findings) {
          expect(f.claim.trim(), isNotEmpty, reason: t.id);
          expect(f.url.startsWith('https://'), isTrue, reason: '${t.id}: ${f.url}');
          expect(Uri.tryParse(f.url)?.host, isNotEmpty, reason: '${t.id}: ${f.url}');
          expect(f.year, inInclusiveRange(1990, 2026), reason: '${t.id}: ${f.sourceTitle}');
          expect(iso.hasMatch(f.retrievedOn), isTrue, reason: t.id);
          expect(f.sourceTitle.trim(), isNotEmpty, reason: t.id);
          expect(f.studyType.trim(), isNotEmpty, reason: t.id);
          expect(<String>['supports', 'mixed', 'none', 'neutral'].contains(f.direction),
              isTrue, reason: '${t.id}: ${f.direction}');
        }
      }
    });

    test('the same source is not listed twice in a topic', () {
      for (final BmsTopic t in data.topics) {
        final List<String> urls = <String>[for (final BmsFinding f in t.findings) f.url];
        expect(urls.toSet().length, urls.length, reason: t.id);
      }
    });

    test('a topic is never labelled stronger than its strongest finding', () {
      for (final BmsTopic t in data.topics) {
        if (t.findings.isEmpty) continue;
        final int best = <int>[
          for (final BmsFinding f in t.findings) f.label.index,
        ].reduce((int a, int b) => a < b ? a : b);
        // BmsEvidence.index: strong 0 ... little 4. A smaller index is stronger.
        expect(t.evidence.index >= best, isTrue,
            reason: '${t.id} is ${t.evidence.label} but its best finding is '
                '${BmsEvidence.values[best].label}');
      }
    });
  });

  group('wording', () {
    test('no cure, prevention, proof or miracle wording outside a myth claim', () {
      for (final BmsTopic t in data.topics) {
        for (final String s in strings(t)) {
          expect(banned.hasMatch(s), isFalse, reason: '${t.id}: "$s"');
        }
      }
      for (final BmsMyth m in data.myths) {
        // The claim quotes the myth. The answer may not repeat the promise.
        expect(banned.hasMatch(m.truth), isFalse,
            reason: '${m.id}: "${m.truth}"');
      }
    });

    test('health is never given as the reason for a ruling', () {
      for (final String id in <String>['alcohol', 'pork']) {
        final BmsTopic t = data.topic(id)!;
        final String c = t.caution.toLowerCase();
        expect(
          c.contains('command') || c.contains('does not depend'),
          isTrue,
          reason: '$id must say the ruling rests on the command',
        );
      }
      final BmsTopic pork = data.topic('pork')!;
      expect(pork.notShown.any((String s) => s.toLowerCase().contains('forbidden because')),
          isTrue);
    });

    test('children see no alcohol, no illness and no medicine', () {
      final RegExp unsafe = RegExp(
        r'\b(alcohol|wine|beer|drugs?|cancer|disease|diseases|infection|infections|illness|sick|die|death|medicine|pills?)\b',
        caseSensitive: false,
      );
      expect(data.kidsTopics, isNotEmpty);
      for (final BmsTopic t in data.kidsTopics) {
        expect(t.kidsLine, isNotNull, reason: t.id);
        expect(t.kidsTry, isNotNull, reason: t.id);
        expect(unsafe.hasMatch(t.kidsLine!), isFalse, reason: '${t.id}: ${t.kidsLine}');
        expect(unsafe.hasMatch(t.kidsTry!), isFalse, reason: '${t.id}: ${t.kidsTry}');
      }
      for (final String id in <String>['alcohol', 'pork', 'fasting-ramadan', 'cupping',
          'black-seed', 'breastfeeding']) {
        expect(data.topic(id)!.kids, isFalse, reason: id);
      }
    });

    test('the Home card only uses topics fit for everyone', () {
      final Set<String> unfit = <String>{
        'alcohol', 'pork', 'fasting-ramadan', 'cupping', 'black-seed', 'honey',
        'dates', 'breastfeeding', 'barley-talbina', 'eating-thirds',
      };
      for (int d = 0; d < 400; d++) {
        final BmsTopic t = data.dailyTopic(DateTime(2026, 12, 4).add(Duration(days: d)));
        expect(unfit.contains(t.id), isFalse, reason: t.id);
      }
    });

    test('there are no Arabic-script quotations of scripture in the cards', () {
      final RegExp arabic = RegExp(r'[؀-ۿ]');
      for (final BmsTopic t in data.topics) {
        for (final String s in strings(t)) {
          expect(arabic.hasMatch(s), isFalse, reason: '${t.id}: "$s"');
        }
      }
    });
  });

  group('review labels and the register', () {
    test('every topic and screen key is an id in the scholar-review register', () {
      final Map<String, dynamic> reg = json.decode(
        File('tool/scholar_review/register.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      final List<dynamic> items = reg['items'] as List<dynamic>;
      final Set<String> ids = <String>{
        for (final dynamic i in items) (i as Map<String, dynamic>)['id'] as String,
      };
      for (final BmsTopic t in data.topics) {
        expect(ids.contains(t.reviewKey), isTrue, reason: t.reviewKey);
      }
      for (final String k in <String>['bms.course', 'bms.myths', 'bms.kids']) {
        expect(ids.contains(k), isTrue, reason: k);
      }
      // The hub and the other screens use the parent key `bms`.
      expect(ids.any((String i) => i.startsWith('bms.')), isTrue);
    });
  });

  group('routes', () {
    test('the module addresses match the router constants', () {
      expect(BmsRoutes.hub, AppRoutes.bms);
      expect(BmsRoutes.topics, AppRoutes.bmsTopics);
      expect(BmsRoutes.topic, AppRoutes.bmsTopic);
      expect(BmsRoutes.ask, AppRoutes.bmsAsk);
      expect(BmsRoutes.course, AppRoutes.bmsCourse);
      expect(BmsRoutes.myths, AppRoutes.bmsMyths);
      expect(BmsRoutes.habits, AppRoutes.bmsHabits);
      expect(BmsRoutes.review, AppRoutes.bmsReview);
      expect(BmsRoutes.kids, AppRoutes.bmsKids);
    });

    test('every address is a real route with a page title', () {
      final RouterSource router = RouterSource.read();
      for (final String r in BmsRoutes.all) {
        expect(router.resolves(r), isTrue, reason: '$r is not in router.dart');
        expect(RouteTitles.forPath(r), isNot(RouteTitles.appName),
            reason: '$r has no title');
      }
    });

    test('links carry what the screens read', () {
      expect(BmsRoutes.topicOf('wudu-handwashing'),
          '/body-mind-soul/topic?id=wudu-handwashing');
      expect(BmsRoutes.courseDay(3), '/body-mind-soul/course?day=3');
      expect(BmsRoutes.topicsOf(pillar: 'mind', elder: true),
          '/body-mind-soul/topics?pillar=mind&elder=1');
      expect(BmsRoutes.topicsOf(), '/body-mind-soul/topics');
      expect(Uri.parse(BmsRoutes.askOf('a b')).queryParameters['q'], 'a b');
    });

    test('the data folder is bundled', () {
      expect(File('pubspec.yaml').readAsStringSync(), contains('- assets/health/'));
    });
  });
}
