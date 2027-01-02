import 'dart:io';

import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';
import 'package:ar_rayaan/features/hadi/data/hadi_screens.dart';
import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final String router = File('lib/app/router.dart').readAsStringSync();
  final Set<String> routerPaths = <String>{
    for (final RegExpMatch m
        in RegExp(r"'(/[a-z0-9\-/:_]*)'").allMatches(router))
      m.group(1)!,
  };

  test('the route list, names and screens agree', () {
    final Set<String> fromList = <String>{
      for (final HadiScreen s in kHadiScreens) s.route,
    };
    expect(fromList.length, kHadiScreens.length, reason: 'duplicate route');
    expect(fromList, kHadiScreenRoutes);
    expect(kHadiScreenNames.keys.toSet(), kHadiScreenRoutes);
    for (final HadiScreen s in kHadiScreens) {
      expect(kHadiScreenNames[s.route], s.name, reason: s.route);
    }
  });

  test('every screen is a real route, allowed and named', () {
    for (final HadiScreen s in kHadiScreens) {
      expect(routerPaths.contains(s.route), isTrue, reason: s.route);
      expect(HadiTokens.isAllowed(s.route), isTrue, reason: s.route);
      expect(HadiTokens.labelFor(s.route), startsWith('Open '));
      expect(HadiTokens.labelFor(s.route), isNot('Open this screen'),
          reason: s.route);
    }
  });

  test('no alias belongs to two screens', () {
    final Map<String, String> seen = <String, String>{};
    for (final HadiScreen s in kHadiScreens) {
      for (final String a in s.aliases) {
        expect(seen.containsKey(a), isFalse,
            reason: '$a: ${seen[a]} and ${s.route}');
        seen[a] = s.route;
      }
    }
  });

  test('a screen is found by name after a request to go there', () {
    expect(HadiScreens.find('open the maze')?.route, '/games/maze');
    expect(HadiScreens.find('Take me to my playlists')?.route,
        '/player/playlists');
    expect(HadiScreens.find('where is the feedback form')?.route, '/feedback');
    expect(HadiScreens.find('play sudoku')?.route, '/games/sudoku');
    expect(HadiScreens.find('show me the Library screen')?.route, '/library');
    expect(HadiScreens.find('please open connect 4')?.route,
        '/games/connect4');
  });

  test('a question that only mentions a word does not move', () {
    expect(HadiScreens.find('is a maze haram'), isNull);
    expect(HadiScreens.find('what is a library'), isNull);
    expect(HadiScreens.find('sudoku'), isNull);
    expect(HadiScreens.find('show me how to pray'), isNull);
    expect(HadiScreens.find('how do i open a bank account'), isNull);
  });

  test('the provider answers with the screen button', () async {
    final String a =
        await const OfflineHadiProvider().ask('open the jigsaw', const []);
    expect(a, contains('[GO:/games/jigsaw]'));
  });
}
