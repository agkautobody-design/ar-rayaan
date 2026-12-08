import 'dart:math';

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/ask_hadi_pill.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../engine/jigsaw_cuts.dart';
import '../ui/games_theme.dart';
import 'puzzle_games.dart';
import 'race_banner.dart';

/// How close (as a fraction of the picture) a dropped piece must be to its
/// place for it to click in.
const double kJigsawSnap = 0.12;

/// Loose pieces in the tray are drawn at this size so the whole game fits on
/// one screen; a piece grows to full size when picked up or put on the board.
const double _looseScale = 0.68;

/// Jigsaw: real jigsaw pieces, cut along the lines of the picture. The pieces
/// start scattered in the tray under the board. Drag each one to its place;
/// a piece that is close enough clicks in and stays.
class JigsawScreen extends StatefulWidget {
  const JigsawScreen({this.seed, this.raceCode, this.raceSide, super.key});

  /// Race with a friend: the same picture and tray for both.
  final String? raceCode;
  final String? raceSide;

  /// Fixes the dealing so tests can repeat it.
  final int? seed;

  @override
  State<JigsawScreen> createState() => _JigsawState();
}

class _JigsawState extends State<JigsawScreen> {
  late final Random _rnd = Random(widget.seed);
  late final PuzzleRace _race =
      PuzzleRace(widget.raceCode, widget.raceSide, widget.seed);
  int _count = 16;
  late JigsawCut _cut;

  /// Height of the tray under the board, as a fraction of the board's.
  double get _tray => _big ? 0.62 : (_cut.rows == 4 ? 0.62 : 0.7);

  /// Pictures with many small pieces (36) get a wider, denser tray.
  bool get _big => _cut.pieces.length > 16;
  int get _trayCols => _big ? 9 : 4;
  double get _looseSize => _big ? 0.85 : _looseScale;

  /// Smaller pieces need a closer drop: the same share of a piece's size.
  double get _snap =>
      kJigsawSnap * 4 / max(_cut.rows, _cut.cols).clamp(4, 99);
  late List<Offset> _pos; // top-left of each piece, as fractions of the board
  late List<bool> _placed;
  late List<int> _loose; // loose pieces, last one is drawn on top
  int? _drag;
  int? _dragPointer;
  int _drops = 0;
  // The piece last dropped on the board but not in its place, and a counter
  // that restarts its short cue.
  int? _cueIndex;
  int _cueToken = 0;
  bool _peek = false;
  late Stopwatch _clock;
  Duration? _finishedIn;

  double _pathsFor = 0;
  final Map<int, Path> _paths = <int, Path>{};

  @override
  void initState() {
    super.initState();
    _deal();
  }

  Iterable<JigsawCut> get _choices =>
      kJigsawCuts.where((JigsawCut c) => c.pieces.length == _count);

  void _deal({JigsawCut? not}) {
    final List<JigsawCut> options = _choices.toList();
    final List<JigsawCut> fresh =
        options.where((JigsawCut c) => c != not).toList();
    final List<JigsawCut> from = fresh.isEmpty ? options : fresh;
    _cut = from[_rnd.nextInt(from.length)];
    final int n = _cut.pieces.length;
    final List<int> cells = List<int>.generate(n, (int i) => i)..shuffle(_rnd);
    final int cols = _trayCols;
    final int rowsT = (n / cols).ceil();
    _pos = List<Offset>.filled(n, Offset.zero);
    for (int i = 0; i < n; i++) {
      final JigsawPiece p = _cut.pieces[i];
      final int k = cells[i];
      final double jx = (_rnd.nextDouble() - 0.5) * 0.05;
      final double jy = (_rnd.nextDouble() - 0.5) * 0.05;
      final double cx = ((k % cols) + 0.5) / cols + jx;
      final double cy = 1 + _tray * (((k ~/ cols) + 0.5) / rowsT) + jy;
      _pos[i] = Offset(
        (cx - p.width / 2).clamp(0.0, 1 - p.width),
        (cy - p.height / 2).clamp(1.01, 1 + _tray - p.height),
      );
    }
    _placed = List<bool>.filled(n, false);
    _loose = List<int>.generate(n, (int i) => i)..shuffle(_rnd);
    _drag = null;
    _dragPointer = null;
    _drops = 0;
    _cueIndex = null;
    _peek = false;
    _finishedIn = null;
    _clock = Stopwatch()..start();
    _paths.clear();
  }

  bool get _solved => _placed.every((bool b) => b);
  int get _placedCount => _placed.where((bool b) => b).length;

  Path _path(int i, double b) {
    if (_pathsFor != b) {
      _paths.clear();
      _pathsFor = b;
    }
    return _paths.putIfAbsent(i, () => _cut.pieces[i].path(b));
  }

  void _down(int i, PointerDownEvent e) {
    if (_dragPointer != null || _placed[i]) return;
    setState(() {
      _drag = i;
      _dragPointer = e.pointer;
      _loose
        ..remove(i)
        ..add(i);
    });
  }

  void _move(int i, PointerMoveEvent e, double b) {
    if (_drag != i || e.pointer != _dragPointer) return;
    final JigsawPiece p = _cut.pieces[i];
    setState(() {
      final Offset o = _pos[i] + e.delta / b;
      _pos[i] = Offset(
        o.dx.clamp(0.0, 1 - p.width),
        o.dy.clamp(0.0, 1 + _tray - p.height),
      );
    });
  }

  void _up(int i, PointerEvent e) {
    if (_drag != i || e.pointer != _dragPointer) return;
    setState(() {
      _drag = null;
      _dragPointer = null;
      _drops++;
      if (!_tryClick(i) && _overBoard(i)) {
        _cueIndex = i;
        _cueToken++;
      }
    });
  }

  /// True when piece [i] rests mainly over the board, not in the tray.
  bool _overBoard(int i) =>
      _pos[i].dy + _cut.pieces[i].height / 2 <= 1;

  /// Clicks piece [i] into its place if it was dropped close enough.
  bool _tryClick(int i) {
    final JigsawPiece p = _cut.pieces[i];
    final Offset home = Offset(p.x0, p.y0);
    if ((_pos[i] - home).distance > _snap) return false;
    _place(i);
    return true;
  }

  void _place(int i) {
    final JigsawPiece p = _cut.pieces[i];
    _pos[i] = Offset(p.x0, p.y0);
    _placed[i] = true;
    _loose.remove(i);
    _race.report(_placedCount, _cut.pieces.length, _placedCount);
    HapticFeedback.selectionClick();
    if (_solved) {
      _clock.stop();
      _finishedIn = _clock.elapsed;
      _race.finish(_cut.pieces.length, _cut.pieces.length);
      SemanticsService.announce('Picture complete', TextDirection.ltr);
    }
  }

  @override
  void dispose() {
    _race.dispose();
    super.dispose();
  }

  void _setCount(int n) {
    // A race is one fixed picture: the piece count cannot change under it.
    if (n == _count || _race.link != null) return;
    setState(() {
      _count = n;
      _deal();
    });
  }

  String _time(Duration d) {
    final int s = d.inSeconds;
    return '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final bool done = _solved;
    final int n = _cut.pieces.length;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: <Widget>[
          // Just a back button and the title: the room is for the pieces.
          const ScreenHeader(title: 'Jigsaw', close: true, showSettings: false),
          if (_race.link != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
              child: RaceBanner(
                link: _race.link!,
                myScore: _placedCount,
                myTotal: n,
                iFinished: done,
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              runSpacing: 6,
              children: <Widget>[
                Text('Placed: $_placedCount of $n', style: AppText.label),
                Wrap(spacing: 6, children: <Widget>[
                  GameChip(
                    label: '12',
                    selected: _count == 12,
                    onTap: () => _setCount(12),
                  ),
                  GameChip(
                    label: '16',
                    selected: _count == 16,
                    onTap: () => _setCount(16),
                  ),
                  GameChip(
                    label: '36',
                    selected: _count == 36,
                    onTap: () => _setCount(36),
                  ),
                  if (!done)
                    GameChip(
                      label: 'Peek',
                      selected: _peek,
                      onTap: () => setState(() => _peek = !_peek),
                    ),
                ]),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints cons) {
                // The board and the tray together always fit the space.
                final double b = max(
                  120.0,
                  min(
                    min(cons.maxWidth - 24, 560.0),
                    (cons.maxHeight - AskHadiPillHost.bandHeight) /
                        (1 + _tray),
                  ),
                );
                final Widget game = _game(b, done);
                if (!done) return Align(alignment: Alignment.topCenter, child: game);
                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  children: <Widget>[
                    Center(child: game),
                    const SizedBox(height: 12),
                    puzzleDone(
                      context,
                      headline: 'Picture complete',
                      detail: '${_cut.title}\n'
                          'Finished in ${_time(_finishedIn ?? Duration.zero)}, '
                          '$_drops drops.',
                    offerAgain: false,
                    ),
                    const SizedBox(height: 10),
                    OutlineAction(
                      label: 'Play again',
                      onPressed: () => setState(() => _deal(not: _cut)),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _game(double b, bool done) {
    final int n = _cut.pieces.length;
    final double h = done ? b : b * (1 + _tray);
    return SizedBox(
      key: const ValueKey<String>('jigsaw-board'),
      width: b,
      height: h,
      child: Stack(
        key: const ValueKey<String>('jigsaw-stack'),
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned(
            key: const ValueKey<String>('jigsaw-bg'),
            left: 0,
            top: 0,
            width: b,
            height: b,
            child: IgnorePointer(
              child: CustomPaint(painter: _BoardPainter(_cut, _placed, b)),
            ),
          ),
          if (_peek && !done)
            Positioned(
              key: const ValueKey<String>('jigsaw-peek'),
              left: 0,
              top: 0,
              width: b,
              height: b,
              child: IgnorePointer(
                child: Opacity(
                  opacity: 0.4,
                  child: Image.asset(_cut.asset, fit: BoxFit.fill),
                ),
              ),
            ),
          if (!done)
            Positioned(
              key: const ValueKey<String>('jigsaw-tray'),
              left: 0,
              top: b + 6,
              width: b,
              height: b * _tray - 6,
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.night.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppColors.gold.withValues(alpha: 0.25),
                    ),
                  ),
                ),
              ),
            ),
          for (int i = 0; i < n; i++)
            if (_placed[i]) _pieceView(i, b),
          for (final int i in _loose) _pieceView(i, b),
        ],
      ),
    );
  }

  Widget _pieceView(int i, double b) {
    final JigsawPiece p = _cut.pieces[i];
    final Path path = _path(i, b);
    final double w = p.width * b;
    final double h = p.height * b;
    final bool placed = _placed[i];
    final bool lifted = _drag == i;
    // Loose pieces resting in the tray are smaller; over the board, full size.
    final bool inTray = !placed && !lifted && _pos[i].dy + p.height / 2 > 1;
    final double scale = inTray ? _looseSize : 1;
    final Widget face = SizedBox(
      key: ValueKey<String>('jigsaw-piece-$i'),
      width: w,
      height: h,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          if (!placed)
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(painter: _ShadowPainter(path, lifted)),
              ),
            ),
          // The clip comes first so that only the piece's own shape takes
          // touches: a finger on another piece's corner goes to that piece.
          ClipPath(
            clipper: _PathClipper(path, i, b),
            child: placed
                ? _picture(p, b)
                : Listener(
                    behavior: HitTestBehavior.opaque,
                    onPointerDown: (PointerDownEvent e) => _down(i, e),
                    onPointerMove: (PointerMoveEvent e) => _move(i, e, b),
                    onPointerUp: (PointerUpEvent e) => _up(i, e),
                    onPointerCancel: (PointerCancelEvent e) => _up(i, e),
                    // Claims the touch so the page does not scroll while a
                    // piece is being dragged.
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onHorizontalDragUpdate: (_) {},
                      onVerticalDragUpdate: (_) {},
                      child: _picture(p, b),
                    ),
                  ),
          ),
          if (!placed)
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(painter: _EdgePainter(path)),
              ),
            ),
        ],
      ),
    );
    final Widget cued = _Nudge(
      token: _cueIndex == i ? _cueToken : 0,
      clipper: _PathClipper(path, i, b),
      child: face,
    );
    final int row = i ~/ _cut.cols + 1;
    final int col = i % _cut.cols + 1;
    return AnimatedPositioned(
      key: ValueKey<int>(i),
      // Follows the finger at once; glides into place when let go.
      duration: lifted ? Duration.zero : const Duration(milliseconds: 140),
      curve: Curves.easeOut,
      left: _pos[i].dx * b,
      top: _pos[i].dy * b,
      width: w,
      height: h,
      child: Semantics(
        button: !placed,
        label: 'Piece in row $row, column $col'
            '${placed ? ', placed' : ', loose'}',
        hint: placed ? null : 'Drag it to its place. Double tap to place it.',
        onTap: placed
            ? null
            : () => setState(() {
                  _drops++;
                  _place(i);
                }),
        child: ExcludeSemantics(
          child: AnimatedScale(
            scale: scale,
            duration: const Duration(milliseconds: 120),
            child: cued,
          ),
        ),
      ),
    );
  }

  Widget _picture(JigsawPiece p, double b) {
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Positioned(
          left: -p.x0 * b,
          top: -p.y0 * b,
          width: b,
          height: b,
          child: Image.asset(
            _cut.asset,
            fit: BoxFit.fill,
            gaplessPlayback: true,
          ),
        ),
      ],
    );
  }
}

class _PathClipper extends CustomClipper<Path> {
  const _PathClipper(this.path, this.index, this.size);

  final Path path;
  final int index;
  final double size;

  @override
  Path getClip(Size _) => path;

  @override
  bool shouldReclip(_PathClipper old) =>
      old.index != index || old.size != size || old.path != path;
}

/// The board: a dark backdrop with the outline of every empty place.
class _BoardPainter extends CustomPainter {
  _BoardPainter(this.cut, this.placed, this.size);

  final JigsawCut cut;
  final List<bool> placed;
  final double size;

  @override
  void paint(Canvas canvas, Size _) {
    final RRect frame = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size, size),
      const Radius.circular(8),
    );
    canvas.drawRRect(
      frame,
      Paint()..color = AppColors.night.withValues(alpha: 0.6),
    );
    final Paint fill = Paint()..color = AppColors.sand.withValues(alpha: 0.07);
    final Paint line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = AppColors.gold.withValues(alpha: 0.4);
    for (int i = 0; i < cut.pieces.length; i++) {
      if (placed[i]) continue;
      final JigsawPiece p = cut.pieces[i];
      final Path path = p.path(size).shift(Offset(p.x0 * size, p.y0 * size));
      canvas.drawPath(path, fill);
      canvas.drawPath(path, line);
    }
    canvas.drawRRect(
      frame,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = AppColors.gold.withValues(alpha: 0.55),
    );
  }

  @override
  bool shouldRepaint(_BoardPainter old) =>
      old.cut != cut || old.size != size || !_same(old.placed, placed);

  static bool _same(List<bool> a, List<bool> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}

class _ShadowPainter extends CustomPainter {
  const _ShadowPainter(this.path, this.lifted);

  final Path path;
  final bool lifted;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawShadow(path, Colors.black, lifted ? 12 : 4, true);
  }

  @override
  bool shouldRepaint(_ShadowPainter old) =>
      old.lifted != lifted || old.path != path;
}

class _EdgePainter extends CustomPainter {
  const _EdgePainter(this.path);

  final Path path;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..strokeJoin = StrokeJoin.round
        ..color = Colors.black.withValues(alpha: 0.45),
    );
  }

  @override
  bool shouldRepaint(_EdgePainter old) => old.path != path;
}

/// A short, gentle cue for a piece dropped in the wrong place: a soft gold
/// tint that fades, and a small sideways shake unless the system asks for
/// reduced motion. About 300 ms, no colour of warning, no sound.
class _Nudge extends StatefulWidget {
  const _Nudge({
    required this.token,
    required this.clipper,
    required this.child,
  });

  /// Changes each time the cue should play; 0 means none.
  final int token;
  final CustomClipper<Path> clipper;
  final Widget child;

  @override
  State<_Nudge> createState() => _NudgeState();
}

class _NudgeState extends State<_Nudge> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 300),
  );

  @override
  void didUpdateWidget(_Nudge old) {
    super.didUpdateWidget(old);
    if (widget.token != old.token && widget.token != 0) {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool still = MediaQuery.disableAnimationsOf(context);
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (BuildContext context, Widget? child) {
        final double t = _c.value;
        final bool on = _c.isAnimating;
        final double dx = (on && !still) ? sin(t * pi * 4) * 4 * (1 - t) : 0;
        return Transform.translate(
          offset: Offset(dx, 0),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              child!,
              if (on)
                Positioned.fill(
                  child: IgnorePointer(
                    child: ClipPath(
                      clipper: widget.clipper,
                      child: ColoredBox(
                        color: AppColors.gold
                            .withValues(alpha: 0.3 * (1 - t)),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
