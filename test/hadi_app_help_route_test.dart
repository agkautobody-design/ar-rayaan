import 'dart:convert';
import 'dart:io';

import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';
import 'package:ar_rayaan/features/support/domain/support_pack.dart';
import 'package:flutter_test/flutter_test.dart';

/// "Show me the prophets family tree" got a sentence about the tree and no
/// way to open it. App-help answers now carry a button to the screen they
/// describe.
SupportSnippet help(List<String> tags, {String kind = 'app-help'}) =>
    SupportSnippet(
      id: 'x',
      pack: 'app_help',
      kind: kind,
      text: const <String, String>{'en': 'x'},
      tags: tags,
    );

void main() {
  test('every screen an app-help answer can open is one Hādi may open', () {
    for (final MapEntry<String, String> e in kHadiAppHelpRoutes.entries) {
      expect(kHadiNavWhitelist, contains(e.value), reason: e.key);
    }
  });

  test('the family-tree answer opens the family tree', () {
    expect(hadiAppHelpRoute(help(<String>['app-help', 'family-tree'])),
        '/family-tree');
  });

  test('only app-help answers get a button, and unknown tags get none', () {
    expect(hadiAppHelpRoute(help(<String>['family-tree'], kind: 'howto')),
        isNull);
    expect(hadiAppHelpRoute(help(<String>['app-help', 'status'])), isNull);
  });

  test('the shipped pack: the tree answer maps, and no tag maps off the list',
      () {
    final Map<String, dynamic> pack = json.decode(
            File('assets/support/packs/app_help.json').readAsStringSync())
        as Map<String, dynamic>;
    final List<dynamic> snippets = pack['snippets'] as List<dynamic>;
    final Map<String, dynamic> tree = snippets.cast<Map<String, dynamic>>()
        .firstWhere((Map<String, dynamic> s) => s['id'] == 'app_help.tree.001');
    final List<String> tags = (tree['tags'] as List<dynamic>).cast<String>();
    expect(tags.any(kHadiAppHelpRoutes.containsKey), isTrue);
  });
}
