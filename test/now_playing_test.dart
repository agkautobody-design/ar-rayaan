import 'dart:async';

import 'package:ar_rayaan/app/core/providers.dart';
import 'package:ar_rayaan/app/core/sound/now_playing.dart';
import 'package:ar_rayaan/app/widgets/now_playing_chip.dart';
import 'package:ar_rayaan/features/academy/application/naat_recital.dart';
import 'package:ar_rayaan/features/academy/application/player_queue_provider.dart';
import 'package:ar_rayaan/features/academy/application/recitation_player_provider.dart';
import 'package:ar_rayaan/features/stories/application/story_narrator.dart';
import 'package:ar_rayaan/features/academy/domain/player.dart';
import 'package:ar_rayaan/features/academy/domain/recitation_audio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Audio that plays until stop() is called.
class _HeldAudio implements AyahAudioPlayer {
  Completer<void>? _c;

  @override
  Future<void> play(String pathOrUrl) {
    _c = Completer<void>();
    return _c!.future;
  }

  @override
  Future<void> stop() async {
    _c?.complete();
    _c = null;
  }
}

class _SilentTts implements TtsEngine {
  @override
  Future<bool> speak(String text, {required double rate}) async => true;

  @override
  Future<void> stop() async {}
}

/// A voice that keeps saying a line until stop() interrupts it.
class _HeldVoice implements RecitalVoice {
  Completer<void>? _hold;

  @override
  Future<bool> speak(String text, {required String lang, required double rate}) async {
    _hold = Completer<void>();
    await _hold!.future;
    return true;
  }

  @override
  Future<void> stop() async {
    final Completer<void>? h = _hold;
    _hold = null;
    if (h != null && !h.isCompleted) h.complete();
  }
}

Track _track(String id) => Track(
      id: id,
      title: 'Track $id',
      artist: 'A',
      language: 'ar',
      theme: 'praise',
      mood: 'morning',
      audioUrl: 'https://x/$id.mp3',
    );

Future<ProviderContainer> _container(_HeldVoice voice) async {
  SharedPreferences.setMockInitialValues(<String, Object>{});
  final SharedPreferences sp = await SharedPreferences.getInstance();
  final ProviderContainer c = ProviderContainer(
    overrides: <Override>[
      sharedPreferencesProvider.overrideWithValue(sp),
      recitalVoiceProvider.overrideWithValue(voice),
      playerQueueProvider.overrideWith(
        (Ref ref) => PlayerQueueNotifier(_HeldAudio()),
      ),
      recitationPlayerProvider.overrideWith(
        (Ref ref) => RecitationPlayerNotifier(
          audio: _HeldAudio(),
          sourceResolver: (PlaybackEvent e) async => 'x',
        ),
      ),
      storyTtsEngineProvider.overrideWithValue(_SilentTts()),
    ],
  );
  addTearDown(c.dispose);
  return c;
}

void main() {
  group('PlayerQueue.playing', () {
    test('is false by default and survives withPlaying', () {
      expect(const PlayerQueue().playing, isFalse);
      final PlayerQueue q = const PlayerQueue().enqueue(_track('a'));
      expect(q.withPlaying(true).playing, isTrue);
      expect(q.withPlaying(true).tracks.length, 1);
    });
  });

  group('nowPlayingProvider', () {
    test('is null when nothing plays', () async {
      final ProviderContainer c = await _container(_HeldVoice());
      expect(c.read(nowPlayingProvider), isNull);
    });

    test('shows a nasheed while it plays, and nothing after stop', () async {
      final ProviderContainer c = await _container(_HeldVoice());
      final ProviderSubscription<NowPlaying?> keep =
          c.listen(nowPlayingProvider, (_, _) {});
      unawaited(
        c.read(playerQueueProvider.notifier).playQueue(<Track>[_track('a')]),
      );
      await Future<void>.delayed(Duration.zero);
      expect(keep.read()?.kind, NowPlayingKind.nasheed);
      expect(keep.read()?.label, 'Track a');
      await keep.read()!.stop();
      await Future<void>.delayed(Duration.zero);
      expect(keep.read(), isNull);
    });

    test('shows a naat reading and can pause and resume it', () async {
      final _HeldVoice v = _HeldVoice();
      final ProviderContainer c = await _container(v);
      final ProviderSubscription<NowPlaying?> keep =
          c.listen(nowPlayingProvider, (_, _) {});
      unawaited(
        c.read(naatRecitalProvider.notifier).play(<String>['a', 'b'], 'ar'),
      );
      await Future<void>.delayed(Duration.zero);
      expect(keep.read()?.kind, NowPlayingKind.naat);
      expect(keep.read()?.playing, isTrue);
      await keep.read()!.pause();
      expect(keep.read()?.playing, isFalse); // still there, offers Resume
      await keep.read()!.stop();
      expect(keep.read(), isNull);
    });
  });

  group('one sound at a time', () {
    test('a nasheed starting stops a naat reading', () async {
      final ProviderContainer c = await _container(_HeldVoice());
      final ProviderSubscription<NowPlaying?> keep =
          c.listen(nowPlayingProvider, (_, _) {});
      c.listen(soundCoordinatorProvider, (_, _) {});
      unawaited(
        c.read(naatRecitalProvider.notifier).play(<String>['a', 'b'], 'ar'),
      );
      await Future<void>.delayed(Duration.zero);
      expect(keep.read()?.kind, NowPlayingKind.naat);
      unawaited(
        c.read(playerQueueProvider.notifier).playQueue(<Track>[_track('a')]),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(keep.read()?.kind, NowPlayingKind.nasheed);
      expect(c.read(naatRecitalProvider).playing, isFalse);
      expect(c.read(naatRecitalProvider).index, -1);
    });

    test('a naat reading starting stops a nasheed', () async {
      final ProviderContainer c = await _container(_HeldVoice());
      final ProviderSubscription<NowPlaying?> keep =
          c.listen(nowPlayingProvider, (_, _) {});
      c.listen(soundCoordinatorProvider, (_, _) {});
      unawaited(
        c.read(playerQueueProvider.notifier).playQueue(<Track>[_track('a')]),
      );
      await Future<void>.delayed(Duration.zero);
      expect(keep.read()?.kind, NowPlayingKind.nasheed);
      unawaited(
        c.read(naatRecitalProvider.notifier).play(<String>['a', 'b'], 'ar'),
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(keep.read()?.kind, NowPlayingKind.naat);
      expect(c.read(playerQueueProvider).playing, isFalse);
    });
  });

  group('the floating chip', () {
    Future<(ProviderContainer, GoRouter)> pump(WidgetTester tester) async {
      final _HeldVoice v = _HeldVoice();
      final ProviderContainer c = await _container(v);
      final GoRouter router = GoRouter(
        routes: <RouteBase>[
          GoRoute(path: '/', builder: (_, _) => const Text('home')),
          GoRoute(path: '/other', builder: (_, _) => const Text('other')),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: c,
          child: MaterialApp.router(
            routerConfig: router,
            builder: (BuildContext context, Widget? child) => Stack(
              children: <Widget>[
                Positioned.fill(child: child ?? const SizedBox.shrink()),
                Positioned.fill(child: NowPlayingChip(router: router)),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      return (c, router);
    }

    testWidgets('hides where it started, shows elsewhere, stop ends it',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final (ProviderContainer c, GoRouter router) = await pump(tester);

      unawaited(
        c.read(naatRecitalProvider.notifier).play(<String>['a', 'b'], 'ar'),
      );
      await tester.pump();
      await tester.pump();
      expect(c.read(nowPlayingProvider), isNotNull);
      // On the screen that started it: no chip.
      expect(find.text('Naat reading'), findsNothing);

      router.go('/other');
      await tester.pumpAndSettle();
      expect(find.text('Naat reading'), findsOneWidget);
      expect(find.bySemanticsLabel('Stop'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.stop_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Naat reading'), findsNothing);
      expect(c.read(nowPlayingProvider), isNull);
    });

    testWidgets('tapping the words goes back to where it started',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final (ProviderContainer c, GoRouter router) = await pump(tester);

      unawaited(
        c.read(naatRecitalProvider.notifier).play(<String>['a', 'b'], 'ar'),
      );
      await tester.pump();
      await tester.pump();
      expect(c.read(nowPlayingProvider), isNotNull);
      router.go('/other');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Naat reading'));
      await tester.pumpAndSettle();
      // Back where it started, and the chip steps aside.
      expect(find.text('Naat reading'), findsNothing);
    });

    testWidgets('sees a pushed screen and returns to it',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final (ProviderContainer c, GoRouter router) = await pump(tester);

      unawaited(
        c.read(naatRecitalProvider.notifier).play(<String>['a', 'b'], 'ar'),
      );
      await tester.pump();
      await tester.pump();
      unawaited(router.push('/other'));
      await tester.pumpAndSettle();
      expect(find.text('Naat reading'), findsOneWidget);
      await tester.tap(find.text('Naat reading'));
      await tester.pumpAndSettle();
      // Back on the screen that started it, and the chip steps aside.
      expect(find.text('Naat reading'), findsNothing);
    });
  });
}
