import 'dart:async';
import 'dart:typed_data';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../features/academy/application/recitation_player_provider.dart'
    show RecitationPlaybackState, recitationPlayerProvider;
import '../../../features/academy/domain/recitation_audio.dart'
    show AyahRange, AyahRef, PlaybackEvent, RecitationPlanEngine;
import '../providers.dart' show sharedPreferencesProvider;
import 'natural_voice.dart';
import 'voice_book.dart';
import 'voice_picker.dart';

/// Sound in Ar-Rayaan (Founder directive: "the whole app needs to be
/// communicative verbally"):
///
/// * [AmbientService] — gentle soundscape on Splash & NOOR (off-switch in
///   Settings, per the locked splash artwork).
/// * [AdhanService] — real Mecca adhan (MIT-licensed Muezzin recording)
///   playable from Prayer Times.
/// * [RecitationService] — real reciter audio (the reciter the person
///   picked) streamed per ayah, on the one shared recitation engine. Never AI-generated voices for Qur'an.
/// * [SpeechService] — device voices (flutter_tts) read English content
///   aloud: NOOR, Hādi answers, du'a translations.
///
/// Every platform call is wrapped so widget tests (no plugins) never fail.

// ---------------------------------------------------------------------------
// Settings — persisted "Sound can be turned off in settings" (locked splash).
// ---------------------------------------------------------------------------

class SoundSettings {
  const SoundSettings({required this.ambient});

  final bool ambient;

  SoundSettings copyWith({bool? ambient}) =>
      SoundSettings(ambient: ambient ?? this.ambient);
}

class SoundSettingsController extends Notifier<SoundSettings> {
  static const String _ambientKey = 'ar.sound.ambient';

  @override
  SoundSettings build() {
    _load();
    return const SoundSettings(ambient: true);
  }

  Future<void> _load() async {
    try {
      final bool? v = await SharedPreferencesAsync().getBool(_ambientKey);
      if (v != null) state = SoundSettings(ambient: v);
    } catch (_) {}
  }

  Future<void> setAmbient(bool value) async {
    state = state.copyWith(ambient: value);
    try {
      await SharedPreferencesAsync().setBool(_ambientKey, value);
    } catch (_) {}
  }
}

final NotifierProvider<SoundSettingsController, SoundSettings>
soundSettingsProvider =
    NotifierProvider<SoundSettingsController, SoundSettings>(
      SoundSettingsController.new,
    );

/// Creates an [AudioPlayer] without crashing plugin-less environments
/// (widget tests): audioplayers initializes its global scope asynchronously
/// and reports MissingPluginException on the zone, outside any try/catch.
AudioPlayer? _tryCreatePlayer() {
  AudioPlayer? player;
  runZonedGuarded(() => player = AudioPlayer(), (_, _) {});
  return player;
}

/// Runs a platform audio call fire-and-forget: errors are swallowed and
/// no timers are created (future.timeout would trip the widget-test
/// "timers pending" invariant).
void _swallow(Future<dynamic> future) {
  future.then((_) {}, onError: (_) {}).ignore();
}

// ---------------------------------------------------------------------------
// Ambient soundscape (Splash & NOOR). Web autoplay requires a user gesture,
// so playback arms on [unlock] (first tap anywhere in the app).
// ---------------------------------------------------------------------------

class AmbientService {
  AudioPlayer? _player;
  bool _unlocked = false;
  int _requests = 0;
  bool _enabled = true;
  bool _playing = false;

  void setEnabled(bool enabled) {
    _enabled = enabled;
    _sync();
  }

  /// First user gesture unlocks web audio.
  void unlock() {
    _unlocked = true;
    _sync();
  }

  /// A screen that wants ambience calls [request] on entry and [release]
  /// on exit (reference-counted so navigation doesn't flicker the audio).
  void request() {
    _requests++;
    _sync();
  }

  void release() {
    if (_requests > 0) _requests--;
    _sync();
  }

  void _sync() {
    final bool want = _unlocked && _enabled && _requests > 0;
    if (want && !_playing) {
      _playing = true;
      _play();
    } else if (!want && _playing) {
      _playing = false;
      _stop();
    }
  }

  void _play() {
    _player ??= _tryCreatePlayer();
    final AudioPlayer? player = _player;
    if (player == null) {
      _playing = false;
      return;
    }
    _swallow(
      Future(() async {
        try {
          unawaited(player.setReleaseMode(ReleaseMode.loop));
          await player.setVolume(0.45);
          await player.play(AssetSource('audio/ambient.mp3'));
        } catch (_) {
          _playing = false;
        }
      }),
    );
  }

  void _stop() {
    final AudioPlayer? player = _player;
    if (player != null) _swallow(player.stop());
  }
}

final Provider<AmbientService> ambientServiceProvider =
    Provider<AmbientService>((Ref ref) {
      final AmbientService service = AmbientService();
      ref.onDispose(() => service._stop());
      return service;
    });

/// Mixin for screens that host the ambient soundscape (Splash, NOOR).
mixin AmbientHost<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  AmbientService? _ambient;

  @override
  void initState() {
    super.initState();
    // Captured here: ref is no longer readable once dispose begins.
    final AmbientService service = ref.read(ambientServiceProvider);
    service.request();
    _ambient = service;
  }

  @override
  void dispose() {
    _ambient?.release();
    super.dispose();
  }
}

// ---------------------------------------------------------------------------
// Adhan — real Mecca recording, bundled. Played on demand from Prayer Times.
// ---------------------------------------------------------------------------

class AdhanService extends Notifier<bool> {
  AudioPlayer? _player;

  @override
  bool build() => false; // true while playing

  Future<void> toggle() async => state ? stop() : play();

  /// Start the adhan for a prayer-time alert. Never stops one that is
  /// already playing (the user may have pressed play themselves).
  Future<void> playAdhan() async {
    if (state) return;
    await play();
  }

  Future<void> play() async {
    _player ??= _tryCreatePlayer();
    final AudioPlayer? player = _player;
    if (player == null) return;
    state = true; // optimistic; resets on completion or failure
    _swallow(
      Future(() async {
        try {
          await player.stop();
          await player.play(AssetSource('audio/adhan_mecca.mp3'));
        } catch (_) {
          state = false;
        }
      }),
    );
    _swallow(player.onPlayerComplete.first.then((_) => state = false));
  }

  Future<void> stop() async {
    state = false;
    final AudioPlayer? player = _player;
    if (player != null) _swallow(player.stop());
  }
}

final NotifierProvider<AdhanService, bool> adhanServiceProvider =
    NotifierProvider<AdhanService, bool>(AdhanService.new);

// ---------------------------------------------------------------------------
// Qur'an recitation — chosen reciter, streamed per ayah (everyayah.com).
// ---------------------------------------------------------------------------

class RecitationState {
  const RecitationState({required this.surah, required this.ayah});

  final int surah;
  final int ayah;

  static const RecitationState idle = RecitationState(surah: 0, ayah: 0);

  bool get isIdle => surah == 0;
}

/// Ayah counts of the 114 surahs (standard Madani numbering, matches Tanzil).
const List<int> kSurahAyahCounts = <int>[
  7, 286, 200, 176, 120, 165, 206, 75, 129, 109, //
  123, 111, 43, 52, 99, 128, 111, 110, 98, 135, //
  112, 78, 118, 64, 77, 227, 93, 88, 69, 60, //
  34, 30, 73, 54, 45, 83, 182, 88, 75, 85, //
  54, 53, 89, 59, 37, 35, 38, 29, 18, 45, //
  60, 49, 62, 55, 78, 96, 29, 22, 24, 13, //
  14, 11, 11, 18, 12, 12, 30, 52, 52, 44, //
  28, 28, 20, 56, 40, 31, 50, 40, 46, 42, //
  29, 19, 36, 25, 22, 17, 19, 26, 30, 20, //
  15, 21, 11, 8, 8, 19, 5, 8, 8, 11, //
  11, 8, 3, 9, 5, 4, 7, 3, 6, 3, //
  5, 4, 5, 6,
];

int globalAyahNumber(int surah, int ayah) {
  int offset = 0;
  for (int i = 0; i < surah - 1; i++) {
    offset += kSurahAyahCounts[i];
  }
  return offset + ayah;
}

/// Qur'an recitation for single-ayah taps. There is ONE audio engine for
/// recitation, [recitationPlayerProvider]: this class is a thin command
/// facade over it ("play from this ayah to the end of the surah") that
/// mirrors which ayah the engine is on, so a second player can never talk
/// over the first and the same reciter, speed and cache apply everywhere.
class RecitationService extends Notifier<RecitationState> {
  @override
  RecitationState build() {
    ref.listen<RecitationPlaybackState>(recitationPlayerProvider, (
      RecitationPlaybackState? prev,
      RecitationPlaybackState next,
    ) {
      if (next.failed || next.finished) {
        state = RecitationState.idle;
        return;
      }
      final bool active = next.playing || next.paused;
      if (active && next.eventIndex < next.plan.length) {
        final AyahRef r = next.plan[next.eventIndex].ref;
        state = RecitationState(surah: r.surah, ayah: r.ayah);
      } else if (!active && (prev?.playing ?? false)) {
        state = RecitationState.idle;
      }
    });
    return RecitationState.idle;
  }

  bool isPlaying(int surah, int ayah) =>
      state.surah == surah && state.ayah == ayah;

  Future<void> toggle(int surah, int ayah) async {
    if (isPlaying(surah, ayah)) {
      await stop();
    } else {
      await play(surah, ayah);
    }
  }

  /// Recite [ayah] and carry on to the end of [surah] (continuous
  /// listening), on the shared engine.
  Future<void> play(int surah, int ayah) async {
    if (surah < 1 || surah > kSurahAyahCounts.length) return;
    final int last = kSurahAyahCounts[surah - 1];
    if (ayah < 1 || ayah > last) return;
    state = RecitationState(surah: surah, ayah: ayah);
    final List<PlaybackEvent> plan = RecitationPlanEngine.buildPlan(
      range: AyahRange.withinSurah(
        surah: surah,
        fromAyah: ayah,
        toAyah: last,
      ).refs,
      perAyahRepeat: 1,
      gapMs: 0,
      loopRange: 1,
    );
    _swallow(ref.read(recitationPlayerProvider.notifier).playPlan(plan));
  }

  Future<void> stop() async {
    state = RecitationState.idle;
    _swallow(ref.read(recitationPlayerProvider.notifier).stop());
  }
}

final NotifierProvider<RecitationService, RecitationState>
recitationServiceProvider =
    NotifierProvider<RecitationService, RecitationState>(RecitationService.new);

// ---------------------------------------------------------------------------
// Speech — device voices read English content aloud (NOOR, Hādi, du'as).
// ---------------------------------------------------------------------------

/// The real natural-voice player: plays the relay's mp3 on the platform player.
class _PlayerSink implements NaturalAudioSink {
  AudioPlayer? _player;
  Completer<void>? _done;
  StreamSubscription<void>? _sub;

  @override
  Future<bool> play(Uint8List bytes) async {
    _player ??= _tryCreatePlayer();
    final AudioPlayer? p = _player;
    if (p == null) return false;
    final Completer<void> done = Completer<void>();
    _done = done;
    try {
      await _sub?.cancel();
      _sub = p.onPlayerComplete.listen((_) {
        if (!done.isCompleted) done.complete();
      });
      await p.setReleaseMode(ReleaseMode.release);
      await p.play(BytesSource(bytes, mimeType: 'audio/mpeg'));
      // A clip that never reports its end must not hold the voice forever.
      await done.future.timeout(const Duration(minutes: 3));
      return true;
    } catch (_) {
      if (!done.isCompleted) done.complete();
      return false;
    }
  }

  @override
  Future<void> stop() async {
    final Completer<void>? d = _done;
    if (d != null && !d.isCompleted) d.complete();
    final AudioPlayer? p = _player;
    if (p != null) _swallow(p.stop());
  }
}

class SpeechService {
  SpeechService([
    SharedPreferences? prefs,
    NaturalVoiceClient? natural,
    NaturalAudioSink? sink,
  ])  : book = VoiceBook(prefs),
        naturalVoice = natural,
        _sink = sink;

  /// The person's voice choices (which voice, speed, Arabic).
  final VoiceBook book;

  /// The relay client for the natural voices, or null when there is none.
  final NaturalVoiceClient? naturalVoice;
  NaturalAudioSink? _sink;

  /// True when natural voices are built in and the person has not turned them
  /// off (the Settings switch only shows when this feature exists).
  bool get naturalAvailable =>
      (naturalVoice?.configured ?? false) && book.naturalVoice;
  FlutterTts? _tts;
  bool _busy = false;
  int _gen = 0;

  FlutterTts get _engine => _tts ??= FlutterTts();

  /// True while something is being read aloud.
  bool get isSpeaking => _busy;

  /// Every English and Arabic voice this device has, labelled for a person.
  Future<List<VoiceOption>> voiceOptions() async {
    try {
      return await book.options(_engine);
    } catch (_) {
      return <VoiceOption>[];
    }
  }

  /// Whether this phone has a voice that is clearly the right gender for
  /// [profile], so "automatic" will not fall back to the default voice.
  Future<bool> hasMatchingVoice(VoiceProfile profile) async {
    try {
      return VoicePicker.hasMatching(await book.rawVoices(_engine), profile);
    } catch (_) {
      return true; // cannot tell: say nothing
    }
  }

  /// Plays [text] in one specific voice, to audition it. Not saved.
  Future<void> sample(VoiceOption option, String text) async {
    try {
      final FlutterTts tts = _engine;
      _gen++;
      await tts.stop();
      await tts.awaitSpeakCompletion(true);
      await book.applyOption(tts, option);
      await tts.speak(text);
    } catch (_) {}
  }

  /// Strips what a voice should not read out: markdown marks, links and the
  /// in-app jump tags.
  static String clean(String text) => text
      .replaceAll(RegExp(r'\[GO:[^\]]*\]'), ' ')
      .replaceAll(RegExp(r'https?://\S+'), ' ')
      .replaceAll(RegExp(r'[*_`#>]+'), ' ')
      .replaceAll(RegExp(r'[ \t]+'), ' ')
      .trim();

  /// Speaks [text] in the guide's voice. Resolves when it has finished or has
  /// been stopped. Arabic stretches go to an Arabic voice when there is one.
  ///
  /// With the natural voices built in (and on), Hādi's and Wasia's English
  /// goes to the voice relay and the audio is played here; anything that goes
  /// wrong, or text with Arabic in it, is read by the device voice as before.
  /// A caller that must not send the text to a third party (a child's
  /// conversation) passes `natural: false`.
  Future<void> speak(String text,
      {VoiceProfile profile = VoiceProfile.neutral,
      bool natural = true,
      bool arabicNatural = false}) async {
    final String t = clean(text);
    if (t.isEmpty) return;
    final int gen = ++_gen;
    if (natural && naturalAvailable) unawaited(naturalVoice?.warmUp() ?? Future<void>.value());
    // Arabic stretches go to an Arabic device voice; only the English runs may
    // go to the natural voice. Lessons mix the two ("Alif (ا) is a door"), so
    // the English around the Arabic still sounds natural.
    List<SpeechRun> runs = book.readArabic
        ? SpeechRuns.split(t)
        : <SpeechRun>[SpeechRun(t, false)];
    if (runs.isEmpty) runs = <SpeechRun>[SpeechRun(t, false)];
    bool stopped = false;
    // The next run's first chunk is fetched while the current run plays, so
    // the English and Arabic pieces of one line join without a wait.
    final Map<int, Future<Uint8List?>> ahead = <int, Future<Uint8List?>>{};
    void prefetch(int i) {
      if (i >= runs.length || ahead.containsKey(i)) return;
      final SpeechRun n = runs[i];
      if ((n.arabic && !arabicNatural) || !natural || !naturalAvailable) return;
      final List<String>? c = NaturalVoiceClient.chunks(n.text);
      final NaturalVoiceClient? relay = naturalVoice;
      if (relay == null || c == null || c.isEmpty) return;
      ahead[i] = relay.fetch(profile, c.first, arabic: n.arabic);
    }

    try {
      prefetch(0);
      for (int i = 0; i < runs.length; i++) {
        final SpeechRun r = runs[i];
        if (gen != _gen) break;
        prefetch(i + 1);
        String rest = r.text;
        if ((!r.arabic || arabicNatural) && natural && naturalAvailable) {
          _busy = true;
          try {
            rest = await _speakNatural(r.text, profile, gen,
                    arabic: r.arabic, first: ahead[i]) ??
                '';
          } catch (_) {
            rest = r.text;
          }
          if (rest.isEmpty || gen != _gen) continue;
        }
        final FlutterTts tts = _engine;
        await tts.awaitSpeakCompletion(true);
        if (!stopped) {
          if (_busy) await tts.stop();
          stopped = true;
        }
        _busy = true;
        final bool ok = await book.apply(tts, profile, arabic: r.arabic);
        if (!ok || gen != _gen) continue;
        await tts.speak(rest);
      }
    } catch (_) {
      // No voice engine here: stay quiet rather than fail.
    } finally {
      if (gen == _gen) _busy = false;
    }
  }

  /// Reads [t] with the relay. Returns null when it was handled (spoken, or
  /// the relay tried and failed: then it stays silent, because a natural voice
  /// that has been asked for is never swapped for the robotic one). Returns
  /// the text only when the relay was never meant for it (neutral voice,
  /// Arabic not allowed, or too long), so the device voice reads it.
  Future<String?> _speakNatural(String t, VoiceProfile profile, int gen,
      {bool arabic = false, Future<Uint8List?>? first}) async {
    final NaturalVoiceClient? relay = naturalVoice;
    if (relay == null ||
        !NaturalVoiceClient.eligible(t, profile, allowArabic: arabic)) {
      return t;
    }
    final List<String>? parts = NaturalVoiceClient.chunks(t);
    if (parts == null || parts.isEmpty) return t;
    final NaturalAudioSink sink = _sink ??= _PlayerSink();
    Future<Uint8List?> next =
        first ?? relay.fetch(profile, parts.first, arabic: arabic);
    for (int i = 0; i < parts.length; i++) {
      final Uint8List? bytes = await next;
      if (gen != _gen) return null;
      // The relay was tried and could not speak: stay quiet, never robotic.
      if (bytes == null) return null;
      // The next chunk is fetched while this one plays.
      if (i + 1 < parts.length) next = relay.fetch(profile, parts[i + 1], arabic: arabic);
      await sink.play(bytes);
      if (gen != _gen) return null;
    }
    return null;
  }

  Future<void> stop() async {
    _gen++;
    try {
      await _tts?.stop();
    } catch (_) {}
    try {
      await _sink?.stop();
    } catch (_) {}
    _busy = false;
  }
}

final Provider<SpeechService> speechServiceProvider = Provider<SpeechService>((
  Ref ref,
) {
  SharedPreferences? prefs;
  try {
    prefs = ref.read(sharedPreferencesProvider);
  } catch (_) {
    prefs = null; // built without preferences (tests): defaults
  }
  final SpeechService service = SpeechService(
    prefs,
    kVoiceRelayUrl.isEmpty ? null : NaturalVoiceClient(),
  );
  // A free relay sleeps when idle: wake it as soon as speech is first wanted.
  unawaited(service.naturalVoice?.warmUp() ?? Future<void>.value());
  ref.onDispose(() => service.stop());
  return service;
});
