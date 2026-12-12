import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/core/content/content_sync.dart';

/// One key verse and why it is listed. Either field may be missing.
class ProphetVerse {
  const ProphetVerse({this.ref, this.why});
  final String? ref;
  final String? why;

  factory ProphetVerse.fromJson(Map<String, dynamic> j) =>
      ProphetVerse(ref: _s(j['ref']), why: _s(j['why']));
}

/// One prophet in the History of the Prophets. Every field except [id] and
/// [name] may be null; a null field is simply not shown (never replaced with
/// made-up text).
/// One line of "What the Qur'an says": a verse reference and a short note.
/// A bare string in the file is read as a note with no reference.
class ProphetQuranItem {
  const ProphetQuranItem({this.ref, this.note});
  final String? ref;
  final String? note;
  static ProphetQuranItem? fromJson(dynamic j) {
    if (j is Map<String, dynamic>) {
      final ProphetQuranItem i =
          ProphetQuranItem(ref: _s(j['ref']), note: _s(j['note']));
      return i.ref == null && i.note == null ? null : i;
    }
    final String? t = _s(j);
    return t == null ? null : ProphetQuranItem(note: t);
  }
}

/// One line of "What tradition adds": a hadith reference, the grade and who
/// gave it, and a short summary. Nothing here was checked beyond that grade.
class ProphetTraditionItem {
  const ProphetTraditionItem({this.ref, this.grade, this.grader, this.summary});
  final String? ref;
  final String? grade;
  final String? grader;
  final String? summary;
  static ProphetTraditionItem? fromJson(dynamic j) {
    if (j is Map<String, dynamic>) {
      final ProphetTraditionItem i = ProphetTraditionItem(
        ref: _s(j['ref']),
        grade: _s(j['grade']),
        grader: _s(j['grader']),
        summary: _s(j['summary']),
      );
      return i.ref == null && i.summary == null ? null : i;
    }
    final String? t = _s(j);
    return t == null ? null : ProphetTraditionItem(summary: t);
  }
}

class ProphetHistory {
  const ProphetHistory({
    required this.id,
    required this.name,
    this.nameAr,
    this.familiar = const <String>[],
    this.order,
    this.eraText,
    this.sentTo,
    this.place,
    this.signOrMission,
    this.summary,
    this.keyVerses = const <ProphetVerse>[],
    this.quranLayer = const <ProphetQuranItem>[],
    this.traditionLayer = const <ProphetTraditionItem>[],
    this.storyId,
    this.layerId,
    this.treeNodeId,
    this.sourceLabel,
    this.sources = const <String>[],
  });

  final String id;
  final String name;
  final String? nameAr;
  final List<String> familiar;
  final int? order;
  final String? eraText;
  final String? sentTo;
  final String? place;
  final String? signOrMission;
  final String? summary;
  final List<ProphetVerse> keyVerses;
  final List<ProphetQuranItem> quranLayer;
  final List<ProphetTraditionItem> traditionLayer;
  final String? storyId;
  final String? layerId;
  final String? treeNodeId;
  final String? sourceLabel;
  final List<String> sources;

  /// True when [q] (already lower-cased and trimmed) matches the English
  /// name, a familiar name or the Arabic name.
  bool matches(String q) {
    if (q.isEmpty) return true;
    final String bare = _fold(q);
    final List<String> hay = <String>[
      name,
      ...familiar,
      if (nameAr != null) nameAr!,
    ];
    for (final String h in hay) {
      if (h.toLowerCase().contains(q) || _fold(h).contains(bare)) return true;
    }
    return false;
  }

  factory ProphetHistory.fromJson(Map<String, dynamic> j) => ProphetHistory(
        id: (j['id'] ?? '').toString(),
        name: (j['name'] ?? '').toString(),
        nameAr: _s(j['nameAr']),
        familiar: _list(j['familiar']),
        order: j['order'] is num ? (j['order'] as num).toInt() : null,
        eraText: _s(j['eraText']),
        sentTo: _s(j['sentTo']),
        place: _s(j['place']),
        signOrMission: _s(j['signOrMission']),
        summary: _s(j['summary']),
        keyVerses: <ProphetVerse>[
          if (j['keyVerses'] is List)
            for (final dynamic v in j['keyVerses'] as List<dynamic>)
              if (v is Map<String, dynamic>) ProphetVerse.fromJson(v),
        ],
        quranLayer: <ProphetQuranItem>[
          if (j['quranLayer'] is List)
            for (final dynamic e in j['quranLayer'] as List<dynamic>)
              if (ProphetQuranItem.fromJson(e) != null)
                ProphetQuranItem.fromJson(e)!,
        ],
        traditionLayer: <ProphetTraditionItem>[
          if (j['traditionLayer'] is List)
            for (final dynamic e in j['traditionLayer'] as List<dynamic>)
              if (ProphetTraditionItem.fromJson(e) != null)
                ProphetTraditionItem.fromJson(e)!,
        ],
        storyId: _s(j['storyId']),
        layerId: _s(j['layerId']),
        treeNodeId: _s(j['treeNodeId']),
        sourceLabel: _s(j['sourceLabel']),
        sources: _list(j['sources']),
      );
}

/// The whole file: a short header and the prophets in order.
class ProphetsHistoryData {
  const ProphetsHistoryData({
    this.title,
    this.note,
    this.reviewNeeded = true,
    this.quranNote,
    required this.prophets,
  });

  final String? title;
  final String? note;
  final bool reviewNeeded;
  final String? quranNote;
  final List<ProphetHistory> prophets;

  ProphetHistory? byId(String id) {
    for (final ProphetHistory p in prophets) {
      if (p.id == id) return p;
    }
    return null;
  }

  factory ProphetsHistoryData.parse(String raw) {
    final dynamic root = jsonDecode(raw);
    if (root is! Map<String, dynamic>) {
      throw const FormatException('prophets history: not an object');
    }
    final Map<String, dynamic> meta = root['meta'] is Map<String, dynamic>
        ? root['meta'] as Map<String, dynamic>
        : const <String, dynamic>{};
    final List<ProphetHistory> list = <ProphetHistory>[
      if (root['prophets'] is List)
        for (final dynamic p in root['prophets'] as List<dynamic>)
          if (p is Map<String, dynamic>) ProphetHistory.fromJson(p),
    ].where((ProphetHistory p) => p.id.isNotEmpty && p.name.isNotEmpty).toList();
    // Stable order: by `order` when present, otherwise file order.
    final List<MapEntry<int, ProphetHistory>> indexed =
        list.asMap().entries.toList()
          ..sort((a, b) {
            final int oa = a.value.order ?? (1 << 30);
            final int ob = b.value.order ?? (1 << 30);
            final int c = oa.compareTo(ob);
            return c != 0 ? c : a.key.compareTo(b.key);
          });
    return ProphetsHistoryData(
      title: _s(meta['title']),
      note: _s(meta['note']),
      reviewNeeded: meta['reviewNeeded'] != false,
      quranNote: _s(meta["qur'anNote"]) ?? _s(meta['quranNote']),
      prophets: <ProphetHistory>[for (final e in indexed) e.value],
    );
  }
}

String? _s(dynamic v) {
  if (v == null) return null;
  final String t = v.toString().trim();
  return t.isEmpty ? null : t;
}

List<String> _list(dynamic v) => <String>[
      if (v is List)
        for (final dynamic e in v)
          if (_s(e) != null) _s(e)!,
    ];

/// Lower-cases and drops apostrophes, hyphens, dots and Arabic diacritics so
/// "Shu'ayb", "Shuayb" and "شُعَيب" all find each other.
String _fold(String s) => s
    .toLowerCase()
    .replaceAll(RegExp('[ؐ-ًؚ-ٰٟۖ-ۭ]'), '')
    .replaceAll(RegExp("[\\s'’ʿʾ‘`\\-.]"), '');

final FutureProvider<ProphetsHistoryData> prophetsHistoryProvider =
    FutureProvider<ProphetsHistoryData>(
  (ref) => ContentSync.loadParsed<ProphetsHistoryData>(
    'prophets/history.json',
    ProphetsHistoryData.parse,
  ),
);
