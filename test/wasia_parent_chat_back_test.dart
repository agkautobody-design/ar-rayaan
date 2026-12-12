import 'package:ar_rayaan/app/theme/app_theme.dart';
import 'package:ar_rayaan/features/auth/application/auth_providers.dart';
import 'package:ar_rayaan/features/auth/application/auth_repository.dart';
import 'package:ar_rayaan/features/wasia/presentation/wasia_parent_chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

/// Speak to Wasia opened straight from a link (nothing behind it): Back used
/// to do nothing at all. It now goes to the Family Wing.
void main() {
  testWidgets('Back with nothing to pop goes to the Family Wing',
      (tester) async {
    tester.view.physicalSize = const Size(390, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final GoRouter router = GoRouter(
      initialLocation: '/chat',
      routes: <RouteBase>[
        GoRoute(
          path: '/chat',
          builder: (c, s) => const WasiaParentChatScreen(childId: 'c1'),
        ),
        GoRoute(
          path: '/academy/family',
          builder: (c, s) => const Scaffold(body: Text('FAMILY WING')),
        ),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: <Override>[
        authStateProvider
            .overrideWith((ref) => Stream<AuthUser?>.value(null)),
      ],
      child: MaterialApp.router(theme: AppTheme.dark(), routerConfig: router),
    ));
    await tester.pump();
    expect(find.text('Speak to Wasia'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('FAMILY WING'), findsOneWidget);
  });
}
