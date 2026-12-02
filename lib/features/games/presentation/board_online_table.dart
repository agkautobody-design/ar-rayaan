import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart' show DocumentSnapshot;
import 'package:flutter/material.dart' hide Text;

import '../../../app/theme/widgets/tr_text.dart';
import '../data/game_invite.dart';
import '../data/game_rooms_service.dart';
import '../data/room_moves.dart';
import '../ui/games_theme.dart';
import 'game_invite_screen.dart' show sendGameInvite;
import 'online_lobby.dart';

/// One player's seat at an online table for a two-sided board game (Four in
/// a Row, Checkers). The mechanism is the one Shatranj uses: the table is a
/// `game_rooms` document, each move is written under its own number
/// ([RoomMoves]) and delivered in order by a [MoveOutbox] (a move that did
/// not arrive stays queued and is retried), the final move is followed by
/// the result, and leaving a table deletes it so the other seat sees "your
/// opponent left". The host plays player 1, the guest player 2.
class BoardOnlineTable {
  BoardOnlineTable({
    required this.rooms,
    required this.code,
    required this.side,
    required this.apply,
    required this.onChange,
  }) : joined = side == 'guest';

  final GameRoomsService rooms;
  final String code;

  /// 'host' or 'guest'.
  final String side;

  /// Plays the opponent's move on this device's board, in order. Returns
  /// false when it does not fit the board (the boards are out of step).
  final bool Function(Map<String, dynamic> move) apply;

  /// Something changed that the screen should show.
  final void Function() onChange;

  late final RoomMoves _log = RoomMoves(mySide: side);
  late final MoveOutbox _outbox = MoveOutbox(
    send: (int seq, Map<String, dynamic> move) =>
        rooms.sendMove(code, seq, move),
    finish: (String result) => rooms.finish(code, result),
  );

  StreamSubscription<dynamic>? _sub;
  bool _gone = false;

  /// True once both players are at the table (a guest always is).
  bool joined;
  bool opponentLeft = false;

  /// True once the table has been seen, so a table that is not there yet (a
  /// cache that is still empty) is not mistaken for "the other player left".
  bool _seen = false;

  /// The last move could not be delivered; [retry] sends it again.
  bool sendFailed = false;

  /// The listener to the table failed (usually: offline).
  bool streamFailed = false;

  /// An opponent's move did not fit this board.
  bool outOfStep = false;

  /// The player number this device plays: host 1, guest 2.
  int get me => side == 'host' ? 1 : 2;

  /// Moves that are written but not yet delivered.
  bool get hasUnsent => !_outbox.isEmpty;

  /// Whether moves may be made at all (the turn is the screen's to check).
  bool get canPlay => joined && !opponentLeft && !outOfStep;

  /// What to tell the player instead of whose turn it is; empty when there
  /// is nothing to say.
  String get note {
    if (opponentLeft) return 'Your opponent left the table.';
    if (outOfStep) {
      return 'A move from your opponent did not fit your board, so the two '
          'boards are out of step. Leave the table and start a new one.';
    }
    if (sendFailed) {
      return 'Your move has not reached your opponent yet. Check your '
          'connection, then retry.';
    }
    if (streamFailed) {
      return 'The connection to the table dropped. It resumes when you are '
          'back online.';
    }
    if (!joined) {
      return 'Table $code: waiting for your opponent to join. Share the link.';
    }
    return '';
  }

  /// Starts listening to the table. Call once.
  void listen() {
    final Stream<DocumentSnapshot<Map<String, dynamic>>>? s = rooms.watch(code);
    if (s == null) return;
    _sub = s.listen(
      (DocumentSnapshot<Map<String, dynamic>> snap) =>
          onRoom(snap.exists ? snap.data() : null),
      onError: (Object _) {
        if (_gone) return;
        streamFailed = true;
        onChange();
      },
    );
  }

  /// One snapshot of the table: [data] is null when the table is gone.
  void onRoom(Map<String, dynamic>? data) {
    if (_gone) return;
    if (data == null) {
      // The table is gone: the other player left (leaving deletes it).
      if (_seen && !opponentLeft) {
        opponentLeft = true;
        _outbox.clear();
        sendFailed = false;
        onChange();
      }
      return;
    }
    _seen = true;
    streamFailed = false;
    final Object? status = data['status'];
    if (status == 'playing' || status == 'done') joined = true;
    for (final Map<String, dynamic> m in _log.incoming(data['moves'])) {
      if (!apply(m)) outOfStep = true;
    }
    if (status == 'left') opponentLeft = true;
    // Back online: anything still waiting to be delivered goes now.
    if (hasUnsent && !opponentLeft) unawaited(flush());
    onChange();
  }

  /// Writes this player's move. [result] (for example "Ruby wins") is set on
  /// the table right after the move when the move ended the game.
  Future<bool> sendMove(Map<String, dynamic> move, {String? result}) {
    _outbox.add(
      _log.reserve(),
      <String, dynamic>{...move, 'by': side},
      result: result,
    );
    return flush();
  }

  /// Delivers what is queued. True when nothing is left waiting.
  Future<bool> flush() async {
    if (_outbox.isEmpty) return true;
    final bool ok = await _outbox.flush();
    if (_gone) return ok;
    sendFailed = !ok;
    onChange();
    return ok;
  }

  /// Sends again what did not arrive.
  Future<bool> retry() => flush();

  /// Leaves the table: it is deleted, and the other seat is told.
  Future<void> leave() async {
    if (_gone) return;
    _gone = true;
    _outbox.clear();
    final StreamSubscription<dynamic>? sub = _sub;
    _sub = null;
    await sub?.cancel();
    await rooms.leave(code);
  }

  /// For a screen being closed.
  void dispose() => unawaited(leave());
}

/// Turns an invitation link (a code and a side) into a seat, or null with the
/// reason shown. The host's table already exists; a guest joins it first.
Future<Map<String, String>?> resolveInvite(
  BuildContext context,
  GameRoomsService rooms,
  String code,
  String side,
) async {
  if (side == 'host') {
    return <String, String>{'code': code, 'side': 'host'};
  }
  if (!await OnlineLobby.gate(context) || !context.mounted) return null;
  try {
    final Map<String, dynamic>? j = await rooms.joinRoom(code);
    if (!context.mounted) return null;
    final Object? err = j?['error'];
    if (j == null || err is String) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(err is String
            ? err
            : 'Online play is not available right now. You can still play '
                'on this device.'),
      ));
      return null;
    }
    return <String, String>{'code': j['code'] as String, 'side': 'guest'};
  } catch (e) {
    if (!context.mounted) return null;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(OnlineLobby.describe(e))));
    return null;
  }
}

/// While a table waits for the other player: Share the link (which carries
/// the code), so it can be sent without reading anything out.
List<Widget> shareInviteButtons(
  BuildContext context,
  BoardOnlineTable? t,
  InviteGame game,
) {
  if (t == null || t.joined || t.opponentLeft) return const <Widget>[];
  return <Widget>[
    PlayButton(
      key: const Key('online-share'),
      label: 'Share the invite',
      onPressed: () =>
          sendGameInvite(context, GameInvite.message(game, t.code)),
    ),
    const SizedBox(height: 8),
  ];
}
