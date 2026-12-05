/// Body, Mind and Soul: the "Taught then, studied now" timeline and the
/// khutbah outlines. Pure Dart (no Flutter, no I/O), unit-tested with the
/// plain SDK.
///
/// Rules this part keeps, each one enforced by `test/health/`:
///  * the timeline is a list of dates, never a proof: the teaching was given
///    as worship, and no entry says it was given for a health reason;
///  * a practice that is older than Islam says so (the miswak);
///  * a research finding that the teaching never claimed is marked as such
///    (the smell receptors);
///  * khutbahs are original outlines, put worship first, and keep what
///    research found in its own labelled box.
library;

import 'dart:convert';

String _s(Object? v, [String fallback = '']) => v is String ? v : fallback;
List<String> _list(Object? v) =>
    v is List ? <String>[for (final Object? e in v) _s(e)] : const <String>[];

/// "1,240" from 1240.
String bmsGroupedNumber(int n) {
  final String s = n.abs().toString();
  final StringBuffer b = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return n < 0 ? '-$b' : b.toString();
}

/// A year as a person reads it: "3500 BC" or "1847".
String bmsYearLabel(int year) =>
    year < 0 ? '${bmsGroupedNumber(-year)} BC' : '$year';

/// A gap of [years] in words, rounded so it never claims more precision than
/// the dates have: "about 1,240 years".
String bmsApproxYears(int years) {
  final int y = years.abs();
  final int r = y >= 100 ? ((y / 10).round() * 10) : y;
  return 'about ${bmsGroupedNumber(r)} years';
}

enum BmsThenNowKind { first, older, context }

extension BmsThenNowKindX on BmsThenNowKind {
  /// The small label on the card.
  String get label {
    switch (this) {
      case BmsThenNowKind.first:
        return 'Taught first';
      case BmsThenNowKind.older:
        return 'Older than Islam';
      case BmsThenNowKind.context:
        return 'Not claimed by the teaching';
    }
  }

  static BmsThenNowKind parse(String? raw) {
    for (final BmsThenNowKind k in BmsThenNowKind.values) {
      if (k.name == raw) return k;
    }
    throw FormatException('Unknown timeline kind: $raw');
  }
}

/// A dated statement with a source.
class BmsDated {
  const BmsDated({
    required this.year,
    required this.text,
    required this.sourceTitle,
    required this.url,
  });

  final int year;
  final String text;
  final String sourceTitle;
  final String url;

  factory BmsDated.fromJson(Map<String, dynamic> j) => BmsDated(
        year: j['year'] is int ? j['year'] as int : 0,
        text: _s(j['text']),
        sourceTitle: _s(j['sourceTitle']),
        url: _s(j['url']),
      );
}

class BmsThenNow {
  const BmsThenNow({
    required this.id,
    required this.topic,
    required this.kind,
    required this.title,
    required this.taughtRef,
    required this.taughtText,
    required this.before,
    required this.found,
    required this.note,
  });

  final String id;
  final String topic;
  final BmsThenNowKind kind;
  final String title;
  final String taughtRef;
  final String taughtText;

  /// Set only when the practice is older than Islam.
  final BmsDated? before;
  final BmsDated found;
  final String note;

  factory BmsThenNow.fromJson(Map<String, dynamic> j) {
    final Map<String, dynamic> taught = j['taught'] as Map<String, dynamic>;
    final Object? rawBefore = j['before'];
    return BmsThenNow(
      id: _s(j['id']),
      topic: _s(j['topic']),
      kind: BmsThenNowKindX.parse(_s(j['kind'])),
      title: _s(j['title']),
      taughtRef: _s(taught['ref']),
      taughtText: _s(taught['text']),
      before: rawBefore is Map<String, dynamic> ? BmsDated.fromJson(rawBefore) : null,
      found: BmsDated.fromJson(j['found'] as Map<String, dynamic>),
      note: _s(j['note']),
    );
  }
}

class BmsTimeline {
  const BmsTimeline({
    required this.taughtYear,
    required this.intro,
    required this.entries,
  });

  /// The year revelation began (610 CE). Gaps are counted from it.
  final int taughtYear;
  final String intro;
  final List<BmsThenNow> entries;

  factory BmsTimeline.parse(String raw) {
    final Map<String, dynamic> j = json.decode(raw) as Map<String, dynamic>;
    return BmsTimeline(
      taughtYear: j['taughtYear'] is int ? j['taughtYear'] as int : 610,
      intro: _s(j['intro']),
      entries: <BmsThenNow>[
        for (final Object? e in (j['entries'] as List<dynamic>))
          BmsThenNow.fromJson(e as Map<String, dynamic>),
      ],
    );
  }

  /// Oldest research date first.
  List<BmsThenNow> get byYear {
    final List<BmsThenNow> out = List<BmsThenNow>.of(entries);
    out.sort((BmsThenNow a, BmsThenNow b) => a.found.year.compareTo(b.found.year));
    return out;
  }

  List<BmsThenNow> forTopic(String topicId) =>
      <BmsThenNow>[for (final BmsThenNow e in byYear) if (e.topic == topicId) e];

  /// Years from the teaching to the research date, or from the older practice
  /// to the teaching. The caption says which.
  int gapYears(BmsThenNow e) => e.found.year - taughtYear;

  int olderByYears(BmsThenNow e) => e.before == null ? 0 : taughtYear - e.before!.year;
}

class BmsKhutbahRef {
  const BmsKhutbahRef({required this.ref, required this.text});
  final String ref;
  final String text;
}

class BmsKhutbahScience {
  const BmsKhutbahScience({required this.topic, required this.line});
  final String topic;
  final String line;
}

class BmsKhutbahSection {
  const BmsKhutbahSection({
    required this.heading,
    required this.paragraphs,
    required this.refs,
    required this.science,
  });

  final String heading;
  final List<String> paragraphs;
  final List<BmsKhutbahRef> refs;
  final BmsKhutbahScience? science;

  factory BmsKhutbahSection.fromJson(Map<String, dynamic> j) {
    final Object? rawScience = j['science'];
    return BmsKhutbahSection(
      heading: _s(j['heading']),
      paragraphs: _list(j['paragraphs']),
      refs: <BmsKhutbahRef>[
        for (final Object? e in (j['refs'] as List<dynamic>? ?? const <dynamic>[]))
          BmsKhutbahRef(
            ref: _s((e as Map<String, dynamic>)['ref']),
            text: _s(e['text']),
          ),
      ],
      science: rawScience is Map<String, dynamic>
          ? BmsKhutbahScience(
              topic: _s(rawScience['topic']), line: _s(rawScience['line']))
          : null,
    );
  }
}

class BmsKhutbah {
  const BmsKhutbah({
    required this.id,
    required this.title,
    required this.occasion,
    required this.minutes,
    required this.summary,
    required this.topics,
    required this.sections,
    required this.closingAction,
    required this.closingDua,
  });

  final String id;
  final String title;
  final String occasion;
  final int minutes;
  final String summary;
  final List<String> topics;
  final List<BmsKhutbahSection> sections;
  final String closingAction;
  final String closingDua;

  /// The scholar-review register id of every khutbah (one shared item).
  String get reviewKey => 'bms.khutbahs';

  factory BmsKhutbah.fromJson(Map<String, dynamic> j) {
    final Map<String, dynamic> closing = j['closing'] as Map<String, dynamic>;
    return BmsKhutbah(
      id: _s(j['id']),
      title: _s(j['title']),
      occasion: _s(j['occasion']),
      minutes: j['minutes'] is int ? j['minutes'] as int : 0,
      summary: _s(j['summary']),
      topics: _list(j['topics']),
      sections: <BmsKhutbahSection>[
        for (final Object? e in (j['sections'] as List<dynamic>))
          BmsKhutbahSection.fromJson(e as Map<String, dynamic>),
      ],
      closingAction: _s(closing['action']),
      closingDua: _s(closing['dua']),
    );
  }
}

class BmsKhutbahs {
  const BmsKhutbahs({required this.intro, required this.items});

  final String intro;
  final List<BmsKhutbah> items;

  factory BmsKhutbahs.parse(String raw) {
    final Map<String, dynamic> j = json.decode(raw) as Map<String, dynamic>;
    return BmsKhutbahs(
      intro: _s(j['intro']),
      items: <BmsKhutbah>[
        for (final Object? e in (j['khutbahs'] as List<dynamic>))
          BmsKhutbah.fromJson(e as Map<String, dynamic>),
      ],
    );
  }

  BmsKhutbah? byId(String id) {
    for (final BmsKhutbah k in items) {
      if (k.id == id) return k;
    }
    return null;
  }
}
