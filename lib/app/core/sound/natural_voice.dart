/// Natural voices for Hādi (a smooth man's voice) and Wasia (a soft-spoken
/// woman's voice), spoken by the Ar-Rayaan voice relay (`services/voice`).
///
/// The relay holds the provider key; nothing secret is in the app. The relay
/// address comes from the build flag `AR_VOICE_URL`; empty means the feature is
/// off and the device voices are used, exactly as before. Every failure falls
/// back to the device voice quietly.
///
/// What is never sent here: Arabic script (the Qur'an is never an AI voice),
/// a child's words (callers pass `natural: false` for the Wasia conversation),
/// anything for the neutral voice, and anything longer than a few short chunks.
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

import 'voice_book.dart' show SpeechRuns;
import 'voice_picker.dart';

/// The relay address, set at build time: `--dart-define=AR_VOICE_URL=https://…`.
const String kVoiceRelayUrl = String.fromEnvironment('AR_VOICE_URL');

class NaturalVoiceClient {
  NaturalVoiceClient({
    String? baseUrl,
    http.Client? client,
  })  : _base = _trim(baseUrl ?? kVoiceRelayUrl),
        _client = client ?? http.Client();

  final String _base;
  final http.Client _client;

  /// The relay accepts at most this many characters in one request.
  static const int relayLimit = 1000;

  /// A chunk is kept well under the limit, and cut at a sentence end.
  static const int chunkChars = 700;

  /// Longer than this many chunks is read by the device voice instead, so one
  /// tap can never run up a large bill.
  static const int maxChunks = 8;

  /// A sleeping relay (free hosting) needs a few seconds to wake, so a line is
  /// tried a few times before it is given up on. A line the relay could not
  /// speak is left silent: it is never handed to the robotic device voice.
  static const int attempts = 3;
  static const Duration requestTimeout = Duration(seconds: 20);
  static const Duration retryDelay = Duration(seconds: 1);

  static String _trim(String s) {
    final String t = s.trim();
    return t.endsWith('/') ? t.substring(0, t.length - 1) : t;
  }

  /// True when a relay address was built in.
  bool get configured => _base.isNotEmpty;

  /// True when the relay can be used.
  bool get available => configured;

  /// Whether [text] may go to the relay in [profile]'s voice.
  ///
  /// Arabic script is only eligible when the caller says so ([allowArabic]):
  /// lesson words and guide replies may, but the Qur'an is never read by an AI
  /// voice, so every other caller keeps Arabic on the device's Arabic voice.
  static bool eligible(String text, VoiceProfile profile,
      {bool allowArabic = false}) {
    if (profile == VoiceProfile.neutral) return false;
    if (text.trim().isEmpty) return false;
    if (!allowArabic && text.runes.any(SpeechRuns.isArabicRune)) return false;
    return true;
  }

  /// Cuts [text] into sentence-aligned chunks for the relay, or null when it
  /// would take more than [maxChunks].
  static List<String>? chunks(String text) {
    final String t = text.trim();
    if (t.isEmpty) return <String>[];
    if (t.length <= chunkChars) return <String>[t];
    final List<String> out = <String>[];
    final StringBuffer cur = StringBuffer();
    final Iterable<RegExpMatch> sentences =
        RegExp(r'[^.!?\n]+[.!?]*\s*|\n+').allMatches(t);
    for (final RegExpMatch m in sentences) {
      String s = m.group(0)!;
      while (s.length > chunkChars) {
        // A very long sentence is cut at a space.
        int cut = s.lastIndexOf(' ', chunkChars);
        if (cut < chunkChars ~/ 2) cut = chunkChars;
        if (cur.isNotEmpty) {
          out.add(cur.toString().trim());
          cur.clear();
        }
        out.add(s.substring(0, cut).trim());
        s = s.substring(cut);
      }
      if (cur.length + s.length > chunkChars && cur.isNotEmpty) {
        out.add(cur.toString().trim());
        cur.clear();
      }
      cur.write(s);
    }
    if (cur.toString().trim().isNotEmpty) out.add(cur.toString().trim());
    out.removeWhere((String s) => s.isEmpty);
    if (out.length > maxChunks) return null;
    return out;
  }

  static String role(VoiceProfile p) =>
      p == VoiceProfile.hadi ? 'hadi' : 'wasia';

  /// The audio for [text] in [profile]'s voice, or null on any problem (no
  /// error is raised and nothing is logged).
  Future<Uint8List?> fetch(VoiceProfile profile, String text,
      {bool arabic = false}) async {
    if (!available || !eligible(text, profile, allowArabic: arabic)) {
      return null;
    }
    if (text.length > relayLimit) return null;
    for (int i = 0; i < attempts; i++) {
      try {
        final http.Response r = await _client
            .post(
              Uri.parse('$_base/speak'),
              headers: const <String, String>{
                'Content-Type': 'application/json'
              },
              body: jsonEncode(<String, String>{
                'role': role(profile),
                'text': text,
                'lang': arabic ? 'ar' : 'en',
              }),
            )
            .timeout(requestTimeout);
        if (r.statusCode == 200 && r.bodyBytes.isNotEmpty) return r.bodyBytes;
        // A bad request will not get better by asking again.
        if (r.statusCode >= 400 && r.statusCode < 500 && r.statusCode != 429) {
          return null;
        }
      } catch (_) {}
      if (i + 1 < attempts) await Future<void>.delayed(retryDelay);
    }
    return null;
  }

  /// Wakes a sleeping relay ahead of the first line. Never throws.
  Future<void> warmUp() async {
    if (!configured) return;
    try {
      await _client.get(Uri.parse('$_base/health')).timeout(requestTimeout);
    } catch (_) {}
  }
}

/// Plays one piece of audio and says when it ended. The real one uses the
/// platform player; tests use a fake.
abstract class NaturalAudioSink {
  /// Plays [bytes] (mp3). Returns true when it played to the end or was
  /// stopped, false when it could not play at all.
  Future<bool> play(Uint8List bytes);

  Future<void> stop();
}
