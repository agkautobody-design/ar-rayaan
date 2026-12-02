import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart' hide Text;
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../data/board_room_moves.dart';
import '../data/game_invite.dart';
import '../data/game_rooms_service.dart';
import 'board_online_table.dart';
import 'online_lobby.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../engine/board_engines.dart';
import '../ui/checkers_board.dart';
import '../ui/connect4_board.dart';
import '../ui/games_theme.dart';
import 'puzzle_games.dart';

/// How the player wants to play a two-sided board game on this device.
class _Mode {
  const _Mode(this.vsComputer, this.level, {this.online = false});
  final bool vsComputer;
  final int level; // 1 easy, 3 medium, 5 hard

  /// Two devices, joined by a table code.
  final bool online;
}

/// The first page of a board game: against the computer (with a level), or
/// two people on one device.
class _ModePicker extends StatelessWidget {
  const _ModePicker({
    required this.title,
    required this.tagline,
    required this.onPick,
  });

  final String title;
  final String tagline;
  final ValueChanged<_Mode> onPick;

  @override
  Widget build(BuildContext context) {
    return PuzzleFrame(
      title: title,
      tagline: tagline,
      children: <Widget>[
        Text('HOW DO YOU WANT TO PLAY?', style: AppText.eyebrow),
        const SizedBox(height: 10),
        for (final (String, String, _Mode) o in <(String, String, _Mode)>[
          ('Against the computer · Easy', 'A gentle opponent', const _Mode(true, 1)),
          ('Against the computer · Medium', 'Thinks a few moves ahead', const _Mode(true, 3)),
          ('Against the computer · Hard', 'Thinks further ahead', const _Mode(true, 5)),
          ('Two players, one device', 'Pass the device between turns', const _Mode(false, 3)),
          ('Play a friend online', 'Send a link or a code, play on two devices', const _Mode(false, 3, online: true)),
        ])
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GamePanel(
              onTap: () => onPick(o.$3),
              semanticsLabel: '${o.$1}. ${o.$2}',
              child: Row(children: <Widget>[
                const Icon(Icons.sports_esports_outlined,
                    color: AppColors.goldLight),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(o.$1, style: AppText.body),
                      Text(o.$2, style: AppText.bodyMuted),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: AppColors.goldLight),
              ]),
            ),
          ),
      ],
    );
  }
}

// ----------------------------------------------------------- Four in a Row

class ConnectFourScreen extends StatefulWidget {
  const ConnectFourScreen({
    super.key,
    this.inviteRoom,
    this.inviteSide,
    this.rooms,
  });

  /// From an invitation link: the table's code and which seat the link is
  /// for ('host' for the person who made the table, otherwise a guest).
  final String? inviteRoom;
  final String? inviteSide;

  /// For tests.
  final GameRoomsService? rooms;

  @override
  State<ConnectFourScreen> createState() => _ConnectFourState();
}

class _ConnectFourState extends State<ConnectFourScreen> {
  _Mode? _mode;
  ConnectFour _g = ConnectFour();
  final Random _rnd = Random();
  Timer? _timer;
  bool _thinking = false;
  BoardOnlineTable? _table;
  GameRoomsService? _rooms;

  GameRoomsService get _service =>
      _rooms ??= widget.rooms ?? GameRoomsService();

  @override
  void initState() {
    super.initState();
    final String? room = GameInvite.cleanCode(widget.inviteRoom);
    if (room != null) {
      final String side = widget.inviteSide == 'host' ? 'host' : 'guest';
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_enterInvite(room, side));
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _table?.dispose();
    super.dispose();
  }

  bool get _online => _table != null;

  bool get _myTurn {
    final BoardOnlineTable? t = _table;
    if (t != null) return t.canPlay && _g.turn == t.me;
    return _mode == null || !_mode!.vsComputer || _g.turn == 1;
  }

  Future<void> _enterInvite(String code, String side) async {
    final Map<String, String>? r =
        await resolveInvite(context, _service, code, side);
    if (r == null || !mounted) return;
    _sit(r);
  }

  Future<void> _goOnline() async {
    final Map<String, String>? r =
        await OnlineLobby.show(context, 'race', _service);
    if (r == null || !mounted) return;
    _sit(r);
  }

  /// Takes a seat at the table [r] names ({code, side}) on a fresh board.
  void _sit(Map<String, String> r) {
    final int me = r['side'] == 'host' ? 1 : 2;
    final BoardOnlineTable t = BoardOnlineTable(
      rooms: _service,
      code: r['code']!,
      side: r['side']!,
      apply: (Map<String, dynamic> m) =>
          BoardRoomMoves.applyDrop(_g, m, me: me),
      onChange: () {
        if (mounted) setState(() {});
      },
    );
    _table?.dispose();
    _timer?.cancel();
    setState(() {
      _table = t;
      _mode = const _Mode(false, 3, online: true);
      _g = ConnectFour();
      _thinking = false;
    });
    t.listen();
  }

  Future<void> _leaveTable() async {
    final BoardOnlineTable? t = _table;
    if (t == null) return;
    setState(() {
      _table = null;
      _mode = null;
      _g = ConnectFour();
    });
    await t.leave();
  }

  void _drop(int c) {
    if (_g.winner != 0 || _g.isFull || _thinking || !_myTurn) return;
    if (_g.drop(c) < 0) return;
    final BoardOnlineTable? t = _table;
    if (t != null) {
      unawaited(t.sendMove(
        BoardRoomMoves.drop(c),
        result: BoardRoomMoves.dropResult(_g),
      ));
    }
    setState(() {});
    _maybeComputer();
  }

  void _maybeComputer() {
    final _Mode m = _mode!;
    if (!m.vsComputer || _g.winner != 0 || _g.isFull || _g.turn != 2) return;
    setState(() => _thinking = true);
    _timer = Timer(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      final int c = _g.computerMove(_rnd, depth: m.level);
      if (c >= 0) _g.drop(c);
      setState(() => _thinking = false);
    });
  }

  String get _status {
    final BoardOnlineTable? t = _table;
    if (t != null) {
      if (_g.winner != 0) return _g.winner == t.me ? 'You win' : 'Your friend wins';
      if (_g.isFull) return 'A draw';
      if (t.note.isNotEmpty) return t.note;
      return _g.turn == t.me ? 'Your turn' : 'Your friend is playing…';
    }
    if (_g.winner != 0) {
      if (_mode!.vsComputer) return _g.winner == 1 ? 'You win' : 'The computer wins';
      return _g.winner == 1 ? 'Emerald wins' : 'Ruby wins';
    }
    if (_g.isFull) return 'A draw';
    if (_mode!.vsComputer) return _g.turn == 1 ? 'Your turn' : 'The computer is thinking…';
    return _g.turn == 1 ? 'Emerald, your turn' : 'Ruby, your turn';
  }

  @override
  Widget build(BuildContext context) {
    if (_mode == null) {
      return _ModePicker(
        title: 'Four in a Row',
        tagline: 'Strategy. Patience. A clear mind.',
        onPick: (_Mode m) =>
            m.online ? _goOnline() : setState(() => _mode = m),
      );
    }
    final BoardOnlineTable? t = _table;
    final bool over = _g.winner != 0 || _g.isFull;
    return PuzzleFrame(
      title: 'Four in a Row',
      tagline: 'Strategy. Patience. A clear mind.',
      children: <Widget>[
        Semantics(
          liveRegion: true,
          child: Text(_status.toUpperCase(), style: AppText.eyebrow),
        ),
        const SizedBox(height: 10),
        Connect4Board(game: _g, onDrop: _drop),
        const SizedBox(height: 10),
        if (t != null)
          Text(
            t.me == 1
                ? 'You are Emerald and go first.'
                : 'You are Ruby and go second.',
            key: const Key('online-you'),
            textAlign: TextAlign.center,
            style: AppText.bodyMuted,
          ),
        Text('Emerald goes first, ruby second. Tap a column to drop a token. Four in a line wins.',
            textAlign: TextAlign.center, style: AppText.bodyMuted),
        const SizedBox(height: 10),
        if (over && !_online)
          PlayButton(
            label: 'Play again',
            onPressed: () => setState(() {
              _g = ConnectFour();
              _thinking = false;
            }),
          ),
        const SizedBox(height: 8),
        ...shareInviteButtons(context, t, InviteGame.connect4),
        if (t != null && t.sendFailed && t.hasUnsent)
          OutlineAction(
            key: const Key('online-retry'),
            label: 'Retry sending my move',
            onPressed: () => unawaited(t.retry()),
          ),
        if (t != null)
          OutlineAction(
            key: const Key('online-leave'),
            label: 'Leave the table',
            onPressed: () => unawaited(_leaveTable()),
          ),
        OutlineAction(
          label: 'Back to Games',
          onPressed: () => context.go(AppRoutes.games),
        ),
      ],
    );
  }
}

// ----------------------------------------------------------------- Draughts

class DraughtsScreen extends StatefulWidget {
  const DraughtsScreen({
    super.key,
    this.inviteRoom,
    this.inviteSide,
    this.rooms,
  });

  /// From an invitation link: see [ConnectFourScreen.inviteRoom].
  final String? inviteRoom;
  final String? inviteSide;

  /// For tests.
  final GameRoomsService? rooms;

  @override
  State<DraughtsScreen> createState() => _DraughtsState();
}

class _DraughtsState extends State<DraughtsScreen> {
  _Mode? _mode;
  Draughts _g = Draughts();
  final Random _rnd = Random();
  Timer? _timer;
  int? _sel;
  bool _thinking = false;
  BoardOnlineTable? _table;
  GameRoomsService? _rooms;

  GameRoomsService get _service =>
      _rooms ??= widget.rooms ?? GameRoomsService();

  @override
  void initState() {
    super.initState();
    final String? room = GameInvite.cleanCode(widget.inviteRoom);
    if (room != null) {
      final String side = widget.inviteSide == 'host' ? 'host' : 'guest';
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_enterInvite(room, side));
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _table?.dispose();
    super.dispose();
  }

  List<List<int>> get _moves => _g.moves();

  Future<void> _enterInvite(String code, String side) async {
    final Map<String, String>? r =
        await resolveInvite(context, _service, code, side);
    if (r == null || !mounted) return;
    _sit(r);
  }

  Future<void> _goOnline() async {
    final Map<String, String>? r =
        await OnlineLobby.show(context, 'race', _service);
    if (r == null || !mounted) return;
    _sit(r);
  }

  /// Takes a seat at the table [r] names ({code, side}) on a fresh board.
  void _sit(Map<String, String> r) {
    final int me = r['side'] == 'host' ? 1 : 2;
    final BoardOnlineTable t = BoardOnlineTable(
      rooms: _service,
      code: r['code']!,
      side: r['side']!,
      apply: (Map<String, dynamic> m) {
        final bool ok = BoardRoomMoves.applyPath(_g, m, me: me);
        _sel = null;
        return ok;
      },
      onChange: () {
        if (mounted) setState(() {});
      },
    );
    _table?.dispose();
    _timer?.cancel();
    setState(() {
      _table = t;
      _mode = const _Mode(false, 3, online: true);
      _g = Draughts();
      _sel = null;
      _thinking = false;
    });
    t.listen();
  }

  Future<void> _leaveTable() async {
    final BoardOnlineTable? t = _table;
    if (t == null) return;
    setState(() {
      _table = null;
      _mode = null;
      _g = Draughts();
      _sel = null;
    });
    await t.leave();
  }

  void _tap(int i) {
    if (_g.winner != 0 || _thinking) return;
    if (_mode!.vsComputer && _g.turn != 1) return;
    final BoardOnlineTable? t = _table;
    if (t != null && !(t.canPlay && _g.turn == t.me)) return;
    final int? s = _sel;
    if (s != null) {
      // A move that starts at s and whose next stop is i.
      final List<List<int>> hits = <List<int>>[
        for (final List<int> m in _moves)
          if (m.first == s && m[1] == i) m,
      ];
      if (hits.isNotEmpty) {
        // A capture that can end in different places is played to its end.
        final List<int> path = hits.first;
        if (!_g.play(path)) return;
        if (t != null) {
          unawaited(t.sendMove(
            BoardRoomMoves.path(path),
            result: BoardRoomMoves.pathResult(_g),
          ));
        }
        setState(() => _sel = null);
        _maybeComputer();
        return;
      }
    }
    final bool mine = Draughts.side(_g.board[i]) == _g.turn &&
        _moves.any((List<int> m) => m.first == i);
    setState(() => _sel = mine ? i : null);
  }

  void _maybeComputer() {
    final _Mode m = _mode!;
    if (!m.vsComputer || _g.winner != 0 || _g.turn != 2) return;
    setState(() => _thinking = true);
    _timer = Timer(const Duration(milliseconds: 700), () {
      if (!mounted) return;
      final List<int>? mv = _g.computerMove(_rnd, depth: m.level);
      if (mv != null) _g.play(mv);
      setState(() => _thinking = false);
    });
  }

  String get _status {
    final int w = _g.winner;
    final BoardOnlineTable? t = _table;
    if (t != null) {
      if (w != 0) return w == t.me ? 'You win' : 'Your friend wins';
      if (t.note.isNotEmpty) return t.note;
      return _g.turn == t.me ? 'Your turn' : 'Your friend is playing…';
    }
    if (w != 0) {
      if (_mode!.vsComputer) return w == 1 ? 'You win' : 'The computer wins';
      return w == 1 ? 'Ruby wins' : 'Onyx wins';
    }
    final bool mustCapture =
        _moves.isNotEmpty && (_moves.first.first ~/ 8 - _moves.first[1] ~/ 8).abs() == 2;
    final String who = _mode!.vsComputer
        ? (_g.turn == 1 ? 'Your turn' : 'The computer is thinking…')
        : (_g.turn == 1 ? 'Ruby, your turn' : 'Onyx, your turn');
    return mustCapture ? '$who · you must capture' : who;
  }

  @override
  Widget build(BuildContext context) {
    if (_mode == null) {
      return _ModePicker(
        title: 'Checkers',
        tagline: 'A classic game for focus, strategy and patience.',
        onPick: (_Mode m) =>
            m.online ? _goOnline() : setState(() => _mode = m),
      );
    }
    final BoardOnlineTable? t = _table;
    final Set<int> targets = <int>{
      if (_sel != null)
        for (final List<int> m in _moves)
          if (m.first == _sel) m[1],
    };
    final bool over = _g.winner != 0;
    return PuzzleFrame(
      title: 'Checkers',
      tagline: 'A classic game for focus, strategy and patience.',
      children: <Widget>[
        Semantics(
          liveRegion: true,
          child: Text(_status.toUpperCase(), style: AppText.eyebrow),
        ),
        const SizedBox(height: 10),
        CheckersBoard(
          board: _g.board,
          selected: _sel,
          targets: targets,
          onTap: _tap,
        ),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
          Text('Ruby: ${_g.count(1)}   ·   Onyx: ${_g.count(2)}',
              style: AppText.bodyMuted),
        ]),
        const SizedBox(height: 6),
        if (t != null)
          Text(
            t.me == 1
                ? 'You are Ruby and move first, from the bottom.'
                : 'You are Onyx and move second, from the top.',
            key: const Key('online-you'),
            textAlign: TextAlign.center,
            style: AppText.bodyMuted,
          ),
        Text('Tap a piece, then a green square. A capture is compulsory. Reach the far row to be crowned.',
            textAlign: TextAlign.center, style: AppText.bodyMuted),
        const SizedBox(height: 10),
        if (over && t == null)
          PlayButton(
            label: 'Play again',
            onPressed: () => setState(() {
              _g = Draughts();
              _sel = null;
              _thinking = false;
            }),
          ),
        const SizedBox(height: 8),
        ...shareInviteButtons(context, t, InviteGame.draughts),
        if (t != null && t.sendFailed && t.hasUnsent)
          OutlineAction(
            key: const Key('online-retry'),
            label: 'Retry sending my move',
            onPressed: () => unawaited(t.retry()),
          ),
        if (t != null)
          OutlineAction(
            key: const Key('online-leave'),
            label: 'Leave the table',
            onPressed: () => unawaited(_leaveTable()),
          ),
        OutlineAction(
          label: 'Back to Games',
          onPressed: () => context.go(AppRoutes.games),
        ),
      ],
    );
  }
}
