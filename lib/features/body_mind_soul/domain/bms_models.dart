/// Body, Mind and Soul: the data model for `assets/health/topics.json`.
///
/// Pure Dart (no Flutter, no I/O) so it is unit-tested with the plain SDK.
///
/// Rules this module keeps, each one enforced by `test/health/`:
///  * worship comes first; health is never given as the reason for a ruling;
///  * what the faith teaches, what research found and what it does NOT show
///    are three separate things, never blended;
///  * every finding has a source link, a year and a label from the fixed
///    five-step evidence scale;
///  * no cure, prevention or proof wording;
///  * every topic carries the scholar and clinician review labels until a
///    named reviewer and a date are recorded (see `scholar_review.dart`).
library;

import 'dart:convert';

/// The fixed evidence scale. Never add a sixth step without a design review.
enum BmsEvidence { strong, promising, mixed, observational, little }

extension BmsEvidenceX on BmsEvidence {
  String get id => name;

  /// The short label on the chip.
  String get label {
    switch (this) {
      case BmsEvidence.strong:
        return 'Strong';
      case BmsEvidence.promising:
        return 'Promising';
      case BmsEvidence.mixed:
        return 'Mixed';
      case BmsEvidence.observational:
        return 'Observational';
      case BmsEvidence.little:
        return 'Little research';
    }
  }

  /// One plain sentence for the legend sheet.
  String get meaning {
    switch (this) {
      case BmsEvidence.strong:
        return 'Several large studies or reviews agree.';
      case BmsEvidence.promising:
        return 'Reviews or trials point the same way, but they are small or '
            'low in quality.';
      case BmsEvidence.mixed:
        return 'Studies disagree, or the result depends on the person.';
      case BmsEvidence.observational:
        return 'People who do this differ from those who do not. Cause is '
            'not shown.';
      case BmsEvidence.little:
        return 'Little or nothing was found on the practice itself.';
    }
  }

  static BmsEvidence parse(String? raw) {
    for (final BmsEvidence e in BmsEvidence.values) {
      if (e.name == raw) return e;
    }
    throw FormatException('Unknown evidence label: $raw');
  }
}

enum BmsPillar { body, mind, soul }

extension BmsPillarX on BmsPillar {
  String get title {
    switch (this) {
      case BmsPillar.body:
        return 'Body';
      case BmsPillar.mind:
        return 'Mind';
      case BmsPillar.soul:
        return 'Soul and community';
    }
  }

  String get line {
    switch (this) {
      case BmsPillar.body:
        return 'Cleanliness, food, movement, sleep and fasting';
      case BmsPillar.mind:
        return 'Remembrance, gratitude, forgiveness and what you take in';
      case BmsPillar.soul:
        return 'Praying together, family ties and giving';
    }
  }

  static BmsPillar parse(String? raw) {
    for (final BmsPillar p in BmsPillar.values) {
      if (p.name == raw) return p;
    }
    throw FormatException('Unknown pillar: $raw');
  }
}

String _s(Object? v, [String fallback = '']) => v is String ? v : fallback;
List<String> _list(Object? v) =>
    v is List ? <String>[for (final Object? e in v) _s(e)] : const <String>[];

/// A reference to what the faith teaches, in plain words (never a quotation
/// of scripture; the words of the Qur'an and hadith live in their own
/// screens).
class BmsTeaching {
  const BmsTeaching({required this.ref, required this.text});
  final String ref;
  final String text;

  factory BmsTeaching.fromJson(Map<String, dynamic> j) =>
      BmsTeaching(ref: _s(j['ref']), text: _s(j['text']));
}

/// One thing research found, with where it came from.
class BmsFinding {
  const BmsFinding({
    required this.claim,
    required this.direction,
    required this.label,
    required this.studyType,
    required this.n,
    required this.year,
    required this.sourceTitle,
    required this.url,
    required this.retrievedOn,
  });

  final String claim;

  /// supports, mixed, none or neutral.
  final String direction;
  final BmsEvidence label;
  final String studyType;
  final String n;
  final int year;
  final String sourceTitle;
  final String url;
  final String retrievedOn;

  factory BmsFinding.fromJson(Map<String, dynamic> j) => BmsFinding(
        claim: _s(j['claim']),
        direction: _s(j['direction']),
        label: BmsEvidenceX.parse(_s(j['label'])),
        studyType: _s(j['studyType']),
        n: _s(j['n']),
        year: j['year'] is int ? j['year'] as int : 0,
        sourceTitle: _s(j['sourceTitle']),
        url: _s(j['url']),
        retrievedOn: _s(j['retrievedOn']),
      );
}

class BmsQuizItem {
  const BmsQuizItem({
    required this.question,
    required this.options,
    required this.answer,
    required this.why,
  });

  final String question;
  final List<String> options;
  final int answer;
  final String why;

  factory BmsQuizItem.fromJson(Map<String, dynamic> j) => BmsQuizItem(
        question: _s(j['q']),
        options: _list(j['options']),
        answer: j['answer'] is int ? j['answer'] as int : 0,
        why: _s(j['why']),
      );
}

class BmsTopic {
  const BmsTopic({
    required this.id,
    required this.pillar,
    required this.title,
    required this.summary,
    required this.tags,
    required this.elder,
    required this.kids,
    required this.evidence,
    required this.teaching,
    required this.findings,
    required this.noResearch,
    required this.caution,
    required this.askDoctorIf,
    required this.notShown,
    required this.tryToday,
    required this.kidsLine,
    required this.kidsTry,
    required this.related,
    required this.quiz,
  });

  final String id;
  final BmsPillar pillar;
  final String title;
  final String summary;
  final List<String> tags;

  /// Fits an older reader (large text, short steps). Shown as a filter.
  final bool elder;

  /// Part of the short, safe set for children.
  final bool kids;
  final BmsEvidence evidence;
  final List<BmsTeaching> teaching;
  final List<BmsFinding> findings;

  /// Said plainly when the practice itself has not been studied.
  final String? noResearch;
  final String caution;
  final List<String> askDoctorIf;
  final List<String> notShown;
  final String tryToday;
  final String? kidsLine;
  final String? kidsTry;
  final List<String> related;
  final List<BmsQuizItem> quiz;

  /// The scholar-review register id of this topic.
  String get reviewKey => 'bms.$id';

  factory BmsTopic.fromJson(Map<String, dynamic> j) {
    final Object? rawNo = j['noResearch'];
    final Object? rawKidsLine = j['kidsLine'];
    final Object? rawKidsTry = j['kidsTry'];
    return BmsTopic(
      id: _s(j['id']),
      pillar: BmsPillarX.parse(_s(j['pillar'])),
      title: _s(j['title']),
      summary: _s(j['summary']),
      tags: _list(j['tags']),
      elder: j['elder'] == true,
      kids: j['kids'] == true,
      evidence: BmsEvidenceX.parse(_s(j['evidence'])),
      teaching: <BmsTeaching>[
        for (final Object? e in (j['teaching'] as List<dynamic>? ?? const <dynamic>[]))
          BmsTeaching.fromJson(e as Map<String, dynamic>),
      ],
      findings: <BmsFinding>[
        for (final Object? e in (j['findings'] as List<dynamic>? ?? const <dynamic>[]))
          BmsFinding.fromJson(e as Map<String, dynamic>),
      ],
      noResearch: rawNo is String ? rawNo : null,
      caution: _s(j['caution']),
      askDoctorIf: _list(j['askDoctorIf']),
      notShown: _list(j['notShown']),
      tryToday: _s(j['tryToday']),
      kidsLine: rawKidsLine is String ? rawKidsLine : null,
      kidsTry: rawKidsTry is String ? rawKidsTry : null,
      related: _list(j['related']),
      quiz: <BmsQuizItem>[
        for (final Object? e in (j['quiz'] as List<dynamic>? ?? const <dynamic>[]))
          BmsQuizItem.fromJson(e as Map<String, dynamic>),
      ],
    );
  }
}

/// A claim people repeat, and what the research and the faith actually say.
/// The claim text is the one place a banned word may appear, because it
/// quotes the myth being checked.
class BmsMyth {
  const BmsMyth({
    required this.id,
    required this.topic,
    required this.claim,
    required this.truth,
    required this.label,
  });

  final String id;
  final String topic;
  final String claim;
  final String truth;
  final BmsEvidence label;

  factory BmsMyth.fromJson(Map<String, dynamic> j) => BmsMyth(
        id: _s(j['id']),
        topic: _s(j['topic']),
        claim: _s(j['claim']),
        truth: _s(j['truth']),
        label: BmsEvidenceX.parse(_s(j['label'])),
      );
}

class BmsCourseDay {
  const BmsCourseDay({
    required this.day,
    required this.title,
    required this.topics,
    required this.doToday,
    required this.reflect,
  });

  final int day;
  final String title;
  final List<String> topics;
  final String doToday;
  final String reflect;

  factory BmsCourseDay.fromJson(Map<String, dynamic> j) => BmsCourseDay(
        day: j['day'] is int ? j['day'] as int : 0,
        title: _s(j['title']),
        topics: _list(j['topics']),
        doToday: _s(j['do']),
        reflect: _s(j['reflect']),
      );
}

class BmsData {
  const BmsData({
    required this.version,
    required this.updated,
    required this.topics,
    required this.myths,
    required this.course,
  });

  final int version;
  final String updated;
  final List<BmsTopic> topics;
  final List<BmsMyth> myths;
  final List<BmsCourseDay> course;

  /// Parses the bundled file. Throws [FormatException] on a bad record, so a
  /// broken data file is caught by the test and never shown half-read.
  factory BmsData.parse(String raw) {
    final Map<String, dynamic> j = json.decode(raw) as Map<String, dynamic>;
    return BmsData(
      version: j['version'] is int ? j['version'] as int : 1,
      updated: _s(j['updated']),
      topics: <BmsTopic>[
        for (final Object? e in (j['topics'] as List<dynamic>))
          BmsTopic.fromJson(e as Map<String, dynamic>),
      ],
      myths: <BmsMyth>[
        for (final Object? e in (j['myths'] as List<dynamic>? ?? const <dynamic>[]))
          BmsMyth.fromJson(e as Map<String, dynamic>),
      ],
      course: <BmsCourseDay>[
        for (final Object? e in (j['course'] as List<dynamic>? ?? const <dynamic>[]))
          BmsCourseDay.fromJson(e as Map<String, dynamic>),
      ],
    );
  }

  BmsTopic? topic(String id) {
    for (final BmsTopic t in topics) {
      if (t.id == id) return t;
    }
    return null;
  }

  List<BmsTopic> get kidsTopics =>
      <BmsTopic>[for (final BmsTopic t in topics) if (t.kids) t];

  List<BmsTopic> inPillar(BmsPillar p) =>
      <BmsTopic>[for (final BmsTopic t in topics) if (t.pillar == p) t];

  /// A different topic each day, from the ones that are fit for everyone
  /// (no pregnancy, medicine or alcohol topics on the Home card).
  BmsTopic dailyTopic(DateTime now) {
    final List<BmsTopic> pool = <BmsTopic>[
      for (final BmsTopic t in topics)
        if (_homeSafe.contains(t.id)) t,
    ];
    final List<BmsTopic> use = pool.isEmpty ? topics : pool;
    final int day = DateTime.utc(now.year, now.month, now.day)
        .difference(DateTime.utc(2026, 1, 1))
        .inDays;
    return use[day.abs() % use.length];
  }

  static const Set<String> _homeSafe = <String>{
    'wudu-handwashing',
    'miswak',
    'nails-grooming',
    'sleep-fajr',
    'quran-listening',
    'dhikr',
    'gratitude',
    'forgiveness',
    'congregation',
    'social-connection',
    'charity-giving',
    'soul-teaching',
  };
}
