import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:ar_rayaan/features/games/data/game_invite.dart';

void main() {
  group('GameInvite', () {
    test('link opens the table for a guest', () {
      expect(
        GameInvite.link(InviteGame.ludo, 'ABC234'),
        'https://ar-rayaan.onrender.com/#/games/ludo?room=ABC234&side=guest',
      );
      expect(
        GameInvite.link(InviteGame.shatranj, 'XYZ789'),
        contains('/#/games/shatranj?room=XYZ789&side=guest'),
      );
    });

    test('message is only an invitation to play', () {
      final String m = GameInvite.message(InviteGame.ludo, 'ABC234');
      expect(m, contains('Ludo'));
      expect(m, contains('ABC234'));
      expect(m, contains('free'));
      expect(m, contains('no account'));
      for (final String bad in <String>[
        'Islam', 'Muslim', 'Quran', "Qur'an", 'pray', 'Allah', 'convert',
      ]) {
        expect(m.toLowerCase(), isNot(contains(bad.toLowerCase())));
      }
    });

    test('cleanCode accepts table codes only', () {
      expect(GameInvite.cleanCode(' abc234 '), 'ABC234');
      expect(GameInvite.cleanCode(null), isNull);
      expect(GameInvite.cleanCode(''), isNull);
      expect(GameInvite.cleanCode('ab'), isNull);
      expect(GameInvite.cleanCode('ABC 234'), isNull);
      expect(GameInvite.cleanCode('<script>'), isNull);
    });

    test('gameFor maps ids', () {
      expect(GameInvite.gameFor('ludo'), InviteGame.ludo);
      expect(GameInvite.gameFor('shatranj'), InviteGame.shatranj);
      expect(GameInvite.gameFor('connect4'), InviteGame.connect4);
      expect(GameInvite.gameFor('draughts'), InviteGame.draughts);
      expect(GameInvite.gameFor('tetris'), isNull);
    });

    test('Four in a Row and Checkers invitations open their own screen', () {
      expect(
        GameInvite.link(InviteGame.connect4, 'ABC234'),
        'https://ar-rayaan.onrender.com/#/games/connect4?room=ABC234&side=guest',
      );
      expect(
        GameInvite.link(InviteGame.draughts, 'ABC234'),
        'https://ar-rayaan.onrender.com/#/games/draughts?room=ABC234&side=guest',
      );
      final String m = GameInvite.message(InviteGame.draughts, 'ABC234');
      expect(m, contains('Checkers'));
      expect(m, contains('no account'));
      expect(GameInvite.message(InviteGame.connect4, 'ABC234'),
          contains('Four in a Row'));
    });

    test('the table is created as a kind the security rules accept', () {
      final String rules = File('firestore.rules').readAsStringSync();
      final RegExpMatch? m =
          RegExp(r'request\.resource\.data\.game in \[([^\]]*)\]')
              .firstMatch(rules);
      expect(m, isNotNull, reason: 'the create rule lists the table kinds');
      final String allowed = m!.group(1)!;
      for (final InviteGame g in InviteGame.values) {
        expect(allowed, contains("'${g.roomGame}'"), reason: g.id);
      }
      // Ludo and chess keep their own kind; the two new ones sit at a
      // `race` table (free-form numbered moves).
      expect(InviteGame.ludo.roomGame, 'ludo');
      expect(InviteGame.shatranj.roomGame, 'shatranj');
      expect(InviteGame.connect4.roomGame, 'race');
      expect(InviteGame.draughts.roomGame, 'race');
    });
  });
}
