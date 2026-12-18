/// Reads what a typed search means on the Masajid / Halal Food screens, so
/// "halal food near me" or "mosques in Oakville" work the way they read.
library;

class FinderIntent {
  const FinderIntent({this.tab, this.useCurrent = false, this.query = ''});

  /// 0 masajid, 1 halal food, or null to stay on the current tab.
  final int? tab;

  /// The person asked for "near me" with nothing else to look up.
  final bool useCurrent;

  /// What is left to look up: a city or a place name. Empty when
  /// [useCurrent].
  final String query;
}

final RegExp _nearMe = RegExp(
    r'\b(near me|nearby|near by|around me|close to me|closest|nearest|in my area|around here|near here|close by)\b');
final RegExp _food = RegExp(
    r'\b(halal|food|foods|restaurant|restaurants|eat|eats|eating|cafe|cafes|dining|dinner|lunch|breakfast|takeout|take-out)\b');
final RegExp _mosque = RegExp(
    r"\b(masjid|masjids|masajid|mosque|mosques|musalla|jummah|jumuah|jumu'ah)\b");
final RegExp _filler = RegExp(
    r'\b(find|show|search|looking|look|for|me|a|an|the|some|any|best|good|where|is|are|can|i|to|get|please|what|whats|place|places|in|at|around)\b');

FinderIntent parseFinderIntent(String raw) {
  String q = raw.toLowerCase().replaceAll(RegExp(r"[^a-z0-9\s'\-]"), ' ');
  final bool near = _nearMe.hasMatch(q);
  final bool food = _food.hasMatch(q);
  final bool mosque = _mosque.hasMatch(q);
  final int? tab = mosque && !food ? 0 : (food && !mosque ? 1 : null);
  if (!near && tab == null) return FinderIntent(query: raw.trim());

  // "… in <place>": keep the place words as they were typed.
  String? place;
  final RegExpMatch? inM = RegExp(r'\b(?:in|at|around|near)\s+(.+)$').firstMatch(q);
  if (inM != null) {
    String p = inM.group(1)!;
    p = p.replaceAll(_nearMe, ' ');
    p = p.replaceAll(RegExp(r'\s+'), ' ').trim();
    if (p.isNotEmpty && p != 'me' && p != 'here') place = p;
  }
  if (place != null) {
    return FinderIntent(tab: tab, query: place);
  }
  q = q
      .replaceAll(_nearMe, ' ')
      .replaceAll(_food, ' ')
      .replaceAll(_mosque, ' ')
      .replaceAll(_filler, ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  if (q.isEmpty) return FinderIntent(tab: tab, useCurrent: true);
  return FinderIntent(tab: tab, query: q);
}
