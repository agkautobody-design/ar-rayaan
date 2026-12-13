/// What is making sound right now, in one place.
///
/// The floating "now playing" chip reads this so a person can always stop,
/// pause or go back to whatever is playing, on any screen: Qur'an
/// recitation, nasheeds, naat readings, khutbahs, hadith and stories read
/// aloud, linked streams and the adhan.
///
/// Pure Riverpod: it only watches the existing players and forwards
/// commands to them. It never plays anything itself.
library;

import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../features/academy/application/naat_recital.dart';
import '../../../features/academy/application/player_queue_provider.dart';
import '../../../features/academy/application/recitation_player_provider.dart';
import '../../../features/academy/application/stream_player_provider.dart';
import '../../../features/academy/domain/player.dart' show PlayerQueue;
import '../../../features/stories/application/story_narrator.dart';
import 'sound_services.dart';

enum NowPlayingKind { recitation, nasheed, naat, reading, stream, adhan }

class NowPlaying {
  const NowPlaying({
    required this.kind,
    required this.label,
    required this.playing,
    required this.canPause,
    required this.pause,
    required this.resume,
    required this.stop,
  });

  final NowPlayingKind kind;

  /// Short, plain words for what it is ("Qur'an recitation", a track title).
  final String label;

  /// True while sounding; false while paused (the chip then offers Resume).
  final bool playing;
  final bool canPause;
  final Future<void> Function() pause;
  final Future<void> Function() resume;
  final Future<void> Function() stop;
}

/// The player the person most recently set going and that is still active
/// (sounding, or paused and resumable). Null when nothing is.
final Provider<NowPlaying?> nowPlayingProvider = Provider<NowPlaying?>((
  Ref ref,
) {
  final RecitationPlaybackState rec = ref.watch(recitationPlayerProvider);
  final PlayerQueue q = ref.watch(playerQueueProvider);
  final RecitalState naat = ref.watch(naatRecitalProvider);
  final NarratorState narr = ref.watch(storyNarratorProvider);
  final StreamQueue streams = ref.watch(streamQueueProvider);
  final bool adhan = ref.watch(adhanServiceProvider);

  final List<NowPlaying> active = <NowPlaying>[];

  if (rec.playing || (rec.paused && !rec.finished)) {
    final RecitationPlayerNotifier n =
        ref.read(recitationPlayerProvider.notifier);
    active.add(
      NowPlaying(
        kind: NowPlayingKind.recitation,
        label: 'Qur’an recitation',
        playing: rec.playing,
        canPause: true,
        pause: n.pause,
        resume: n.resume,
        stop: n.stop,
      ),
    );
  }
  if (q.playing && q.current != null) {
    final PlayerQueueNotifier n = ref.read(playerQueueProvider.notifier);
    active.add(
      NowPlaying(
        kind: NowPlayingKind.nasheed,
        label: q.current!.title,
        playing: true,
        canPause: true,
        pause: n.pause,
        resume: n.resume,
        stop: n.stop,
      ),
    );
  }
  if (naat.playing || naat.index >= 0) {
    final NaatRecital n = ref.read(naatRecitalProvider.notifier);
    active.add(
      NowPlaying(
        kind: NowPlayingKind.naat,
        label: 'Naat reading',
        playing: naat.playing,
        canPause: true,
        pause: n.pause,
        resume: n.resume,
        stop: n.stop,
      ),
    );
  }
  if (narr.status != NarratorStatus.idle) {
    final StoryNarrator n = ref.read(storyNarratorProvider.notifier);
    active.add(
      NowPlaying(
        kind: NowPlayingKind.reading,
        label: 'Reading aloud',
        playing: narr.status == NarratorStatus.playing,
        canPause: true,
        pause: n.pause,
        resume: () => n.toggle(narr.text),
        stop: n.stop,
      ),
    );
  }
  if (!streams.isEmpty) {
    final StreamQueueNotifier n = ref.read(streamQueueProvider.notifier);
    active.add(
      NowPlaying(
        kind: NowPlayingKind.stream,
        label: streams.current?.title ?? 'Playing',
        playing: true,
        canPause: false,
        pause: () async {},
        resume: () async {},
        stop: () async => n.stop(),
      ),
    );
  }
  if (adhan) {
    final AdhanService n = ref.read(adhanServiceProvider.notifier);
    active.add(
      NowPlaying(
        kind: NowPlayingKind.adhan,
        label: 'Adhan',
        playing: true,
        canPause: false,
        pause: () async {},
        resume: () async {},
        stop: n.stop,
      ),
    );
  }

  if (active.isEmpty) return null;
  // Something sounding wins over something merely paused.
  for (final NowPlaying p in active) {
    if (p.playing) return p;
  }
  return active.first;
});

/// Stops every player. Used by the chip's stop button so one tap ends all
/// sound, whichever screen the person is on.
Future<void> stopEverything(WidgetRef ref) async {
  await Future.wait(<Future<void>>[
    ref.read(recitationPlayerProvider.notifier).stop(),
    ref.read(playerQueueProvider.notifier).stop(),
    ref.read(naatRecitalProvider.notifier).stop(),
    ref.read(storyNarratorProvider.notifier).stop(),
    Future<void>.sync(() => ref.read(streamQueueProvider.notifier).stop()),
    ref.read(adhanServiceProvider.notifier).stop(),
  ].map((Future<void> f) => f.catchError((_) {})));
}

/// One sound at a time, across every kind: when one starts, the others stop.
/// (Read-aloud and recitation already hand over to each other by pausing; this
/// covers nasheeds, naat readings, streams and the adhan.) Watched by the
/// floating chip, so it is alive for the whole app.
final Provider<void> soundCoordinatorProvider = Provider<void>((Ref ref) {
  Future<void> stopOthers(NowPlayingKind started) async {
    final List<Future<void>> stops = <Future<void>>[
      if (started != NowPlayingKind.recitation &&
          started != NowPlayingKind.reading)
        ref.read(recitationPlayerProvider.notifier).stop(),
      if (started != NowPlayingKind.nasheed)
        ref.read(playerQueueProvider.notifier).stop(),
      if (started != NowPlayingKind.naat)
        ref.read(naatRecitalProvider.notifier).stop(),
      if (started != NowPlayingKind.reading &&
          started != NowPlayingKind.recitation)
        ref.read(storyNarratorProvider.notifier).stop(),
      if (started != NowPlayingKind.stream)
        Future<void>.sync(() => ref.read(streamQueueProvider.notifier).stop()),
      if (started != NowPlayingKind.adhan)
        ref.read(adhanServiceProvider.notifier).stop(),
    ];
    await Future.wait(stops.map((Future<void> f) => f.catchError((_) {})));
  }

  ref.listen<RecitationPlaybackState>(recitationPlayerProvider, (
    RecitationPlaybackState? a,
    RecitationPlaybackState b,
  ) {
    if (b.playing && !(a?.playing ?? false)) {
      unawaited(stopOthers(NowPlayingKind.recitation));
    }
  });
  ref.listen<PlayerQueue>(playerQueueProvider, (PlayerQueue? a, PlayerQueue b) {
    if (b.playing && !(a?.playing ?? false)) {
      unawaited(stopOthers(NowPlayingKind.nasheed));
    }
  });
  ref.listen<RecitalState>(naatRecitalProvider, (RecitalState? a, RecitalState b) {
    if (b.playing && !(a?.playing ?? false)) {
      unawaited(stopOthers(NowPlayingKind.naat));
    }
  });
  ref.listen<NarratorState>(storyNarratorProvider, (
    NarratorState? a,
    NarratorState b,
  ) {
    final bool was = a?.status == NarratorStatus.playing;
    if (b.status == NarratorStatus.playing && !was) {
      unawaited(stopOthers(NowPlayingKind.reading));
    }
  });
  ref.listen<StreamQueue>(streamQueueProvider, (StreamQueue? a, StreamQueue b) {
    if (!b.isEmpty && (a == null || a.isEmpty)) {
      unawaited(stopOthers(NowPlayingKind.stream));
    }
  });
  ref.listen<bool>(adhanServiceProvider, (bool? a, bool b) {
    if (b && !(a ?? false)) unawaited(stopOthers(NowPlayingKind.adhan));
  });
});
