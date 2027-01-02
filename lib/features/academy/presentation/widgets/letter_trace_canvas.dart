import 'package:flutter/gestures.dart' show EagerGestureRecognizer;
import 'package:flutter/material.dart' hide Text;

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_typography.dart';
import '../../../../app/theme/widgets/tr_text.dart';
import '../../domain/letters_data.dart';

/// Optional "Trace it" practice on the letters lesson card. Shows a "Trace
/// it" button; it opens the [LetterTraceCanvas] right under the card and
/// "Done" closes it again. Nothing is scored, timed, counted or saved.
class LetterTraceSection extends StatefulWidget {
  const LetterTraceSection({super.key, required this.letter});

  final LetterEntry letter;

  @override
  State<LetterTraceSection> createState() => _LetterTraceSectionState();
}

class _LetterTraceSectionState extends State<LetterTraceSection> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    if (_open) {
      return LetterTraceCanvas(
        key: const Key('letter-trace-canvas'),
        letter: widget.letter,
        onDone: () => setState(() => _open = false),
      );
    }
    return OutlinedButton.icon(
      key: const Key('letter-trace-open'),
      onPressed: () => setState(() => _open = true),
      icon: const Icon(Icons.gesture, size: 20),
      label: const Text('Trace it'),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(48, 48),
        foregroundColor: AppColors.gold,
        side: BorderSide(color: AppColors.gold.withValues(alpha: 0.5)),
      ),
    );
  }
}

/// The letter drawn large and faint; the learner traces over it with a
/// finger or mouse. Optional practice only: no scoring, no timer, no
/// counting, no network, nothing stored (the strokes live in this widget's
/// state and go when it closes).
class LetterTraceCanvas extends StatefulWidget {
  const LetterTraceCanvas({
    super.key,
    required this.letter,
    required this.onDone,
  });

  final LetterEntry letter;

  /// "Done" was pressed: the caller closes the practice.
  final VoidCallback onDone;

  @override
  State<LetterTraceCanvas> createState() => _LetterTraceCanvasState();
}

class _LetterTraceCanvasState extends State<LetterTraceCanvas> {
  static const double _height = 260;

  final List<List<Offset>> _strokes = <List<Offset>>[];
  int? _pointer;

  /// 0 alone, 1 start of a word, 2 middle, 3 end.
  int _form = 0;

  /// False hides the faint guide letter: writing from memory.
  bool _guide = true;

  static const List<String> _formNames = <String>[
    'Alone',
    'Start',
    'Middle',
    'End',
    'A word',
  ];

  /// Six letters never join to the letter after them, so they have no start
  /// or middle shape: at the start they look as they do alone, in the middle
  /// as they do at the end.
  static const String _nonJoining = '\u0627\u062F\u0630\u0631\u0632\u0648';

  bool get _joins => !_nonJoining.contains(widget.letter.isolated);

  /// The letter in the chosen position. A zero-width joiner on the side that
  /// joins makes the font draw the joined shape.
  String get _shape {
    if (_form == 4) return widget.letter.example;
    final String c = widget.letter.isolated;
    final bool joins = _joins;
    switch (_form) {
      case 1:
        return joins ? '$c\u200D' : c;
      case 2:
        return joins ? '\u200D$c\u200D' : '\u200D$c';
      case 3:
        return '\u200D$c';
      default:
        return c;
    }
  }

  void _down(PointerDownEvent e) {
    if (_pointer != null) return; // one finger draws; extra fingers are ignored
    _pointer = e.pointer;
    setState(() => _strokes.add(<Offset>[e.localPosition]));
  }

  void _move(PointerMoveEvent e) {
    if (e.pointer != _pointer || _strokes.isEmpty) return;
    setState(() => _strokes.last.add(e.localPosition));
  }

  void _end(PointerEvent e) {
    if (e.pointer == _pointer) _pointer = null;
  }

  void _clear() => setState(() {
        _strokes.clear();
        _pointer = null;
      });

  void _pickForm(int i) => setState(() {
        _form = i;
        _strokes.clear();
        _pointer = null;
      });

  @override
  Widget build(BuildContext context) {
    final LetterEntry l = widget.letter;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          'Trace the letter with your finger or mouse. A letter changes shape inside a word, so try each one. Then hide the guide and write it from memory. This is optional practice. Nothing is saved.',
          textAlign: TextAlign.center,
          style: AppText.bodyMuted.copyWith(fontSize: 12, height: 1.5),
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: <Widget>[
            for (int i = 0; i < _formNames.length; i++)
              if (_joins || i == 0 || i == 3 || i == 4)
                ChoiceChip(
                  key: Key('letter-form-$i'),
                  label: Text(i == 3 && !_joins
                      ? 'Middle and end'
                      : _formNames[i]),
                  selected: _form == i,
                  onSelected: (bool _) => _pickForm(i),
                ),
          ],
        ),
        const SizedBox(height: 8),
        Semantics(
          container: true,
          label: 'Tracing area for the letter ${l.name}; optional practice',
          child: ExcludeSemantics(
            child: SizedBox(
              height: _height,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: AppColors.gold.withValues(alpha: 0.35)),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  // An eager recogniser wins the gesture arena on touch-down,
                  // so a drag here draws instead of scrolling the lesson.
                  child: RawGestureDetector(
                    behavior: HitTestBehavior.opaque,
                    gestures: <Type, GestureRecognizerFactory>{
                      EagerGestureRecognizer:
                          GestureRecognizerFactoryWithHandlers<
                              EagerGestureRecognizer>(
                        () => EagerGestureRecognizer(),
                        (EagerGestureRecognizer r) {},
                      ),
                    },
                    child: Listener(
                      key: const Key('letter-trace-area'),
                      behavior: HitTestBehavior.opaque,
                      onPointerDown: _down,
                      onPointerMove: _move,
                      onPointerUp: _end,
                      onPointerCancel: _end,
                      child: Stack(
                        fit: StackFit.expand,
                        children: <Widget>[
                          if (_guide)
                          Center(
                            child: Text(
                              _shape,
                              textDirection: TextDirection.rtl,
                              textScaler: TextScaler.noScaling,
                              style: TextStyle(
                                fontFamily: 'Amiri',
                                fontSize: _form == 4 ? 84 : 180,
                                height: 1.2,
                                color: const Color(0xFFEAD9A8)
                                    .withValues(alpha: 0.2),
                              ),
                            ),
                          ),
                          CustomPaint(
                            key: const Key('letter-trace-paint'),
                            painter: LetterTracePainter(
                              strokes: List<List<Offset>>.of(_strokes),
                              color: AppColors.gold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            OutlinedButton(
              key: const Key('letter-trace-clear'),
              onPressed: _clear,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(48, 48),
                foregroundColor: AppColors.gold,
                side: BorderSide(color: AppColors.gold.withValues(alpha: 0.5)),
              ),
              child: const Text('Clear'),
            ),
            OutlinedButton(
              key: const Key('letter-trace-guide'),
              onPressed: () => setState(() {
                _guide = !_guide;
                _strokes.clear();
                _pointer = null;
              }),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(48, 48),
                foregroundColor: AppColors.gold,
                side: BorderSide(color: AppColors.gold.withValues(alpha: 0.5)),
              ),
              child: Text(_guide ? 'Write from memory' : 'Show the guide'),
            ),
            OutlinedButton(
              key: const Key('letter-trace-done'),
              onPressed: widget.onDone,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(48, 48),
                foregroundColor: AppColors.gold,
                side: BorderSide(color: AppColors.gold.withValues(alpha: 0.5)),
              ),
              child: const Text('Done'),
            ),
          ],
        ),
      ],
    );
  }
}

/// Paints the learner's strokes as smooth lines (quadratic curves through the
/// midpoints of the touched points). A tap with no movement leaves a dot.
class LetterTracePainter extends CustomPainter {
  const LetterTracePainter({required this.strokes, required this.color});

  final List<List<Offset>> strokes;
  final Color color;

  static const double width = 10;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final Paint dot = Paint()..color = color;
    for (final List<Offset> s in strokes) {
      if (s.isEmpty) continue;
      if (s.length < 2) {
        canvas.drawCircle(s.first, width / 2, dot);
        continue;
      }
      final Path p = Path()..moveTo(s.first.dx, s.first.dy);
      for (int i = 1; i < s.length - 1; i++) {
        final Offset mid = (s[i] + s[i + 1]) / 2;
        p.quadraticBezierTo(s[i].dx, s[i].dy, mid.dx, mid.dy);
      }
      p.lineTo(s.last.dx, s.last.dy);
      canvas.drawPath(p, line);
    }
  }

  @override
  bool shouldRepaint(LetterTracePainter old) => true;
}
