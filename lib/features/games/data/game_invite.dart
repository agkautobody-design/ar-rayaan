import '../../share/application/share_text.dart' show kInviteUrl;

/// A game a person can invite a friend to play online.
enum InviteGame {
  shatranj('shatranj', 'Chess (Shatranj)'),
  ludo('ludo', 'Ludo'),
  connect4('connect4', 'Four in a Row'),
  draughts('draughts', 'Checkers');

  const InviteGame(this.id, this.label);
  final String id;
  final String label;

  /// The `game` a table for this game is created with. The table rules know
  /// Ludo, Shatranj and `race` (a table whose moves are free-form maps), so
  /// Four in a Row and Checkers sit at a `race` table.
  String get roomGame => switch (this) {
        InviteGame.connect4 || InviteGame.draughts => 'race',
        _ => id,
      };
}

/// The invite to a game table: a plain, friendly message with a link that
/// opens the free web app straight into the table, and the six-letter code as
/// a fallback. It is only an invitation to play; it asks for no account and
/// says nothing about the sender. The table is deleted when someone leaves
/// and after six hours.
abstract final class GameInvite {
  static final RegExp _codeRe = RegExp(r'^[A-Z0-9]{4,8}$');

  /// [code] upper-cased and trimmed, or null when it is not a table code.
  static String? cleanCode(String? code) {
    final String c = (code ?? '').trim().toUpperCase();
    return _codeRe.hasMatch(c) ? c : null;
  }

  /// The game for [id], or null.
  static InviteGame? gameFor(String id) {
    for (final InviteGame g in InviteGame.values) {
      if (g.id == id) return g;
    }
    return null;
  }

  /// The link that opens the table for a guest.
  static String link(InviteGame game, String code) =>
      '$kInviteUrl/#/games/${game.id}?room=$code&side=guest';

  static String message(InviteGame game, String code) =>
      'Come and play ${game.label} with me on Ar-Rayaan. It is a free game '
      'and needs no account.\n\n'
      'Tap to join my table: ${link(game, code)}\n\n'
      'Or open the app, choose Play online, and enter the code $code.';

  /// The link that opens a race table for a guest.
  static String raceLink(String code) => '$kInviteUrl/#/games/race?room=$code';

  /// The invite to race on a quiz or puzzle: same questions, live scores.
  static String raceMessage(String gameTitle, String code) =>
      'Come and play $gameTitle with me on Ar-Rayaan. We get the same '
      'questions and see each other\u2019s score live. It is free and '
      'needs no account.\n\n'
      'Tap to join: ${raceLink(code)}\n\n'
      'Or open the app, choose Invite a friend, and enter the code $code.';
}
