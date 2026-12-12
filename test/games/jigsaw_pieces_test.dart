import 'dart:io';
import 'dart:ui';

import 'package:ar_rayaan/features/games/engine/jigsaw_cuts.dart';
import 'package:ar_rayaan/features/games/presentation/jigsaw_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';

double _area(JigsawPiece p) {
  double a = 0;
  final List<double> q = p.points;
  final int n = q.length ~/ 2;
  for (int i = 0; i < n; i++) {
    final int j = (i + 1) % n;
    a += q[2 * i] * q[2 * j + 1] - q[2 * j] * q[2 * i + 1];
  }
  return a.abs() / 2;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('jigsaw cuts', () {
    test('eighteen pictures: four of 16, four of 12, ten of 36', () {
      expect(kJigsawCuts.length, 18);
      expect(
        kJigsawCuts.where((JigsawCut c) => c.pieces.length == 36).length,
        10,
      );
      expect(
        kJigsawCuts.where((JigsawCut c) => c.pieces.length == 16).length,
        4,
      );
      expect(
        kJigsawCuts.where((JigsawCut c) => c.pieces.length == 12).length,
        4,
      );
      for (final JigsawCut c in kJigsawCuts) {
        expect(c.pieces.length, c.rows * c.cols, reason: c.asset);
        expect(File(c.asset).existsSync(), isTrue, reason: c.asset);
        expect(c.title, isNotEmpty);
      }
    });

    test('each piece is a real shaped piece in its own place', () {
      for (final JigsawCut c in kJigsawCuts) {
        final double cell = 1 / (c.rows * c.cols);
        double total = 0;
        int shaped = 0;
        for (int i = 0; i < c.pieces.length; i++) {
          final JigsawPiece p = c.pieces[i];
          final String why = '${c.asset} piece $i';
          expect(p.points.length, greaterThan(40), reason: why);
          expect(p.points.length.isEven, isTrue, reason: why);
          expect(p.x0, greaterThanOrEqualTo(0), reason: why);
          expect(p.y0, greaterThanOrEqualTo(0), reason: why);
          expect(p.x1, lessThanOrEqualTo(1), reason: why);
          expect(p.y1, lessThanOrEqualTo(1), reason: why);
          // Reading order: row by row, left to right.
          final double cx = (p.x0 + p.x1) / 2;
          final double cy = (p.y0 + p.y1) / 2;
          final int r = i ~/ c.cols;
          final int col = i % c.cols;
          expect(cx, closeTo((col + 0.5) / c.cols, 0.5 / c.cols), reason: why);
          expect(cy, closeTo((r + 0.5) / c.rows, 0.5 / c.rows), reason: why);
          final double a = _area(p);
          expect(a, greaterThan(cell * 0.6), reason: why);
          expect(a, lessThan(cell * 1.4), reason: why);
          total += a;
          // Tabs and blanks: the outline fills clearly less (or more) than
          // its bounding box, so it is not a plain square.
          if (a / (p.width * p.height) < 0.97) shaped++;
        }
        // The cut lines and the picture's margin take the rest.
        expect(total, inInclusiveRange(0.7, 1.0), reason: c.asset);
        expect(shaped, c.pieces.length, reason: '${c.asset} has square pieces');
      }
    });

    test('neighbouring pieces interlock without overlapping', () {
      const int grid = 110;
      for (final JigsawCut c in kJigsawCuts) {
        final List<Path> paths = <Path>[
          for (final JigsawPiece p in c.pieces)
            p.path(1).shift(Offset(p.x0, p.y0)),
        ];
        int twice = 0;
        int none = 0;
        for (int yy = 0; yy < grid; yy++) {
          for (int xx = 0; xx < grid; xx++) {
            final Offset o = Offset((xx + 0.5) / grid, (yy + 0.5) / grid);
            int hits = 0;
            for (int i = 0; i < paths.length; i++) {
              final JigsawPiece p = c.pieces[i];
              if (o.dx < p.x0 || o.dx > p.x1 || o.dy < p.y0 || o.dy > p.y1) {
                continue;
              }
              if (paths[i].contains(o)) hits++;
            }
            if (hits > 1) twice++;
            if (hits == 0) none++;
          }
        }
        expect(twice, lessThan(grid * grid * 0.004), reason: c.asset);
        // Only the thin cut lines and the margin are uncovered.
        expect(none, lessThan(grid * grid * 0.2), reason: c.asset);
      }
    });
  });

  group('jigsaw game', () {
    const double b = 560; // board side in a wide test window

    Future<void> open(WidgetTester tester, {int seed = 3}) async {
      tester.view.physicalSize = const Size(1000, 2600);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(MaterialApp(home: JigsawScreen(seed: seed)));
      await tester.pumpAndSettle();
    }

    JigsawCut shown(WidgetTester tester) {
      for (final Image img in tester.widgetList<Image>(find.byType(Image))) {
        final ImageProvider<Object> p = img.image;
        if (p is AssetImage && p.assetName.startsWith('assets/games/jigsaw/')) {
          return kJigsawCuts.firstWhere((JigsawCut c) => c.asset == p.assetName);
        }
      }
      throw StateError('no jigsaw picture on screen');
    }

    /// Index of the piece on top of the loose pile, given those done.
    int topLoose(WidgetTester tester, Set<int> done) {
      final Stack stack = tester.widget<Stack>(
        find.byKey(const ValueKey<String>('jigsaw-stack')),
      );
      int? top;
      for (final Widget w in stack.children) {
        final Key? k = w.key;
        if (k is ValueKey<int> && !done.contains(k.value)) top = k.value;
      }
      return top!;
    }

    Offset target(WidgetTester tester, JigsawPiece p) {
      final Offset board = tester.getTopLeft(
        find.byKey(const ValueKey<String>('jigsaw-board')),
      );
      return board + Offset(p.x0 * b, p.y0 * b);
    }

    /// Where piece [i] sits (top-left at full size), whatever its drawn size.
    Offset modelPos(WidgetTester tester, int i) {
      final Positioned p = tester.widget<Positioned>(
        find.descendant(
          of: find.byKey(ValueKey<int>(i)),
          matching: find.byType(Positioned),
        ).first,
      );
      return tester.getTopLeft(
            find.byKey(const ValueKey<String>('jigsaw-board')),
          ) +
          Offset(p.left!, p.top!);
    }

    Finder face(int i) => find.byKey(ValueKey<String>('jigsaw-piece-$i'));

    testWidgets('pieces start loose in the tray, below the board',
        (WidgetTester tester) async {
      await open(tester);
      final JigsawCut cut = shown(tester);
      final Offset board = tester.getTopLeft(
        find.byKey(const ValueKey<String>('jigsaw-board')),
      );
      expect(find.text('Placed: 0 of ${cut.pieces.length}'), findsOneWidget);
      for (int i = 0; i < cut.pieces.length; i++) {
        final Offset at = modelPos(tester, i);
        expect(at.dy, greaterThanOrEqualTo(board.dy + b), reason: 'piece $i');
      }
    });

    testWidgets('a piece dropped in a wrong cell gets a brief soft cue',
        (WidgetTester tester) async {
      await open(tester);
      final JigsawCut cut = shown(tester);
      final int first = topLoose(tester, <int>{});
      final Offset home = target(tester, cut.pieces[first]);
      final Offset board = tester.getTopLeft(
        find.byKey(const ValueKey<String>('jigsaw-board')),
      );
      final Offset mid = board + const Offset(b / 2, b / 2);
      final Offset dest = mid + Offset(home.dx < mid.dx ? b * 0.3 : -b * 0.3, 0);
      final Finder tint = find.descendant(
        of: find.byKey(ValueKey<int>(first)),
        matching: find.byType(ColoredBox),
      );
      final int before = tint.evaluate().length;

      final TestGesture g = await tester.startGesture(tester.getCenter(face(first)));
      await g.moveTo(dest);
      await g.up();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Placed: 0 of ${cut.pieces.length}'), findsOneWidget);
      expect(tint.evaluate().length, greaterThan(before));

      await tester.pumpAndSettle();
      expect(tint.evaluate().length, before);
      expect(find.text('Placed: 0 of ${cut.pieces.length}'), findsOneWidget);
    });

    /// Largest sideways shift of any Transform under piece [i] right now.
    double shakeOf(WidgetTester tester, int i) {
      double most = 0;
      for (final Transform t in tester.widgetList<Transform>(
        find.descendant(
          of: find.byKey(ValueKey<int>(i)),
          matching: find.byType(Transform),
        ),
      )) {
        final double x = t.transform.getTranslation().x.abs();
        if (x > most) most = x;
      }
      return most;
    }

    Future<int> dropWrong(WidgetTester tester) async {
      final JigsawCut cut = shown(tester);
      final int first = topLoose(tester, <int>{});
      final Offset home = target(tester, cut.pieces[first]);
      final Offset board = tester.getTopLeft(
        find.byKey(const ValueKey<String>('jigsaw-board')),
      );
      final Offset mid = board + const Offset(b / 2, b / 2);
      final Offset dest = mid + Offset(home.dx < mid.dx ? b * 0.3 : -b * 0.3, 0);
      final TestGesture g = await tester.startGesture(tester.getCenter(face(first)));
      await g.moveTo(dest);
      await g.up();
      return first;
    }

    testWidgets('a wrong drop shakes the piece sideways, then it settles',
        (WidgetTester tester) async {
      await open(tester);
      final int first = await dropWrong(tester);
      // One frame starts the cue; about a tenth of the way in, the sine is
      // near its first peak.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      expect(shakeOf(tester, first), greaterThan(0.5));
      expect(shakeOf(tester, first), lessThanOrEqualTo(4.01));
      await tester.pumpAndSettle();
      expect(shakeOf(tester, first), 0);
    });

    testWidgets('with reduced motion a wrong drop does not shake',
        (WidgetTester tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
      await open(tester);
      final int first = await dropWrong(tester);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 40));
      expect(shakeOf(tester, first), 0);
      await tester.pumpAndSettle();
    });

    testWidgets('dragging a piece home clicks it in; a wrong drop does not',
        (WidgetTester tester) async {
      await open(tester);
      final JigsawCut cut = shown(tester);
      final Set<int> done = <int>{};
      final int first = topLoose(tester, done);
      final Offset home = target(tester, cut.pieces[first]);

      expect(
        find.descendant(of: face(first), matching: find.byType(Listener)),
        findsWidgets,
      );

      // Far from home: stays loose where it was dropped.
      await tester.drag(face(first), const Offset(0, -40));
      await tester.pumpAndSettle();
      expect(find.text('Placed: 0 of ${cut.pieces.length}'), findsOneWidget);

      // Close to home but not exactly on it: it clicks in.
      final Offset now = modelPos(tester, first);
      await tester.drag(face(first), home - now + const Offset(12, 8));
      await tester.pumpAndSettle();
      expect(find.text('Placed: 1 of ${cut.pieces.length}'), findsOneWidget);
      expect(modelPos(tester, first).dx, closeTo(home.dx, 0.6));
      expect(modelPos(tester, first).dy, closeTo(home.dy, 0.6));

      // A placed piece is locked: it no longer takes touches.
      expect(
        find.descendant(of: face(first), matching: find.byType(Listener)),
        findsNothing,
      );
    });

    for (final int count in <int>[16, 12, 36]) {
      testWidgets('all $count pieces can be dragged home to finish',
          (WidgetTester tester) async {
        await open(tester, seed: count);
        if (count != 16) {
          await tester.tap(find.text('$count'));
          await tester.pumpAndSettle();
        }
        final JigsawCut cut = shown(tester);
        expect(cut.pieces.length, count);
        final Set<int> done = <int>{};
        for (int step = 0; step < count; step++) {
          final int i = topLoose(tester, done);
          final Offset home = target(tester, cut.pieces[i]);
          final Offset now = modelPos(tester, i);
          await tester.drag(face(i), home - now);
          await tester.pumpAndSettle();
          expect(modelPos(tester, i).dx, closeTo(home.dx, 0.6),
              reason: 'piece $i');
          done.add(i);
          expect(find.text('Placed: ${step + 1} of $count'), findsOneWidget);
        }
        expect(find.text('Picture complete'), findsOneWidget);
        expect(find.text('Play again'), findsOneWidget);
        // Playing again deals a different picture, loose again.
        await tester.tap(find.text('Play again'));
        await tester.pumpAndSettle();
        expect(find.text('Picture complete'), findsNothing);
        expect(shown(tester).asset, isNot(cut.asset));
        expect(find.text('Placed: 0 of $count'), findsOneWidget);
      });
    }

    testWidgets('a screen reader can place a piece without dragging',
        (WidgetTester tester) async {
      final SemanticsHandle sem = tester.ensureSemantics();
      await open(tester);
      final JigsawCut cut = shown(tester);
      final SemanticsNode node = tester.getSemantics(
        find.bySemanticsLabel(RegExp('Piece in row 1, column 1, loose')),
      );
      tester.binding.pipelineOwner.semanticsOwner!
          .performAction(node.id, SemanticsAction.tap);
      await tester.pumpAndSettle();
      expect(find.text('Placed: 1 of ${cut.pieces.length}'), findsOneWidget);
      expect(
        find.bySemanticsLabel(RegExp('Piece in row 1, column 1, placed')),
        findsOneWidget,
      );
      sem.dispose();
    });

    testWidgets('works on a phone-sized screen too', (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 1800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      await tester.pumpWidget(const MaterialApp(home: JigsawScreen(seed: 5)));
      await tester.pumpAndSettle();
      final JigsawCut cut = shown(tester);
      final Size board = tester.getSize(
        find.byKey(const ValueKey<String>('jigsaw-board')),
      );
      expect(board.width, 366);
      final int i = topLoose(tester, <int>{});
      final Offset home = tester.getTopLeft(
            find.byKey(const ValueKey<String>('jigsaw-board')),
          ) +
          Offset(cut.pieces[i].x0 * 366, cut.pieces[i].y0 * 366);
      await tester.drag(face(i), home - modelPos(tester, i));
      await tester.pumpAndSettle();
      expect(find.text('Placed: 1 of ${cut.pieces.length}'), findsOneWidget);
    });

    for (final Size screen in const <Size>[Size(390, 800), Size(360, 640)]) {
      for (final int count in <int>[16, 12, 36]) {
        testWidgets(
            'board and every piece fit on a ${screen.width.toInt()}x'
            '${screen.height.toInt()} screen with $count pieces, no scrolling',
            (WidgetTester tester) async {
          tester.view.physicalSize = screen;
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.resetPhysicalSize);
          addTearDown(tester.view.resetDevicePixelRatio);
          await tester.pumpWidget(const MaterialApp(home: JigsawScreen(seed: 8)));
          await tester.pumpAndSettle();
          if (count != 16) {
            await tester.tap(find.text('$count'));
            await tester.pumpAndSettle();
          }
          await tester.pumpAndSettle();
          final JigsawCut cut = shown(tester);
          expect(cut.pieces.length, count);
          final Rect area = Rect.fromLTWH(0, 0, screen.width, screen.height);
          final Rect stack = tester.getRect(
            find.byKey(const ValueKey<String>('jigsaw-board')),
          );
          expect(area.contains(stack.topLeft), isTrue);
          // Leaves the strip at the bottom free for the Ask Hadi pill.
          expect(stack.bottom, lessThanOrEqualTo(screen.height - 59));
          for (int i = 0; i < count; i++) {
            final Rect r = tester.getRect(face(i));
            expect(r.left, greaterThanOrEqualTo(-1), reason: 'piece $i');
            expect(r.right, lessThanOrEqualTo(screen.width + 1),
                reason: 'piece $i');
            expect(r.bottom, lessThanOrEqualTo(stack.bottom + 1),
                reason: 'piece $i');
          }
        });
      }
    }

    for (final int count in <int>[16, 12, 36]) {
      testWidgets('every one of $count pieces can be picked up on a small phone',
          (WidgetTester tester) async {
        tester.view.physicalSize = const Size(360, 640);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);
        await tester.pumpWidget(const MaterialApp(home: JigsawScreen(seed: 5)));
        await tester.pumpAndSettle();
        if (count != 16) {
          await tester.tap(find.text('$count'));
          await tester.pumpAndSettle();
        }
        final JigsawCut cut = shown(tester);
        expect(cut.pieces.length, count);
        for (int i = 0; i < count; i++) {
          final Rect r = tester.getRect(face(i));
          // Big enough for a finger, even at the tray's small size.
          expect(r.width, greaterThan(30), reason: 'piece $i width');
          expect(r.height, greaterThan(30), reason: 'piece $i height');
          final RenderObject faceBox = tester.renderObject(face(i));
          int grabbable = 0;
          for (int gy = 1; gy < 8; gy++) {
            for (int gx = 1; gx < 8; gx++) {
              final Offset pt = Offset(
                r.left + r.width * gx / 8,
                r.top + r.height * gy / 8,
              );
              final HitTestResult res = HitTestResult();
              WidgetsBinding.instance.hitTestInView(
                res,
                pt,
                tester.view.viewId,
              );
              bool ours = false;
              bool listener = false;
              for (final HitTestEntry e in res.path) {
                final HitTestTarget t = e.target;
                if (t is RenderPointerListener) {
                  RenderObject? up = t;
                  while (up != null && up != faceBox) {
                    up = up.parent;
                  }
                  if (up == faceBox) {
                    ours = true;
                    listener = true;
                  }
                }
              }
              if (ours && listener) grabbable++;
            }
          }
          // A good part of each piece is free of other pieces.
          expect(grabbable, greaterThanOrEqualTo(3), reason: 'piece $i hidden');
        }
      });
    }
  });
}
