import '../data/family_tree_provider.dart';

/// How firmly a link between two people on the map is known, taken from the
/// tree data and never decided by a screen.
enum LinkKind { established, interpretive, disputed, gap }

/// A folded row stands for generations the tradition names without listing
/// them ("…ten generations…"). It is a gap, not a person.
bool isFoldedRow(FamilyNode n) => n.id.endsWith('-line') || n.name.startsWith('…');

LinkKind _kindOfLabel(String label) {
  switch (label) {
    case 'Established':
      return LinkKind.established;
    case 'Disputed in the sources':
      return LinkKind.disputed;
    default:
      return LinkKind.interpretive;
  }
}

int _rank(LinkKind k) {
  switch (k) {
    case LinkKind.established:
      return 0;
    case LinkKind.interpretive:
      return 1;
    case LinkKind.disputed:
      return 2;
    case LinkKind.gap:
      return 3;
  }
}

/// The weakest kind among [ids]. A folded row anywhere makes it a gap.
LinkKind linkKindOf(FamilyTreeData data, Iterable<String> ids) {
  LinkKind worst = LinkKind.established;
  for (final String id in ids) {
    final FamilyNode? n = data.byId[id];
    if (n == null) continue;
    final LinkKind k = isFoldedRow(n) ? LinkKind.gap : _kindOfLabel(n.sourceLabel);
    if (_rank(k) > _rank(worst)) worst = k;
  }
  return worst;
}

/// Ids from [descendant] up to [ancestor] (both included), following parent
/// links, or null when [ancestor] is not above [descendant].
List<String>? chainUp(FamilyTreeData data, String descendant, String ancestor) {
  final Set<String> seen = <String>{};
  List<String>? walk(String id) {
    if (id == ancestor) return <String>[id];
    if (!seen.add(id)) return null;
    final FamilyNode? n = data.byId[id];
    if (n == null) return null;
    for (final String p in n.parents) {
      final List<String>? up = walk(p);
      if (up != null) return <String>[id, ...up];
    }
    return null;
  }

  return walk(descendant);
}

/// Ids from [ancestor] down to [descendant], both included; null if none.
List<String>? chainBetween(
  FamilyTreeData data,
  String ancestor,
  String descendant,
) {
  final List<String>? up = chainUp(data, descendant, ancestor);
  return up?.reversed.toList();
}

/// A walk from one person to another through the tree.
class FamilyPath {
  const FamilyPath(this.ids, {this.spouseHopAt});

  /// Every person on the way, first to last. Folded rows are included.
  final List<String> ids;

  /// Index in [ids] where the step to the next person is a marriage, if any.
  final int? spouseHopAt;
}

List<String> _ancestorsNearestFirst(FamilyTreeData data, String id) {
  final List<String> out = <String>[id];
  final Set<String> seen = <String>{id};
  for (int i = 0; i < out.length; i++) {
    final FamilyNode? n = data.byId[out[i]];
    if (n == null) continue;
    for (final String p in n.parents) {
      if (seen.add(p)) out.add(p);
    }
  }
  return out;
}

FamilyPath? _bloodPath(FamilyTreeData data, String from, String to) {
  if (data.byId[from] == null || data.byId[to] == null) return null;
  if (from == to) return FamilyPath(<String>[from]);
  final List<String> mine = _ancestorsNearestFirst(data, from);
  final Set<String> theirs = _ancestorsNearestFirst(data, to).toSet();
  for (final String common in mine) {
    if (!theirs.contains(common)) continue;
    final List<String> up = chainUp(data, from, common)!;
    final List<String> down = chainBetween(data, common, to)!;
    return FamilyPath(<String>[...up, ...down.skip(1)]);
  }
  return null;
}

/// The way from [fromId] to the Prophet Muhammad (peace be upon him): up to
/// the nearest shared ancestor, then down. A person the sources only link by
/// marriage gets one marriage step. Null means the sources give no connection
/// in this tree (for example the prophets who are not placed in a line).
FamilyPath? pathToMuhammad(FamilyTreeData data, String fromId) {
  const String target = 'muhammad';
  final FamilyNode? start = data.byId[fromId];
  if (start == null || data.byId[target] == null) return null;
  final FamilyPath? direct = _bloodPath(data, fromId, target);
  if (direct != null) return direct;
  for (final String s in start.spouses) {
    final FamilyPath? viaSpouse = _bloodPath(data, s, target);
    if (viaSpouse != null) {
      return FamilyPath(<String>[fromId, ...viaSpouse.ids], spouseHopAt: 0);
    }
  }
  return null;
}

/// Letters only, lower case, Arabic marks removed, for matching names.
String normaliseName(String raw) {
  final String lower = raw.toLowerCase();
  final StringBuffer b = StringBuffer();
  for (final int c in lower.runes) {
    final bool mark = (c >= 0x064B && c <= 0x065F) || c == 0x0670 || c == 0x0640;
    if (mark || c == 0xFDFA) continue;
    final bool alnum = (c >= 0x30 && c <= 0x39) ||
        (c >= 0x61 && c <= 0x7A) ||
        (c >= 0x0600 && c <= 0x06FF);
    if (alnum) b.writeCharCode(c);
  }
  return b.toString();
}

/// People in the tree whose English name, familiar name or Arabic name
/// matches [query]. Only real nodes: folded rows are never results.
List<FamilyNode> searchTree(FamilyTreeData data, String query) {
  final String q = normaliseName(query);
  if (q.isEmpty) return const <FamilyNode>[];
  bool hit(String? s) => s != null && normaliseName(s).contains(q);
  final List<FamilyNode> out = <FamilyNode>[];
  for (final FamilyNode n in data.nodes) {
    if (isFoldedRow(n)) continue;
    bool found = hit(n.name) || hit(n.nameAr) || n.knownAs.any(hit);
    for (final FamilyMember m in n.members) {
      if (hit(m.name) || hit(m.nameAr) || m.knownAs.any(hit)) found = true;
    }
    if (found) out.add(n);
  }
  return out;
}

/// A person the map can focus on: a whole node, or one of the people who share
/// a node ("Harun" on the Musa & Harun card).
class FocusTarget {
  const FocusTarget(this.node, [this.member]);
  final FamilyNode node;
  final FamilyMember? member;

  /// The name to show for this person.
  String get name => member?.name ?? node.name;

  /// The Arabic name to show, when the sources give one.
  String? get nameAr => member?.nameAr ?? (node.members.isEmpty ? node.nameAr : null);
}

/// Resolves the `focus` value of `/family-tree?focus=<id>`: a node id
/// ("yusuf", "musa-harun") or the id form of a person who shares a node
/// ("harun", "musa"). Null when nothing in the tree matches, so the caller
/// shows the ordinary map.
FocusTarget? resolveFocus(FamilyTreeData data, String? raw) {
  if (raw == null) return null;
  final String id = raw.trim().toLowerCase();
  if (id.isEmpty) return null;
  final FamilyNode? exact = data.byId[id];
  if (exact != null) return isFoldedRow(exact) ? null : FocusTarget(exact);
  final String q = normaliseName(id);
  for (final FamilyNode n in data.nodes) {
    if (isFoldedRow(n)) continue;
    for (final FamilyMember m in n.members) {
      if (normaliseName(m.name) == q) return FocusTarget(n, m);
    }
  }
  return null;
}

/// Like [searchTree], but a person who shares a node is a result of their own
/// ("Harun" finds Harun, not only the Musa & Harun card).
List<FocusTarget> searchTargets(FamilyTreeData data, String query) {
  final String q = normaliseName(query);
  if (q.isEmpty) return const <FocusTarget>[];
  bool hit(String? s) => s != null && normaliseName(s).contains(q);
  final List<FocusTarget> out = <FocusTarget>[];
  for (final FamilyNode n in data.nodes) {
    if (isFoldedRow(n)) continue;
    final List<FamilyMember> hits = <FamilyMember>[
      for (final FamilyMember m in n.members)
        if (hit(m.name) || hit(m.nameAr) || m.knownAs.any(hit)) m,
    ];
    if (hits.isNotEmpty) {
      for (final FamilyMember m in hits) {
        out.add(FocusTarget(n, m));
      }
    } else if (hit(n.name) || hit(n.nameAr) || n.knownAs.any(hit)) {
      out.add(FocusTarget(n));
    }
  }
  return out;
}
