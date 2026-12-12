import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../app/core/content/content_sync.dart';

class FamilyNode {
  final String id;
  final String name;

  /// The name in Arabic, for people the sources name; null for folded rows
  /// and groups.
  final String? nameAr;

  /// Other names in common English use (Joseph, Jacob, Moses...). Search only.
  final List<String> knownAs;

  /// For a card that stands for more than one person ("Musa & Harun"): each
  /// of them, so each can be found and shown by name.
  final List<FamilyMember> members;
  final String era;
  final List<String> parents;
  final List<String> spouses;
  final List<String> children;
  final String river;
  final String sourceLabel;
  final String description;
  final List<String> sources;
  final String? story;

  /// How we know the link to the parent(s): the basis of the lineage itself,
  /// which can be weaker than the person (a prophet named in the Qur'an may
  /// have a parent known only from tradition).
  final String? lineageNote;

  /// 'placed' (default) or 'unplaced': a person the sources name but do not
  /// place in this line. Unplaced people have no parents or children here;
  /// they are listed in their own section instead of being guessed into a
  /// family.
  final String placement;

  /// Non-lineage links ("guardian of Maryam", "cousin of Isa"), each with the
  /// id it points at and the plain label to print.
  final List<FamilyRelation> relations;

  bool get isUnplaced => placement == 'unplaced';

  const FamilyNode({
    required this.id,
    required this.name,
    required this.era,
    required this.parents,
    required this.spouses,
    required this.children,
    required this.river,
    required this.sourceLabel,
    required this.description,
    required this.sources,
    this.nameAr,
    this.knownAs = const <String>[],
    this.members = const <FamilyMember>[],
    this.story,
    this.lineageNote,
    this.placement = 'placed',
    this.relations = const <FamilyRelation>[],
  });

  factory FamilyNode.fromJson(Map<String, dynamic> j) => FamilyNode(
        id: j['id'] as String,
        name: j['name'] as String,
        nameAr: j['nameAr'] as String?,
        knownAs: (j['knownAs'] as List<dynamic>? ?? const <dynamic>[])
            .cast<String>(),
        members: (j['members'] as List<dynamic>? ?? const <dynamic>[])
            .map((dynamic e) => FamilyMember.fromJson(e as Map<String, dynamic>))
            .toList(),
        era: j['era'] as String,
        parents: (j['parents'] as List<dynamic>? ?? const []).cast<String>(),
        spouses: (j['spouses'] as List<dynamic>? ?? const []).cast<String>(),
        children: (j['children'] as List<dynamic>? ?? const []).cast<String>(),
        river: j['river'] as String,
        sourceLabel: j['sourceLabel'] as String,
        description: j['description'] as String,
        sources: (j['sources'] as List<dynamic>).cast<String>(),
        story: j['story'] as String?,
        lineageNote: j['lineageNote'] as String?,
        placement: (j['placement'] as String?) ?? 'placed',
        relations: (j['relations'] as List<dynamic>? ?? const <dynamic>[])
            .map((dynamic e) =>
                FamilyRelation.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

/// One person on a card that stands for several.
class FamilyMember {
  final String name;
  final String? nameAr;
  final List<String> knownAs;
  const FamilyMember({required this.name, this.nameAr, this.knownAs = const <String>[]});

  factory FamilyMember.fromJson(Map<String, dynamic> j) => FamilyMember(
        name: j['name'] as String,
        nameAr: j['nameAr'] as String?,
        knownAs: (j['knownAs'] as List<dynamic>? ?? const <dynamic>[]).cast<String>(),
      );
}

/// A link that is not parent/child/spouse: guardian, cousin, uncle...
class FamilyRelation {
  final String id;
  final String label;
  const FamilyRelation({required this.id, required this.label});

  factory FamilyRelation.fromJson(Map<String, dynamic> j) => FamilyRelation(
        id: j['id'] as String,
        label: j['label'] as String,
      );
}

class FamilyTreeData {
  final String title;
  final String note;
  final List<String> sources;
  final List<FamilyNode> nodes;
  final Map<String, FamilyNode> byId;

  /// Printed above the tree when present: where the lineage is uncertain.
  final String? lineageWarning;

  /// Printed above the section of people the sources do not place.
  final String? unplacedNote;

  FamilyTreeData({
    required this.title,
    required this.note,
    required this.sources,
    required this.nodes,
    this.lineageWarning,
    this.unplacedNote,
  }) : byId = {for (final n in nodes) n.id: n};
}

final familyTreeProvider = FutureProvider<FamilyTreeData>((ref) {
  return ContentSync.loadParsed<FamilyTreeData>('family/tree.json', (raw) {
    final j = json.decode(raw) as Map<String, dynamic>;
    final meta = j['meta'] as Map<String, dynamic>;
    return FamilyTreeData(
      title: meta['title'] as String,
      note: meta['note'] as String,
      sources: (meta['sources'] as List<dynamic>).cast<String>(),
      lineageWarning: meta['lineageWarning'] as String?,
      unplacedNote: meta['unplacedNote'] as String?,
      nodes: (j['nodes'] as List<dynamic>)
          .map((e) => FamilyNode.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  });
});
