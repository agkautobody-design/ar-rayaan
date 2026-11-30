import 'package:ar_rayaan/features/academy/domain/school_quiz.dart';
import 'package:ar_rayaan/features/academy/domain/school_quizzes.dart';
import 'package:ar_rayaan/features/academy/presentation/widgets/school_quiz_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _pump(WidgetTester tester, SchoolQuiz quiz) async {
  tester.view.physicalSize = const Size(360, 3600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      builder: (BuildContext context, Widget? child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: const TextScaler.linear(2.0)),
        child: child!,
      ),
      home: Scaffold(
        body: SingleChildScrollView(child: SchoolQuizSection(quiz: quiz)),
      ),
    ),
  );
}

void main() {
  testWidgets('check yourself: review note, source, wrong answer shows right',
      (WidgetTester tester) async {
    final SchoolQuiz quiz = kSeerahQuiz;
    await _pump(tester, quiz);

    expect(find.text('CHECK YOURSELF'), findsOneWidget);
    expect(find.text('Scholar review needed'), findsOneWidget);
    expect(find.text('Question 1 of ${quiz.questions.length}'), findsOneWidget);
    expect(find.text('From this page: ${quiz.questions[0].source}'),
        findsOneWidget);
    expect(find.byKey(const ValueKey<String>('school-quiz-feedback')),
        findsNothing);

    // Every option is a big enough target, even at twice the text size.
    for (int i = 0; i < quiz.questions[0].options.length; i++) {
      final Size size =
          tester.getSize(find.byKey(ValueKey<String>('school-quiz-option-$i')));
      expect(size.height, greaterThanOrEqualTo(48));
      expect(size.width, greaterThanOrEqualTo(48));
    }

    final SchoolQuizQuestion q = quiz.questions[0];
    final int wrong = (q.answer + 1) % q.options.length;
    await tester.tap(find.byKey(ValueKey<String>('school-quiz-option-$wrong')));
    await tester.pump();
    expect(find.byKey(const ValueKey<String>('school-quiz-feedback')),
        findsOneWidget);
    expect(find.textContaining('Not quite. The answer on this page is: '),
        findsOneWidget);
    expect(find.textContaining(q.evidence), findsOneWidget);

    // A second tap on another option changes nothing.
    await tester.tap(
        find.byKey(ValueKey<String>('school-quiz-option-${q.answer}')));
    await tester.pump();
    expect(find.textContaining('Not quite.'), findsOneWidget);
    expect(find.text('Yes, that is right.'), findsNothing);
  });

  testWidgets('walks every question, never traps, and can start again',
      (WidgetTester tester) async {
    final SchoolQuiz quiz = kDawahQuiz;
    await _pump(tester, quiz);
    for (int n = 0; n < quiz.questions.length; n++) {
      expect(find.text('Question ${n + 1} of ${quiz.questions.length}'),
          findsOneWidget);
      final SchoolQuizQuestion q = quiz.questions[n];
      await tester
          .tap(find.byKey(ValueKey<String>('school-quiz-option-${q.answer}')));
      await tester.pump();
      expect(find.text('Yes, that is right.'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey<String>('school-quiz-next')));
      await tester.pump();
    }
    expect(find.text('That is the end of the check.'), findsOneWidget);
    // Nothing is counted: no number, score or badge is shown.
    expect(find.textContaining('score'), findsNothing);
    expect(find.textContaining('points'), findsNothing);

    await tester.tap(find.byKey(const ValueKey<String>('school-quiz-again')));
    await tester.pump();
    expect(find.text('Question 1 of ${quiz.questions.length}'), findsOneWidget);
  });
}
