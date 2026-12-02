/// Letter audio — "Hear it" plays each letter's example ayah.
///
/// Real recorded recitation only (Al-Husary, per-ayah files from the same
/// host the reader uses); nothing is synthesised. One path on every platform,
/// through the shared [AudioFileStore] (files on the phone, Cache Storage in
/// the browser):
///   1. a copy already kept on the device plays with no network;
///   2. otherwise, online, the ayah is kept (so it replays offline) and then
///      played from that copy;
///   3. if it cannot be kept (browser blocks site data, disk full), that same
///      ayah is streamed, as before;
///   4. offline and not kept yet: [LetterAudioOffline] is thrown so the screen
///      can say the sound needs the internet the first time.
library;

import 'package:flutter/foundation.dart' show visibleForTesting;

import '../../../app/core/online_status.dart';
import '../../downloads/data/audio_file_store.dart';
import '../../downloads/data/audio_file_store_platform.dart';
import '../data/audioplayers_ayah_player.dart';
import '../domain/letters_data.dart';
import '../domain/recitation_audio.dart';

/// Thrown when a letter sound is not on the device yet and there is no
/// connection to fetch it.
class LetterAudioOffline implements Exception {
  const LetterAudioOffline();

  @override
  String toString() =>
      'LetterAudioOffline: the sound needs the internet the first time';
}

class LetterAudioProvider {
  LetterAudioProvider._()
    : _store = null,
      _player = null,
      _playerFactory = AudioplayersAyahPlayer.new;

  /// For tests: fakes for the store and the player.
  @visibleForTesting
  LetterAudioProvider.forTest({
    required AudioFileStore store,
    required AyahAudioPlayer player,
  }) : _store = store,
       _player = player,
       _playerFactory = null;

  static final LetterAudioProvider instance = LetterAudioProvider._();

  AudioFileStore? _store;
  AyahAudioPlayer? _player;
  final AyahAudioPlayer Function()? _playerFactory;
  bool _busy = false;

  AudioFileStore get _s => _store ??= createPlatformAudioStore();
  AyahAudioPlayer get _p => _player ??= _playerFactory!();

  /// The pack letter sounds come from. Never changes with the reader's
  /// reciter setting: the letter lessons always use this one voice.
  static const ReciterPack pack = ReciterPack.alHusary;

  /// What to hand the player for [letter]: a stored copy, a freshly kept
  /// copy, or the ayah's own URL to stream. Throws [LetterAudioOffline].
  Future<String> resolve(LetterEntry letter) async {
    final AyahRef ref = letter.exampleAyah;
    final AudioFileStore store = _s;
    final String? kept = await store.playable(pack, ref);
    if (kept != null) return kept;
    if (deviceReportsOnline == false) throw const LetterAudioOffline();
    if (store.supported) {
      final SaveOutcome o = await store.save(pack, ref);
      if (o == SaveOutcome.stored) {
        final String? now = await store.playable(pack, ref);
        if (now != null) return now;
      }
    }
    return pack.ayahUrl(ref);
  }

  Future<void> play(LetterEntry letter) async {
    if (_busy) {
      await _p.stop();
    }
    _busy = true;
    try {
      final String source = await resolve(letter);
      await _p.play(source);
    } finally {
      _busy = false;
    }
  }
}

/// How a "save letter sounds" run ended.
class LetterSoundsResult {
  const LetterSoundsResult({
    required this.saved,
    required this.total,
    this.cancelled = false,
    this.stoppedBecause,
  });

  /// Sounds now on the device (already there + newly kept).
  final int saved;
  final int total;
  final bool cancelled;

  /// Plain-words reason when it stopped early, else null.
  final String? stoppedBecause;

  bool get complete => saved >= total && !cancelled;
}

/// The distinct example ayat of the 28 letters, in letter order.
List<AyahRef> letterSoundRefs([List<LetterEntry>? letters]) {
  final Set<AyahRef> seen = <AyahRef>{};
  final List<AyahRef> out = <AyahRef>[];
  for (final LetterEntry l in letters ?? kHijaiLetters) {
    if (seen.add(l.exampleAyah)) out.add(l.exampleAyah);
  }
  return out;
}

/// Keeps every letter's example ayah on the device, one at a time (a few
/// small files). Never throws. Stops when [cancelled] says so, when the
/// device is offline, out of room, or after [maxFailures] failures in a row.
Future<LetterSoundsResult> saveLetterSounds({
  required AudioFileStore store,
  required void Function(int done, int total) onProgress,
  required bool Function() cancelled,
  List<LetterEntry>? letters,
  int maxFailures = 3,
}) async {
  final List<AyahRef> refs = letterSoundRefs(letters);
  final int total = refs.length;
  if (!store.supported) {
    return LetterSoundsResult(
      saved: 0,
      total: total,
      stoppedBecause:
          'This browser cannot keep files (a private window or blocked site '
          'data). The sounds will keep streaming instead.',
    );
  }
  final Set<String> have = await store.storedFiles(LetterAudioProvider.pack);
  int saved = refs.where((AyahRef r) => have.contains(r.fileName)).length;
  onProgress(saved, total);
  int failures = 0;
  for (final AyahRef r in refs) {
    if (have.contains(r.fileName)) continue;
    if (cancelled()) {
      return LetterSoundsResult(saved: saved, total: total, cancelled: true);
    }
    if (deviceReportsOnline == false) {
      return LetterSoundsResult(
        saved: saved,
        total: total,
        stoppedBecause: 'You are offline. Connect, then tap Save again.',
      );
    }
    final SaveOutcome o = await store.save(LetterAudioProvider.pack, r);
    if (cancelled()) {
      if (o == SaveOutcome.stored) saved++;
      return LetterSoundsResult(saved: saved, total: total, cancelled: true);
    }
    if (o == SaveOutcome.stored) {
      saved++;
      failures = 0;
      onProgress(saved, total);
    } else if (o == SaveOutcome.storageFull) {
      return LetterSoundsResult(
        saved: saved,
        total: total,
        stoppedBecause: 'This device is out of space. Free some room, then '
            'tap Save again.',
      );
    } else if (++failures >= maxFailures) {
      return LetterSoundsResult(
        saved: saved,
        total: total,
        stoppedBecause: 'Could not download. Check your connection, then '
            'tap Save again.',
      );
    }
  }
  return LetterSoundsResult(saved: saved, total: total);
}
