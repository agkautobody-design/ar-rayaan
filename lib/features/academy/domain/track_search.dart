/// Forgiving search for the Player.
///
/// People type names the way they hear them ("Junaid Jamshaid"), while the
/// catalogue spells them one way ("Junaid Jamshed"). A plain "contains" check
/// found nothing, so the search felt dead. This matches word by word, ignores
/// filler such as "naats by", accepts a small spelling slip, and also builds
/// the YouTube / Spotify search addresses used when the catalogue has no match.
library;

const Set<String> _filler = <String>{
  'naat', 'naats', 'naate', 'nat', 'nats', 'nasheed', 'nasheeds', 'nashid',
  'by', 'of', 'the', 'a', 'an', 'find', 'play', 'search', 'songs',
  'song', 'me', 'some', 'for', 'from', 'please', 'show', 'sharif', 'kalam',
};

const Map<String, String> _fold = <String, String>{
  'ā': 'a', 'ī': 'i', 'ū': 'u', 'ḥ': 'h', 'ṣ': 's', 'ḍ': 'd', 'ṭ': 't',
  'ẓ': 'z', 'ʿ': '', 'ʾ': '', '’': '', "'": '', 'é': 'e', 'è': 'e',
  'ñ': 'n', 'ö': 'o', 'ü': 'u',
};

/// Lower-case, accents folded, letters and digits only, one space between words.
String normaliseForSearch(String s) {
  final StringBuffer b = StringBuffer();
  for (final int rune in s.toLowerCase().runes) {
    final String ch = String.fromCharCode(rune);
    final String f = _fold[ch] ?? ch;
    for (final int c in f.runes) {
      final bool ok = (c >= 0x61 && c <= 0x7a) || (c >= 0x30 && c <= 0x39);
      b.write(ok ? String.fromCharCode(c) : ' ');
    }
  }
  return b.toString().trim().replaceAll(RegExp(r'\s+'), ' ');
}

/// The words that actually say what to look for. Falls back to every word when
/// the person typed only filler ("naats").
List<String> searchWords(String query) {
  final List<String> all = normaliseForSearch(query)
      .split(' ')
      .where((String w) => w.isNotEmpty)
      .toList();
  final List<String> kept =
      all.where((String w) => !_filler.contains(w)).toList();
  return kept.isEmpty ? all : kept;
}

int _distance(String a, String b) {
  if (a == b) return 0;
  if (a.isEmpty) return b.length;
  if (b.isEmpty) return a.length;
  List<int> prev = List<int>.generate(b.length + 1, (int i) => i);
  for (int i = 1; i <= a.length; i++) {
    final List<int> cur = List<int>.filled(b.length + 1, 0);
    cur[0] = i;
    for (int j = 1; j <= b.length; j++) {
      final int cost = a.codeUnitAt(i - 1) == b.codeUnitAt(j - 1) ? 0 : 1;
      final int best = <int>[prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + cost]
          .reduce((int x, int y) => x < y ? x : y);
      cur[j] = best;
    }
    prev = cur;
  }
  return prev[b.length];
}

/// How a name sounds, not how it was typed. Roman-Urdu and Arabic names are
/// spelled many ways (tajdar / tajdaar, rehmat / rahmat, muhammad / mohammed,
/// junaid / junaed), mostly in the vowels and in a few letter pairs. This keeps
/// the consonants, folds the pairs that sound alike, and drops vowels, h and
/// doubled letters, so those spellings meet at one key.
String phoneticKey(String word) {
  String s = normaliseForSearch(word).replaceAll(' ', '');
  for (final List<String> p in const <List<String>>[
    <String>['kh', 'k'],
    <String>['gh', 'g'],
    <String>['ph', 'f'],
    <String>['sh', 's'],
    <String>['th', 't'],
    <String>['dh', 'd'],
  ]) {
    s = s.replaceAll(p[0], p[1]);
  }
  s = s.replaceAll('q', 'k').replaceAll('w', 'v');
  final StringBuffer b = StringBuffer();
  String last = '';
  for (final int r in s.runes) {
    final String c = String.fromCharCode(r);
    if ('aeiouyh'.contains(c) || c == last) continue;
    b.write(c);
    last = c;
  }
  return b.toString();
}

bool _wordMatches(String want, String have) {
  if (have.contains(want)) return true;
  if (want.length >= 4 && have.length >= 4) {
    final String k = phoneticKey(want);
    if (k.length >= 3 && k == phoneticKey(have)) return true;
  }
  if (want.length >= 3 && have.startsWith(want.substring(0, 3)) &&
      want.length <= have.length + 1 && _distance(want, have) <= 1) {
    return true;
  }
  if (want.length < 5) return false;
  final int slack = want.length >= 7 ? 2 : 1;
  return _distance(want, have) <= slack;
}

/// True when every searched word is found (or nearly found) in [fields].
bool trackMatchesQuery(String query, Iterable<String?> fields) {
  final List<String> want = searchWords(query);
  if (want.isEmpty) return true;
  final List<String> haystack = normaliseForSearch(
          fields.whereType<String>().join(' '))
      .split(' ')
      .where((String w) => w.isNotEmpty)
      .toList();
  return want.every((String w) => haystack.any((String h) => _wordMatches(w, h)));
}

/// The cleaned text sent to YouTube / Spotify. Never longer than 80 characters.
String outsideSearchText(String query) {
  final String words = searchWords(query).join(' ');
  final String t = words.isEmpty ? query.trim() : words;
  return t.length <= 80 ? t : t.substring(0, 80);
}

/// Fixed hosts only; the typed text goes in as data, never as an address.
Uri youtubeSearchUri(String query) => Uri.https('www.youtube.com', '/results',
    <String, String>{'search_query': '${outsideSearchText(query)} naat'});

Uri spotifySearchUri(String query) => Uri(
    scheme: 'https',
    host: 'open.spotify.com',
    pathSegments: <String>['search', outsideSearchText(query)]);
