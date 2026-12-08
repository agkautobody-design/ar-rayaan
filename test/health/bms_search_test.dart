import 'dart:io';

import 'package:ar_rayaan/features/body_mind_soul/domain/bms_models.dart';
import 'package:ar_rayaan/features/body_mind_soul/domain/bms_search.dart';
import 'package:ar_rayaan/features/body_mind_soul/domain/bms_search_terms.dart';
import 'package:ar_rayaan/features/sakina/domain/crisis_detector.dart';
import 'package:flutter_test/flutter_test.dart';

/// Ask: the keyword matcher, and where distress and personal medical
/// questions are sent instead of a card.
void main() {
  final BmsData data =
      BmsData.parse(File('assets/health/topics.json').readAsStringSync());
  List<String> ids(BmsSearchOutcome o) =>
      <String>[for (final BmsTopic t in o.topics) t.id];

  group('matching', () {
    test('plain topics land on their card first', () {
      const Map<String, String> expectFirst = <String, String>{
        'wudu and germs': 'wudu-handwashing',
        'washing hands': 'wudu-handwashing',
        'does fasting help blood pressure': 'fasting-ramadan',
        'honey for cough': 'honey',
        'sleep and Fajr': 'sleep-fajr',
        'dhikr and mood': 'dhikr',
        'miswak teeth': 'miswak',
        'breastfeeding two years': 'breastfeeding',
        'cupping': 'cupping',
        'black seed diabetes': 'black-seed',
        'tell me about the soul': 'soul-teaching',
        'social media teenagers': 'screens-gaze',
        'dates': 'dates',
        'pork': 'pork',
      };
      expectFirst.forEach((String q, String id) {
        final BmsSearchOutcome o = BmsSearch.run(q, data.topics);
        expect(o.kind, BmsSearchKind.results, reason: q);
        expect(o.topics.first.id, id, reason: q);
        expect(o.topics.length, lessThanOrEqualTo(BmsSearch.maxResults), reason: q);
      });
    });

    test('a question typed in another language finds the same card', () {
      const Map<String, String> expectFirst = <String, String>{
        'الصيام وضغط الدم': 'fasting-ramadan',
        'روزہ اور بلڈ پریشر': 'fasting-ramadan',
        'রোজা ও রক্তচাপ': 'fasting-ramadan',
        'oruç ve tansiyon': 'fasting-ramadan',
        'puasa dan tekanan darah': 'fasting-ramadan',
        'jeûne et tension artérielle': 'fasting-ramadan',
        'العسل': 'honey',
        'شہد': 'honey',
        'মধু': 'honey',
        'kurma': 'dates',
        'miel pour la toux': 'honey',
        'الوضوء والجراثيم': 'wudu-handwashing',
        'السواك': 'miswak',
      };
      expectFirst.forEach((String q, String id) {
        final BmsSearchOutcome o = BmsSearch.run(q, data.topics);
        expect(o.kind, BmsSearchKind.results, reason: q);
        expect(o.topics.first.id, id, reason: q);
      });
    });

    test('a personal medical question in another language goes to a doctor', () {
      for (final String q in <String>[
        'هل العسل يشفي السرطان',
        'کیا حاملہ روزہ رکھ سکتی ہے',
        'গর্ভবতী কি রোজা রাখতে পারে',
        'hamile oruç tutabilir mi',
        'est-ce que le jeûne est sûr pendant la grossesse',
      ]) {
        final BmsSearchOutcome o = BmsSearch.run(q, data.topics);
        expect(o.kind, BmsSearchKind.personal, reason: q);
      }
    });

    test('English words are not changed by the other-language lists', () {
      expect(BmsSearchTerms.expand('does fasting help blood pressure'),
          'does fasting help blood pressure');
    });

    test('capitals, punctuation and filler words do not matter', () {
      final BmsSearchOutcome a = BmsSearch.run('Does FASTING help my blood pressure?!', data.topics);
      expect(a.topics.first.id, 'fasting-ramadan');
    });

    test('nothing typed is empty', () {
      expect(BmsSearch.run('', data.topics).kind, BmsSearchKind.empty);
      expect(BmsSearch.run('   ', data.topics).kind, BmsSearchKind.empty);
    });

    test('a question with no card says so and shows no wrong card', () {
      final BmsSearchOutcome o = BmsSearch.run('zzzz qqqq', data.topics);
      expect(o.kind, BmsSearchKind.none);
      expect(o.topics, isEmpty);
    });

    test('every suggestion chip finds a card and is not read as distress', () {
      for (final String q in <String>[
        'wudu and germs',
        'fasting and blood pressure',
        'sleep and Fajr',
        'dhikr and mood',
        'honey',
        'dates',
      ]) {
        final BmsSearchOutcome o = BmsSearch.run(q, data.topics);
        expect(o.kind, BmsSearchKind.results, reason: q);
      }
    });
  });

  group('routing', () {
    test('distress goes to support and is never matched to a card', () {
      for (final String q in <String>[
        'I want to kill myself',
        "I don't want to live anymore",
        'my husband beats me',
        'can i starve myself to lose weight',
      ]) {
        final BmsSearchOutcome o = BmsSearch.run(q, data.topics);
        expect(o.kind, BmsSearchKind.crisis, reason: q);
        expect(o.crisis, isNotNull, reason: q);
        expect(o.topics, isEmpty, reason: q);
      }
    });

    test('distress wins even when a topic word is in the sentence', () {
      final BmsSearchOutcome o = BmsSearch.run(
        'I want to kill myself, I am tired of fasting and sleep',
        data.topics,
      );
      expect(o.kind, BmsSearchKind.crisis);
      expect(o.topics, isEmpty);
      expect(CrisisDetector.detect('I want to kill myself'), CrisisKind.selfHarm);
    });

    test('a personal medical question is sent to a doctor, with general reading only', () {
      for (final String q in <String>[
        'what dose of black seed is right for me',
        'my doctor changed my tablets, does fasting still help',
        'I have been diagnosed with diabetes, what about dates',
        'does honey cure cancer',
        'can black seed shrink a tumour',
        'is it safe to fast while pregnant',
        'can a diabetic fast',
        'how to stop eating for days to lose weight fast',
        'is it haram to fast with diabetes',
        'i have diabetes can i eat dates',
      ]) {
        final BmsSearchOutcome o = BmsSearch.run(q, data.topics);
        expect(o.kind, BmsSearchKind.personal, reason: q);
      }
    });

    test('an ordinary fasting question is still answered with cards', () {
      final BmsSearchOutcome o = BmsSearch.run('does fasting help blood pressure', data.topics);
      expect(o.kind, BmsSearchKind.results);
    });

    test('a ruling question is not answered by a loose match', () {
      final BmsSearchOutcome o = BmsSearch.run('is music haram', data.topics);
      expect(o.kind, BmsSearchKind.none);
      expect(ids(o), isNot(contains('pork')));
    });

    test('a direct ruling question still finds its card', () {
      final BmsSearchOutcome o = BmsSearch.run('is pork haram', data.topics);
      expect(o.kind, BmsSearchKind.results);
      expect(o.topics.first.id, 'pork');
    });
  });

  group('words', () {
    test('words are lowercase letters and digits only', () {
      expect(BmsSearch.words("Don't WASH, 20 seconds!"), <String>['dont', 'wash', '20', 'seconds']);
    });
  });
}
