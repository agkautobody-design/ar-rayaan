import 'dart:async';

import 'package:ar_rayaan/features/games/data/game_rooms_service.dart';
import 'package:ar_rayaan/features/games/data/room_moves.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// A table that is not on a server: it stores what the screen writes the way
/// `GameRoomsService.sendMove` does (a numbered field of `moves`) and lets a
/// test play the other seat by writing moves and pushing a snapshot.
class FakeRooms extends GameRoomsService {
  FakeRooms();

  /// What the room's `moves` field holds.
  final Map<String, dynamic> moves = <String, dynamic>{};
  final List<String> finished = <String>[];
  final List<String> joined = <String>[];
  final List<String> created = <String>[];
  String status = 'playing';
  bool failSends = false;
  bool left = false;
  int sendCalls = 0;

  /// What `joinRoom` answers; null means "a guest is let in".
  Map<String, dynamic>? joinAnswer;

  final StreamController<DocumentSnapshot<Map<String, dynamic>>> _ctl =
      StreamController<DocumentSnapshot<Map<String, dynamic>>>.broadcast(
    sync: true,
  );

  @override
  Stream<DocumentSnapshot<Map<String, dynamic>>>? watch(String code) =>
      _ctl.stream;

  @override
  Future<void> sendMove(String code, int seq, Map<String, dynamic> move) async {
    sendCalls++;
    if (failSends) throw StateError('offline');
    moves[RoomMoves.keyOf(seq)] = Map<String, dynamic>.from(move);
  }

  @override
  Future<void> finish(String code, String result) async {
    finished.add(result);
    status = 'done';
  }

  @override
  Future<void> leave(String code) async {
    left = true;
  }

  @override
  Future<Map<String, dynamic>?> createRoom(String game) async {
    created.add(game);
    return <String, dynamic>{'code': 'ABC234', 'side': 'host'};
  }

  @override
  Future<Map<String, dynamic>?> joinRoom(String code) async {
    joined.add(code);
    return joinAnswer ?? <String, dynamic>{'code': code, 'side': 'guest'};
  }

  /// The other seat writes move number [seq].
  void opponentMoves(int seq, Map<String, dynamic> move, String by) {
    moves[RoomMoves.keyOf(seq)] = <String, dynamic>{...move, 'by': by};
  }

  /// The room as the listener sees it now.
  Map<String, dynamic> document() => <String, dynamic>{
        'status': status,
        'moves': Map<String, dynamic>.from(moves),
      };

  /// Delivers the room (or, with [gone], its deletion) to the listener.
  void push({bool gone = false}) =>
      _ctl.add(_Snap(gone ? null : document()));

  void dispose() => unawaited(_ctl.close());
}

class _Snap implements DocumentSnapshot<Map<String, dynamic>> {
  _Snap(this._data);

  final Map<String, dynamic>? _data;

  @override
  bool get exists => _data != null;

  @override
  Map<String, dynamic>? data() => _data;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
