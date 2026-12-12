import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/features/family/data/family_tree_provider.dart';
import 'package:ar_rayaan/features/family/domain/family_paths.dart';
import 'package:flutter_test/flutter_test.dart';

FamilyTreeData _load() {
  final Map<String, dynamic> j =
      json.decode(File('assets/family/tree.json').readAsStringSync())
          as Map<String, dynamic>;
  final Map<String, dynamic> meta = j['meta'] as Map<String, dynamic>;
  return FamilyTreeData(
    title: meta['title'] as String,
    note: meta['note'] as String,
    sources: (meta['sources'] as List<dynamic>).cast<String>(),
    nodes: (j['nodes'] as List<dynamic>)
        .map((dynamic e) => FamilyNode.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}

void main() {
  final FamilyTreeData data = _load();

  group('chains', () {
    test('Adam down to Nuh passes the folded generations', () {
      final List<String> c = chainBetween(data, 'adam', 'nuh')!;
      expect(c.first, 'adam');
      expect(c.last, 'nuh');
      expect(c, contains('nuh-line'));
    });

    test('no chain between unrelated people', () {
      expect(chainBetween(data, 'ismail', 'yusuf'), isNull);
    });
  });

  group('link kinds', () {
    test('Ibrahim to Ishaq is established', () {
      expect(linkKindOf(data, <String>['ibrahim', 'ishaq']), LinkKind.established);
    });
    test('a folded row makes a gap', () {
      expect(
        linkKindOf(data, chainBetween(data, 'adam', 'nuh')!),
        LinkKind.gap,
      );
    });
    test('an interpretive person weakens the link', () {
      expect(linkKindOf(data, <String>['ibrahim', 'hajar']), LinkKind.interpretive);
    });
    test('folded rows are detected', () {
      expect(isFoldedRow(data.byId['nuh-line']!), isTrue);
      expect(isFoldedRow(data.byId['maadd']!), isTrue);
      expect(isFoldedRow(data.byId['nuh']!), isFalse);
    });
  });

  group('path to Muhammad', () {
    test('Muhammad is a path of one', () {
      expect(pathToMuhammad(data, 'muhammad')!.ids, <String>['muhammad']);
    });

    test('Ibrahim goes down the Ismail line', () {
      final List<String> ids = pathToMuhammad(data, 'ibrahim')!.ids;
      expect(ids.first, 'ibrahim');
      expect(ids[1], 'ismail');
      expect(ids.last, 'muhammad');
      expect(ids, contains('adnan'));
    });

    test('Yusuf goes up to Ibrahim, then down', () {
      final List<String> ids = pathToMuhammad(data, 'yusuf')!.ids;
      expect(ids.sublist(0, 4), <String>['yusuf', 'yaqub', 'ishaq', 'ibrahim']);
      expect(ids.last, 'muhammad');
      expect(ids.contains('ismail'), isTrue);
    });

    test('Adam goes down the whole line', () {
      final List<String> ids = pathToMuhammad(data, 'adam')!.ids;
      expect(ids.first, 'adam');
      expect(ids.last, 'muhammad');
      expect(ids, contains('ibrahim'));
    });

    test('Khadijah is one marriage step away', () {
      final FamilyPath p = pathToMuhammad(data, 'khadijah')!;
      expect(p.ids, <String>['khadijah', 'muhammad']);
      expect(p.spouseHopAt, 0);
    });

    test('Fatima is his daughter', () {
      expect(pathToMuhammad(data, 'fatima')!.ids, <String>['fatima', 'muhammad']);
    });

    test('unplaced prophets have no connection in the sources', () {
      for (final FamilyNode n in data.nodes.where((FamilyNode n) => n.isUnplaced)) {
        expect(pathToMuhammad(data, n.id), isNull, reason: n.id);
      }
    });

    test('every placed node either reaches Muhammad or is honestly null', () {
      for (final FamilyNode n in data.nodes) {
        final FamilyPath? p = pathToMuhammad(data, n.id);
        if (p != null) {
          expect(p.ids.last, 'muhammad', reason: n.id);
          expect(p.ids.first, n.id, reason: n.id);
        }
      }
    });
  });

  group('search', () {
    List<String> ids(String q) =>
        searchTree(data, q).map((FamilyNode n) => n.id).toList();

    test('finds by English, familiar and Arabic name', () {
      expect(ids('yusuf'), contains('yusuf'));
      expect(ids('Joseph'), contains('yusuf'));
      expect(ids('Jacob'), <String>['yaqub']);
      final String ar = data.byId['yusuf']!.nameAr!;
      expect(ids(ar), contains('yusuf'));
    });

    test('Harun is found, on the Musa and Harun card', () {
      expect(ids('harun'), <String>['musa-harun']);
      expect(ids('Aaron'), <String>['musa-harun']);
    });

    test('folded rows and made-up groups are never results', () {
      expect(ids('generations'), isEmpty);
      expect(ids('brothers'), isEmpty);
    });

    test('empty query gives nothing', () {
      expect(ids('  '), isEmpty);
    });
  });

  group('focus and member search', () {
    test('a node id resolves to that node', () {
      expect(resolveFocus(data, 'yusuf')!.node.id, 'yusuf');
      expect(resolveFocus(data, 'yusuf')!.member, isNull);
      expect(resolveFocus(data, 'musa-harun')!.node.id, 'musa-harun');
    });
    test('harun and musa resolve to a member of the shared card', () {
      final FocusTarget h = resolveFocus(data, ' Harun ')!;
      expect(h.node.id, 'musa-harun');
      expect(h.member!.name, 'Harun');
      expect(h.name, 'Harun');
      expect(h.nameAr, isNotNull);
      expect(resolveFocus(data, 'musa')!.member!.name, 'Musa');
    });
    test('unknown, empty, null and folded ids resolve to nothing', () {
      expect(resolveFocus(data, 'nobody-here'), isNull);
      expect(resolveFocus(data, ''), isNull);
      expect(resolveFocus(data, null), isNull);
      expect(resolveFocus(data, 'nuh-line'), isNull);
    });
    test('searching Harun gives Harun, not only the combined card', () {
      final List<FocusTarget> r = searchTargets(data, 'harun');
      expect(r, hasLength(1));
      expect(r.single.member!.name, 'Harun');
      final List<FocusTarget> ar = searchTargets(data, 'هارون');
      expect(ar.single.member!.name, 'Harun');
    });
    test('the combined name still finds the combined card', () {
      final List<FocusTarget> r = searchTargets(data, 'Musa & Harun');
      expect(r.single.member, isNull);
      expect(r.single.node.id, 'musa-harun');
    });
    test('an ordinary name finds one plain target', () {
      final List<FocusTarget> r = searchTargets(data, 'Joseph');
      expect(r.single.node.id, 'yusuf');
    });
  });
}
