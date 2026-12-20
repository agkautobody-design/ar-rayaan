/// Hādi's answer to "find me this naat": it opens the Player with the search
/// filled in, instead of treating the title as a question.
///
/// "Tajdar-e-Haram" contains the word haram, which used to send it down the
/// ruling path ("I do not have a verified answer on whether that specific
/// thing is permitted"). A person asking for a naat by name, or by singer,
/// is asking for a track, and the Player already knows how to find it.
library;

import '../../academy/data/player_catalog_pack.dart';
import '../../academy/data/player_verified_pack.dart';
import '../../academy/domain/player.dart';
import '../../academy/domain/track_search.dart';

abstract final class HadiNaat {
  /// Words that say "this is about a recording".
  static final RegExp _recordingWord = RegExp(
    r'\b(?:naat|naats|naate|naat\s*sharif|nat|nats|nasheed|nasheeds|nashid|'
    r'nashids|kalam|qawwali)\b',
  );

  /// Words that say "find, play, open" (the person wants it, not a ruling).
  static final RegExp _wantWord = RegExp(
    r'\b(?:find|play|open|search|listen|put\s+on|show|want|need|looking\s+for|'
    r'look\s+for|get|sing)\b',
  );

  /// A question about whether something is allowed is never a track lookup.
  static final RegExp _rulingShape = RegExp(
    r'\b(?:is|are|can|may|does|do|should|why|what|who|when|how|permissible|'
    r'allowed|halal|forbidden|ruling|fatwa|sin|sinful)\b',
  );

  static const Set<String> _small = <String>{
    'e', 'o', 'a', 'ya', 'ye', 'wa', 'al', 'ul', 'un', 'the', 'of', 'by',
    'is', 'in', 'to', 'for',
  };

  /// The search text for a request, or null when it is not one.
  ///
  /// [tracks] are the catalogue. A request counts when it names a recording
  /// word, or when nearly every significant word of it is in one track's
  /// title and artist (so a bare title such as "Tajdar e Haram", or a slip
  /// such as "Tajdad e haram", still finds it).
  static String? queryFor(String question, List<Track> tracks) {
    final String n = normaliseForSearch(question);
    if (n.isEmpty || n.split(' ').length > 12) return null;
    final bool recording = _recordingWord.hasMatch(n);
    if (recording ||
        (_wantWord.hasMatch(n) && _matchingTracks(n, tracks).isNotEmpty)) {
      final List<String> words = searchWords(question)
          .where((String w) => !_wantFiller.contains(w))
          .toList();
      if (words.isEmpty) return recording ? '' : null;
      final String typed = words.join(' ');
      // A title match is searched by its correct spelling; a singer's name
      // stays as typed.
      Track? byTitle;
      for (final Track t in _matchingTracks(typed, tracks)) {
        if (trackMatchesQuery(typed, <String?>[t.title])) {
          byTitle = t;
          break;
        }
      }
      return _clip(byTitle == null ? typed : normaliseForSearch(byTitle.title));
    }
    // A bare title: no question words, and a track whose title it matches.
    if (_rulingShape.hasMatch(n)) return null;
    final List<Track> hits = _matchingTracks(n, tracks);
    if (hits.isEmpty) return null;
    return _clip(normaliseForSearch(hits.first.title));
  }

  static const Set<String> _wantFiller = <String>{
    'find', 'play', 'open', 'search', 'listen', 'put', 'on', 'show', 'want',
    'need', 'looking', 'look', 'get', 'sing', 'to', 'i', 'can', 'you',
    'please', 'hadi', 'me', 'my', 'this', 'that', 'it', 'where', 'how', 'what',
    'do', 'does', 'is', 'are', 'there', 'any', 'some', 'good', 'best', 'new',
    'at', 'have', 'in', 'app', 'here', 'hear', 'watch', 'listen', 'a', 'the',
    'for', 'of', 'by', 'with', 'and', 'ar', 'rayaan', 'arrayaan', 'player',
  };

  static String _clip(String s) {
    final String t = s.trim().replaceAll(' ', '-');
    return t.length <= 60 ? t : t.substring(0, 60);
  }

  /// Tracks whose title (and artist) hold every significant word of [text]
  /// and at least two such words.
  static List<Track> _matchingTracks(String text, List<Track> tracks) {
    final List<String> sig = searchWords(text)
        .where((String w) => w.length >= 3 && !_small.contains(w))
        .toList();
    if (sig.length < 2) return const <Track>[];
    return <Track>[
      for (final Track t in tracks)
        if (trackMatchesQuery(sig.join(' '), <String?>[t.title, t.artist, t.poet]))
          t,
    ];
  }

  static List<Track>? _cache;

  static Future<List<Track>> catalogue() async {
    final List<Track>? c = _cache;
    if (c != null) return c;
    final List<Track> all = <Track>[];
    try {
      final Catalog? base = await PlayerCatalogPack.load();
      if (base != null) all.addAll(base.tracks);
    } catch (_) {}
    try {
      all.addAll(await PlayerVerifiedPack.load());
    } catch (_) {}
    return _cache = all;
  }

  /// The reply (with its [GO:] button) for [question], or null.
  static Future<String?> replyFor(String question) async {
    final List<Track> tracks = await catalogue();
    return replyWith(question, tracks);
  }

  static String? replyWith(String question, List<Track> tracks) {
    final String? q = queryFor(question, tracks);
    if (q == null) return null;
    final List<Track> hits = q.isEmpty
        ? const <Track>[]
        : _matchingTracks(q.replaceAll('-', ' '), tracks);
    final Set<String> singers = <String>{
      for (final Track t in hits) t.artist,
    };
    final String route = q.isEmpty ? '/player' : '/player?q=$q';
    if (hits.isNotEmpty) {
      final String versions = hits.length == 1
          ? 'one version'
          : '${hits.length} versions';
      final String by = singers.length > 4
          ? ''
          : ' by ${_join(singers.toList())}';
      return 'Opening it in the Player: I found $versions$by. The Player '
          'also lines up YouTube and Spotify if you want other singers.\n'
          '[GO:$route]';
    }
    return 'Opening the Player with your search filled in. It lists matches '
        'in the app and lines up YouTube and Spotify for the rest.\n'
        '[GO:$route]';
  }

  static String _join(List<String> items) {
    if (items.length <= 1) return items.join();
    return '${items.sublist(0, items.length - 1).join(', ')} and ${items.last}';
  }
}
