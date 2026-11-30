import 'package:ar_rayaan/features/academy/application/academy_progress_providers.dart';
import 'package:ar_rayaan/features/academy/data/academy_progress_repository.dart';
import 'package:ar_rayaan/features/family/application/family_providers.dart';
import 'package:ar_rayaan/features/family/domain/family_models.dart';
import 'package:ar_rayaan/features/family/presentation/child_progress_screen.dart';
import 'package:ar_rayaan/features/family/presentation/family_management_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Family;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

AcademyProgressEntry entry(String id, DateTime at) => AcademyProgressEntry(
      lessonId: id,
      lessonTitle: 'Lesson $id',
      completedAt: at,
    );

Child child() => Child(
      id: 'c1',
      name: 'Rayaan Khokhar',
      email: 'kid@example.com',
      createdAt: DateTime(2026, 1, 1),
      grade: 'Grade 4',
    );

Widget app({
  required List<AcademyProgressEntry> entries,
  required double scale,
  required TextDirection dir,
}) {
  return ProviderScope(
    overrides: [
      childProgressProvider('c1').overrideWith((ref) => Stream.value(entries)),
      childrenProvider.overrideWith((ref) async => <Child>[child()]),
    ],
    child: MaterialApp(
      builder: (context, w) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(textDirection: dir, child: w!),
      ),
      home: const ChildProgressScreen(childId: 'c1'),
    ),
  );
}

void main() {
  void phone(WidgetTester tester) {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  final List<AcademyProgressEntry> entries = <AcademyProgressEntry>[
    entry('letters-01', DateTime(2026, 11, 10)),
    entry('letters-02', DateTime(2026, 11, 11)),
    entry('path.u0.l1', DateTime(2026, 11, 12)),
  ];

  for (final (double scale, TextDirection dir) in <(double, TextDirection)>[
    (1.0, TextDirection.ltr),
    (2.0, TextDirection.ltr),
    (2.0, TextDirection.rtl),
  ]) {
    testWidgets('summary shows at text scale $scale, $dir, without overflow',
        (tester) async {
      phone(tester);
      await tester.pumpWidget(app(entries: entries, scale: scale, dir: dir));
      await tester.pumpAndSettle();

      expect(find.text('What Rayaan has learned'), findsOneWidget);
      expect(find.text('2 of 28'), findsOneWidget);
      expect(find.text('2 of 40'), findsOneWidget);
      expect(find.text('3 lessons'), findsOneWidget);
      expect(find.text('The Path'), findsWidgets);
      expect(find.byKey(const Key('mastery-review-note')), findsOneWidget);
      // Only the first name; never the e-mail or grade.
      expect(find.textContaining('Khokhar'), findsNothing);
      expect(find.textContaining('example.com'), findsNothing);
      expect(find.textContaining('Grade 4'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the summary is read out as sentences', (tester) async {
    phone(tester);
    final SemanticsHandle h = tester.ensureSemantics();
    await tester.pumpWidget(
        app(entries: entries, scale: 1, dir: TextDirection.ltr));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Letters learned: 2 of 28'), findsOneWidget);
    expect(find.bySemanticsLabel('The Path: 1 lesson'), findsOneWidget);
    h.dispose();
  });

  testWidgets('no lessons yet: a calm note, no zero-score wall',
      (tester) async {
    phone(tester);
    await tester.pumpWidget(app(
        entries: const <AcademyProgressEntry>[],
        scale: 1,
        dir: TextDirection.ltr));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('mastery-empty')), findsOneWidget);
    expect(find.byKey(const Key('mastery-letters')), findsNothing);
    expect(find.textContaining('will appear here'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('no streak, points, badge, rank or loss wording is shown',
      (tester) async {
    phone(tester);
    await tester.pumpWidget(
        app(entries: entries, scale: 1, dir: TextDirection.ltr));
    await tester.pumpAndSettle();
    final String all = tester
        .widgetList<Text>(find.descendant(
            of: find.byKey(const Key('mastery-summary-header')),
            matching: find.byType(Text)))
        .map((t) => (t.data ?? '').toLowerCase())
        .join(' ');
    for (final String bad in <String>[
      'streak', 'point', 'badge', 'rank', 'behind', 'missed', 'overdue',
      'failed', 'days ago',
    ]) {
      expect(all.contains(bad), isFalse, reason: 'found "$bad"');
    }
  });

  testWidgets('the family list has a 48x48 Learning summary button that opens it',
      (tester) async {
    phone(tester);
    final GoRouter router = GoRouter(
      routes: <RouteBase>[
        GoRoute(path: '/', builder: (_, __) => const FamilyManagementScreen()),
        GoRoute(
          path: '/family/child/:childId/progress',
          builder: (_, s) =>
              Text('opened ${s.pathParameters['childId']}'),
        ),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        familyProvider.overrideWith((ref) async => Family(
              familyId: 'f1',
              members: const <FamilyMember>[],
              children: <Child>[child()],
              createdAt: DateTime(2026, 1, 1),
            )),
      ],
      child: MaterialApp.router(routerConfig: router),
    ));
    await tester.pumpAndSettle();
    final Finder btn = find.byKey(const Key('learning-summary-c1'));
    expect(btn, findsOneWidget);
    final Size size = tester.getSize(btn);
    expect(size.width, greaterThanOrEqualTo(48));
    expect(size.height, greaterThanOrEqualTo(48));
    await tester.tap(btn);
    await tester.pumpAndSettle();
    expect(find.text('opened c1'), findsOneWidget);
  });
}
