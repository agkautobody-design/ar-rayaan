import 'dart:convert';

import '../../../app/core/content/content_sync.dart';
import '../../stories/domain/story.dart';
import 'hadi_prophets.dart';

/// "Tell me the story of the night journey", "read me a khutbah about
/// patience", "what khutbahs do you have?": answered from the app's own
/// story library (every pack under assets/stories including the daily du'as and
/// the New Muslim Path), quoted and never rewritten, with a button to the
/// full story.
///
/// The prophets keep their own finder ([HadiProphets]); this one covers the
/// women of Islam, the Seerah, the Companions, the unseen, the signs, the
/// tales, modern hadith stories and the khutbahs. A question it is not sure
/// about returns null, so the older answers are never taken away.
abstract final class HadiStories {
  /// Shelves searched, in the order the Stories screen lists them.
  static const List<String> packs = <String>[
    'prophets',
    'women',
    'seerah',
    'companions',
    'ghayb',
    'signs',
    'tales',
    'khutbahs',
    'modernhadith',
    'dailyduas',
    'newmuslim',
  ];

  static const Map<String, String> _shelfNames = <String, String>{
    'prophets': 'the prophets',
    'women': 'women of Islam',
    'seerah': 'the Seerah',
    'companions': 'the Companions',
    'ghayb': 'the unseen',
    'signs': 'signs',
    'tales': 'tales',
    'khutbahs': 'khutbahs',
    'modernhadith': 'hadith for today',
    'dailyduas': 'daily du\'as',
    'newmuslim': 'the New Muslim Path',
  };

  /// Both list replies carry this phrase, so the controller keeps them as
  /// written (the story replies carry [HadiProphets.opener]).
  static const String _listMarker = 'each with its sources';

  static bool isReply(String answer) =>
      answer.contains(_listMarker) || HadiProphets.isReply(answer);

  static final RegExp _cue = RegExp(
    r'\b(?:story|stories|tale|tales|khutbah|khutbahs|khutba|khutbas|sermon|'
    r'sermons|narrate|recount|qissa|qisas)\b',
  );
  static final RegExp _storyWord = RegExp(
    r'\b(?:story|stories|tale|tales|khutbah|khutbahs|khutba|khutbas|sermon|'
    r'sermons|qissa|qisas)\b',
  );
  static final RegExp _readCue =
      RegExp(r'\b(?:read me|tell me about|tell me of|narrate|recount)\b');
  static final RegExp _khutbahCue =
      RegExp(r'\b(?:khutbah|khutbahs|khutba|khutbas|sermon|sermons)\b');
  static final RegExp _listCue = RegExp(
    r'\b(?:list|what|which|show|how many|all)\b.*\b(?:khutbahs?|khutbas?|sermons?|stories|story shelves)\b|'
    r'\b(?:khutbahs?|khutbas?|sermons?|stories)\b.*\b(?:do you have|are there|available|in the app|in the library)\b',
  );
  // A ruling, a name for a child or a du'a that mentions a story word.
  static final RegExp _notAStory = RegExp(
    r'\b(?:halal|haram|allowed|permissible|permitted|ruling|fatwa|'
    r'can i|is it ok|name my|baby name|is it true that)\b',
  );

  static const Set<String> _stop = <String>{
    'a', 'an', 'the', 'of', 'and', 'in', 'on', 'for', 'to', 'me', 'my', 'us',
    'about', 'is', 'was', 'are', 'who', 'what', 'tell', 'read', 'story',
    'stories', 'tale', 'tales', 'khutbah', 'khutbahs', 'khutba', 'khutbas',
    'sermon', 'sermons', 'please', 'narrate', 'recount', 'give', 'want',
    'would', 'like', 'can', 'you', 'hadi', 'i', 'islam', 'islamic', 'muslim',
    'muslims', 'prophet', 'quran', 'another', 'one', 'some', 'any', 'with',
    'from', 'at', 'that', 'this', 'it', 'al', 'el', 'bin', 'bint', 'ibn',
    'do', 'have', 'there', 'your', 'our', 'be', 'by', 'as', 'when', 'how',
    'new', 'more', 'eid', 'friday', 'jumuah', 'jummah', 'next', 'good',
    'short', 'long', 'nice', 'first', 'pbuh', 'saw', 'ra', 'upon', 'peace',
    'time', 'times', 'kid', 'kids', 'child', 'children', 'little', 'bedtime',
    'bed', 'say', 'said', 'need', 'know',
  };

  static const Map<String, String> _fold = <String, String>{
    'ā': 'a', 'ī': 'i', 'ū': 'u', 'ḥ': 'h', 'ṣ': 's', 'ṭ': 't', 'ẓ': 'z',
    'ḍ': 'd', 'é': 'e', 'á': 'a', 'í': 'i', 'ú': 'u', 'ʿ': '', 'ʾ': '',
  };

  static String _norm(String s) {
    final StringBuffer b = StringBuffer();
    for (final int r in s.toLowerCase().runes) {
      final String ch = String.fromCharCode(r);
      b.write(_fold[ch] ?? ch);
    }
    return b
        .toString()
        .replaceAll(RegExp(r"['’‘`]"), '')
        .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
        .trim();
  }

  static Set<String> _tokens(String s) => <String>{
        for (final String t in _norm(s).split(' '))
          if (t.length >= 3 && !_stop.contains(t)) _stem(t),
      };

  static String _stem(String t) =>
      t.length > 4 && t.endsWith('s') ? t.substring(0, t.length - 1) : t;

  static List<Map<dynamic, dynamic>>? _library;

  /// Test hook: the stories to search instead of the bundled packs. Each map
  /// needs `id`, `title`, and ideally `collection`, `subtitle`, `chapters`.
  static void debugSetLibrary(List<Map<dynamic, dynamic>>? stories) =>
      _library = stories;

  static Future<List<Map<dynamic, dynamic>>> _load() async {
    if (_library != null) return _library!;
    final List<List<Map<dynamic, dynamic>>> perPack =
        await Future.wait(packs.map((String pack) async {
      try {
        final List<dynamic> list = await ContentSync.loadParsed<List<dynamic>>(
          'stories/$pack.json',
          (String raw) => json.decode(raw) as List<dynamic>,
        );
        return <Map<dynamic, dynamic>>[
          for (final dynamic s in list)
            if (s is Map && s['id'] is String) <dynamic, dynamic>{...s, '_pack': pack},
        ];
      } catch (_) {
        return <Map<dynamic, dynamic>>[];
      }
    }));
    final List<Map<dynamic, dynamic>> all = <Map<dynamic, dynamic>>[
      for (final List<Map<dynamic, dynamic>> p in perPack) ...p,
    ];
    if (all.isNotEmpty) _library = all;
    return all;
  }

  static String _packOf(Map<dynamic, dynamic> s) =>
      (s['_pack'] ?? s['collection'] ?? '') as String;

  /// True for a question that asks for a story or khutbah from the library.
  static bool asks(String question) {
    final String n = _norm(question);
    if (n.isEmpty || _notAStory.hasMatch(n)) return false;
    return _cue.hasMatch(n) || _readCue.hasMatch(n);
  }

  static int _hash(String s) => s.codeUnits.fold<int>(7, (int a, int b) => (a * 31 + b) & 0x7fffffff);

  static bool _same(String a, String b) => a == b;

  /// The reply, or null when the question is not a clear request for one of
  /// the library's stories or khutbahs.
  static Future<String?> reply(String question) async {
    if (!asks(question)) return null;
    final String n = _norm(question);
    final bool khutbah = _khutbahCue.hasMatch(n);
    final Set<String> q = _tokens(question);
    final List<Map<dynamic, dynamic>> all = await _load();
    if (all.isEmpty) return null;

    // "What khutbahs do you have?", "list all the stories".
    if (q.isEmpty && _listCue.hasMatch(n)) return _listReply(all, khutbah);

    final List<Map<dynamic, dynamic>> pool = <Map<dynamic, dynamic>>[
      for (final Map<dynamic, dynamic> s in all)
        if (khutbah ? _packOf(s) == 'khutbahs' : _packOf(s) != 'khutbahs') s,
    ];
    if (pool.isEmpty) return null;

    // "Give me a khutbah": one of them, the same one for the same words.
    if (q.isEmpty) {
      if (!khutbah) return null;
      return _compose(pool[_hash(n) % pool.length], const <String>[]);
    }

    final List<({Map<dynamic, dynamic> story, int score, int title, int tsize})>
        scored =
        <({Map<dynamic, dynamic> story, int score, int title, int tsize})>[];
    for (final Map<dynamic, dynamic> s in pool) {
      final Set<String> tt = _tokens((s['title'] ?? '') as String);
      final Set<String> ot = _tokens(<String>[
        (s['subtitle'] ?? '') as String,
        (s['kicker'] ?? '') as String,
        for (final dynamic c in (s['chapters'] as List<dynamic>? ?? const <dynamic>[]))
          if (c is Map) (c['heading'] ?? '') as String,
      ].join(' '));
      final int th = q.where(tt.contains).length;
      final int oh = q.where((String t) => !tt.contains(t) && ot.contains(t)).length;
      if (th == 0 && oh < 2) continue;
      scored.add((story: s, score: th * 3 + oh, title: th, tsize: tt.length));
    }
    if (scored.isEmpty) {
      return khutbah ? _listReply(all, true, asked: q) : null;
    }
    scored.sort((a, b) => b.score.compareTo(a.score));
    final best = scored.first;
    // Most of what was asked must be in the story, and part of it in its
    // title, or the question is about something else.
    bool confident = best.score >= 3 &&
        best.title >= 1 &&
        best.score * 2 >= q.length * 3 - 1;
    // "Tell me about X" with no story word is only a story when X is the
    // whole title (two words or more), so "tell me about Ramadan" keeps its
    // own answer.
    if (confident && !_storyWord.hasMatch(n)) {
      confident = best.tsize >= 2 && best.title == best.tsize;
    }
    if (!confident) {
      return khutbah ? _listReply(all, true, asked: q) : null;
    }
    final List<String> also = <String>[
      for (final s in scored.skip(1).take(2))
        if (s.score >= best.score - 1 &&
            !_same(s.story['id'] as String, best.story['id'] as String))
          (s.story['title'] ?? '') as String,
    ];
    return _compose(best.story, also);
  }

  static String _compose(Map<dynamic, dynamic> story, List<String> also) {
    final String id = story['id'] as String;
    final bool khutbah = _packOf(story) == 'khutbahs';
    String body = HadiProphets.compose(story);
    if (body.isEmpty) return '';
    final int go = body.lastIndexOf('\n[GO:');
    final String tail = go >= 0 ? body.substring(go) : '\n[GO:/stories/read?id=$id]';
    body = go >= 0 ? body.substring(0, go) : body;
    if (khutbah) {
      body = body.replaceFirst('Here is the story of ', 'Here is the khutbah ');
    }
    final String label = (story['sourceLabel'] ?? '') as String;
    final StringBuffer b = StringBuffer(body);
    if (label.isNotEmpty && kStoryLabels.contains(label)) {
      b.write('\nLabel: ${storyLabelDisplay(label)}.');
      if (isUnverifiedLabel(label)) b.write(' ${storyLabelMeaning(label)}');
    }
    if (also.isNotEmpty) {
      b.write('\n\nAlso in the library: ${also.join('; ')}.');
    }
    b.write(tail);
    return b.toString();
  }

  static String _listReply(
    List<Map<dynamic, dynamic>> all,
    bool khutbah, {
    Set<String> asked = const <String>{},
  }) {
    final StringBuffer b = StringBuffer();
    if (khutbah) {
      final List<String> titles = <String>[
        for (final Map<dynamic, dynamic> s in all)
          if (_packOf(s) == 'khutbahs') (s['title'] ?? '') as String,
      ];
      if (titles.isEmpty) return '';
      b.write(asked.isEmpty
          ? 'The library has ${titles.length} khutbahs, each with its '
              'sources. Ask me for one by name or topic, for example "a '
              'khutbah about patience": '
          : 'I did not find a khutbah on that exact topic. The library has '
              '${titles.length}, each with its sources: ');
      b.write(titles.join(' · '));
      b.write('.\n[GO:/stories]');
      return b.toString();
    }
    final Map<String, int> counts = <String, int>{};
    for (final Map<dynamic, dynamic> s in all) {
      counts[_packOf(s)] = (counts[_packOf(s)] ?? 0) + 1;
    }
    final List<String> shelves = <String>[
      for (final String p in packs)
        if ((counts[p] ?? 0) > 0) '${_shelfNames[p] ?? p} (${counts[p]})',
    ];
    b.write('The story library has ${all.length} stories and khutbahs, each '
        'with its sources: ${shelves.join(', ')}. Ask me for any one by name '
        'or topic, for example "tell me the story of the night journey", or '
        'open the stories shelf.\n[GO:/stories]');
    return b.toString();
  }
}
