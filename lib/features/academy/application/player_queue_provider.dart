/// Player queue provider — reuses the production audio backend.
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/audioplayers_ayah_player.dart';
import '../domain/recitation_audio.dart' show AyahAudioPlayer;
import '../data/player_sources_pack.dart';
import '../data/player_verified_pack.dart';
import '../domain/player.dart';
import 'package:ar_rayaan/features/academy/data/player_catalog_pack.dart';

final playerCatalogProvider = FutureProvider<Catalog?>((Ref ref) async {
  final Catalog? base = await PlayerCatalogPack.load();
  final List<Track> extra = await PlayerVerifiedPack.load();
  if (base == null) return extra.isEmpty ? null : Catalog(extra);
  return Catalog(<Track>[...base.tracks, ...extra]);
});

/// Approved YouTube / Spotify sources, by catalogue track id.
final playerSourcesProvider =
    FutureProvider<Map<String, TrackSources>>((Ref ref) async {
  final Map<String, TrackSources> base = await PlayerSourcesPack.load();
  final List<Track> extra = await PlayerVerifiedPack.load();
  return <String, TrackSources>{
    ...base,
    ...PlayerVerifiedPack.sourcesOf(extra),
  };
});

class PlayerQueueNotifier extends StateNotifier<PlayerQueue> {
  PlayerQueueNotifier(this._audio) : super(const PlayerQueue());

  final AyahAudioPlayer _audio;

  Future<void> playQueue(List<Track> tracks, {String? name}) async {
    // Never queue entries with no audio file: they would play silence.
    final List<Track> playable =
        tracks.where((Track t) => t.hasAudio).toList();
    if (playable.isEmpty) return;
    state = PlayerQueue(tracks: playable, index: 0, playlistName: name);
    await _playCurrent();
  }

  Future<void> enqueue(Track t) async {
    if (!t.hasAudio) return;
    final bool was = state.playing;
    state = state.enqueue(t).withPlaying(was);
    if (state.index == state.tracks.length - 1 && state.tracks.length == 1) {
      await _playCurrent();
    }
  }

  Future<void> playNext(Track t) async {
    if (!t.hasAudio) return;
    state = state.playNext(t).withPlaying(state.playing);
  }

  Future<void> reorder(int from, int to) async {
    state = state.reorder(from, to).withPlaying(state.playing);
  }

  Future<void> skipNext() async {
    final PlayerQueue n = state.next();
    if (!identical(n, state)) {
      state = n.withPlaying(state.playing);
      await _playCurrent();
    }
  }

  Future<void> skipPrevious() async {
    final PlayerQueue p = state.previous();
    if (!identical(p, state)) {
      state = p.withPlaying(state.playing);
      await _playCurrent();
    }
  }

  /// Pause keeps the queue position; resume re-plays the current track.
  Future<void> pause() async {
    state = state.withPlaying(false);
    await _audio.stop();
  }

  /// Stops and keeps the queue (the full player still shows it).
  Future<void> stop() => pause();

  Future<void> resume() async {
    await _playCurrent();
  }

  Future<void> _playCurrent() async {
    final Track? t = state.current;
    if (t == null || !t.hasAudio) return;
    final int at = state.index;
    state = state.withPlaying(true);
    try {
      await _audio.play(t.audioUrl);
    } catch (_) {
      if (mounted) state = state.withPlaying(false);
      rethrow;
    }
    // The track finished (or was stopped): it is no longer sounding unless
    // a different track has started in the meantime.
    if (mounted && state.index == at) state = state.withPlaying(false);
  }
}

final playerQueueProvider =
    StateNotifierProvider<PlayerQueueNotifier, PlayerQueue>((Ref ref) {
  return PlayerQueueNotifier(AudioplayersAyahPlayer());
});
