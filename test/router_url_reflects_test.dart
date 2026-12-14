import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  testWidgets('with the flag on, pushReplacement updates the address',
      (WidgetTester tester) async {
    GoRouter.optionURLReflectsImperativeAPIs = true;
    addTearDown(() => GoRouter.optionURLReflectsImperativeAPIs = false);
    final GoRouter router = GoRouter(
      initialLocation: '/letters',
      routes: <RouteBase>[
        GoRoute(
          path: '/letters',
          builder: (BuildContext c, GoRouterState s) => const Text('list'),
          routes: <RouteBase>[
            GoRoute(
              path: 'lesson/:id',
              builder: (BuildContext c, GoRouterState s) =>
                  Text('lesson ${s.pathParameters['id']}'),
            ),
          ],
        ),
      ],
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    router.push('/letters/lesson/2');
    await tester.pumpAndSettle();
    router.pushReplacement('/letters/lesson/3');
    await tester.pumpAndSettle();
    expect(find.text('lesson 3'), findsOneWidget);
    expect(
      router.routeInformationProvider.value.uri.path,
      '/letters/lesson/3',
    );
  });
}
