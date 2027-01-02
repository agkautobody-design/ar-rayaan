// "Trace it": optional on-screen letter tracing. No scoring, no storage.
import 'package:ar_rayaan/features/academy/domain/letters_data.dart';
import 'package:ar_rayaan/features/academy/presentation/widgets/letter_trace_canvas.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

LetterEntry get _alif => kHijaiLetters.first;

Widget _host(Widget child,
    {double scale = 1, TextDirection dir = TextDirection.ltr}) {
  return MaterialApp(
    home: Directionality(
      textDirection: dir,
      child: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(scale)),
        child: Scaffold(
          body: ListView(
            key: const Key('host-list'),
            children: <Widget>[
              child,
              const SizedBox(height: 2000),
            ],
          ),
        ),
      ),
    ),
  );
}

LetterTracePainter _painter(WidgetTester tester) {
  final CustomPaint cp =
      tester.widget<CustomPaint>(find.byKey(const Key('letter-trace-paint')));
  return cp.painter! as LetterTracePainter;
}

void main() {
  testWidgets('a drag draws a stroke and does not scroll the list',
      (WidgetTester tester) async {
    await tester.pumpWidget(
        _host(LetterTraceCanvas(letter: _alif, onDone: () {})));
    expect(_painter(tester).strokes, isEmpty);
    await tester.drag(
        find.byKey(const Key('letter-trace-area')), const Offset(20, 90));
    await tester.pump();
    expect(_painter(tester).strokes.length, 1);
    expect(_painter(tester).strokes.first.length, greaterThan(1));
    final ScrollableState sc =
        tester.state<ScrollableState>(find.byType(Scrollable).first);
    expect(sc.position.pixels, 0);
  });

  testWidgets('Clear empties the drawing; Done calls back',
      (WidgetTester tester) async {
    int done = 0;
    await tester.pumpWidget(
        _host(LetterTraceCanvas(letter: _alif, onDone: () => done++)));
    await tester.drag(
        find.byKey(const Key('letter-trace-area')), const Offset(40, 40));
    await tester.pump();
    expect(_painter(tester).strokes, isNotEmpty);
    await tester.tap(find.byKey(const Key('letter-trace-clear')));
    await tester.pump();
    expect(_painter(tester).strokes, isEmpty);
    await tester.tap(find.byKey(const Key('letter-trace-done')));
    expect(done, 1);
  });

  testWidgets('shows the isolated letter and the tracing label',
      (WidgetTester tester) async {
    final SemanticsHandle h = tester.ensureSemantics();
    await tester.pumpWidget(
        _host(LetterTraceCanvas(letter: _alif, onDone: () {})));
    expect(find.text(_alif.isolated), findsOneWidget);
    expect(
      find.bySemanticsLabel(
          'Tracing area for the letter Alif; optional practice'),
      findsOneWidget,
    );
    h.dispose();
  });

  testWidgets('works at text scale 2.0 with 48 px buttons',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(_host(
        LetterTraceCanvas(letter: _alif, onDone: () {}),
        scale: 2.0));
    expect(tester.takeException(), isNull);
    for (final String k in <String>['letter-trace-clear', 'letter-trace-done']) {
      final Size s = tester.getSize(find.byKey(Key(k)));
      expect(s.width, greaterThanOrEqualTo(48));
      expect(s.height, greaterThanOrEqualTo(48));
    }
    await tester.drag(
        find.byKey(const Key('letter-trace-area')), const Offset(30, 60));
    await tester.pump();
    expect(_painter(tester).strokes, isNotEmpty);
  });

  testWidgets('works in a right-to-left layout', (WidgetTester tester) async {
    await tester.pumpWidget(_host(
        LetterTraceCanvas(letter: _alif, onDone: () {}),
        dir: TextDirection.rtl));
    await tester.drag(
        find.byKey(const Key('letter-trace-area')), const Offset(-30, 60));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(_painter(tester).strokes, isNotEmpty);
  });

  testWidgets('Trace it opens the practice and Done closes it',
      (WidgetTester tester) async {
    await tester.pumpWidget(_host(LetterTraceSection(letter: _alif)));
    expect(find.byKey(const Key('letter-trace-canvas')), findsNothing);
    final Size s = tester.getSize(find.byKey(const Key('letter-trace-open')));
    expect(s.height, greaterThanOrEqualTo(48));
    await tester.tap(find.byKey(const Key('letter-trace-open')));
    await tester.pump();
    expect(find.byKey(const Key('letter-trace-canvas')), findsOneWidget);
    await tester.tap(find.byKey(const Key('letter-trace-done')));
    await tester.pump();
    expect(find.byKey(const Key('letter-trace-canvas')), findsNothing);
    expect(find.byKey(const Key('letter-trace-open')), findsOneWidget);
  });

  testWidgets('a joining letter can be traced at the start, middle and end',
      (WidgetTester tester) async {
    final LetterEntry baa = kHijaiLetters[1];
    await tester.pumpWidget(
        _host(LetterTraceCanvas(letter: baa, onDone: () {})));
    expect(find.text(baa.isolated), findsOneWidget);
    await tester.tap(find.byKey(const Key('letter-form-1')));
    await tester.pump();
    expect(find.text('${baa.isolated}\u200D'), findsOneWidget);
    await tester.tap(find.byKey(const Key('letter-form-2')));
    await tester.pump();
    expect(find.text('\u200D${baa.isolated}\u200D'), findsOneWidget);
    await tester.tap(find.byKey(const Key('letter-form-3')));
    await tester.pump();
    expect(find.text('\u200D${baa.isolated}'), findsOneWidget);
  });

  testWidgets('a letter that does not join offers alone and end only',
      (WidgetTester tester) async {
    await tester.pumpWidget(
        _host(LetterTraceCanvas(letter: _alif, onDone: () {})));
    expect(find.byKey(const Key('letter-form-0')), findsOneWidget);
    expect(find.byKey(const Key('letter-form-1')), findsNothing);
    expect(find.byKey(const Key('letter-form-2')), findsNothing);
    expect(find.byKey(const Key('letter-form-3')), findsOneWidget);
  });

  testWidgets('write from memory hides the guide letter',
      (WidgetTester tester) async {
    await tester.pumpWidget(
        _host(LetterTraceCanvas(letter: _alif, onDone: () {})));
    expect(find.text(_alif.isolated), findsOneWidget);
    await tester.tap(find.byKey(const Key('letter-trace-guide')));
    await tester.pump();
    expect(find.text(_alif.isolated), findsNothing);
    await tester.tap(find.byKey(const Key('letter-trace-guide')));
    await tester.pump();
    expect(find.text(_alif.isolated), findsOneWidget);
  });

  testWidgets('a whole word from the Qur\u2019an can be traced',
      (WidgetTester tester) async {
    final LetterEntry baa = kHijaiLetters[1];
    await tester.pumpWidget(
        _host(LetterTraceCanvas(letter: baa, onDone: () {})));
    await tester.tap(find.byKey(const Key('letter-form-4')));
    await tester.pump();
    expect(find.text(baa.example), findsOneWidget);
  });
}
