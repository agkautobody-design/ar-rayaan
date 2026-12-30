import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:ar_rayaan/app/core/sound/natural_voice.dart';
import 'package:ar_rayaan/app/core/sound/sound_services.dart';
import 'package:ar_rayaan/app/core/sound/voice_book.dart' show SpeechRuns;
import 'package:ar_rayaan/app/core/sound/voice_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeSink implements NaturalAudioSink {
  final List<Uint8List> played = <Uint8List>[];
  bool canPlay = true;
  Completer<void>? hold;
  int stops = 0;

  @override
  Future<bool> play(Uint8List bytes) async {
    if (!canPlay) return false;
    played.add(bytes);
    final Completer<void>? h = hold;
    if (h != null) await h.future;
    return true;
  }

  @override
  Future<void> stop() async {
    stops++;
    final Completer<void>? h = hold;
    if (h != null && !h.isCompleted) h.complete();
  }
}

class _Relay {
  final List<Map<String, dynamic>> requests = <Map<String, dynamic>>[];
  int status = 200;

  MockClient get client => MockClient((http.Request r) async {
        if (r.url.path == '/health') return http.Response('{"ok":true}', 200);
        expect(r.url.path, '/speak');
        requests.add(jsonDecode(r.body) as Map<String, dynamic>);
        return http.Response.bytes(
          Uint8List.fromList(<int>[1, 2, 3, requests.length]),
          status,
        );
      });
}

NaturalVoiceClient _client(_Relay r) =>
    NaturalVoiceClient(baseUrl: 'https://relay.example/', client: r.client);

void main() {
  group('who may be sent to the relay', () {
    test('Hadi and Wasia in English, not neutral, not Arabic', () {
      expect(
          NaturalVoiceClient.eligible('Peace be upon you.', VoiceProfile.hadi),
          isTrue);
      expect(
          NaturalVoiceClient.eligible('Peace be upon you.', VoiceProfile.wasia),
          isTrue);
      expect(
          NaturalVoiceClient.eligible(
              'Peace be upon you.', VoiceProfile.neutral),
          isFalse);
      expect(NaturalVoiceClient.eligible('   ', VoiceProfile.hadi), isFalse);
      // The Qur'an, a du'a or any Arabic is never an AI voice.
      expect(
          NaturalVoiceClient.eligible(
              'He said بسم الله first.',
              VoiceProfile.wasia),
          isFalse);
    });

    test('the role names are fixed: Hadi a man, Wasia a woman', () {
      expect(NaturalVoiceClient.role(VoiceProfile.hadi), 'hadi');
      expect(NaturalVoiceClient.role(VoiceProfile.wasia), 'wasia');
    });
  });

  group('chunks', () {
    test('short text is one chunk', () {
      expect(NaturalVoiceClient.chunks('One short line.'),
          <String>['One short line.']);
    });

    test('long text is cut at sentences, each under the limit', () {
      final String text = List<String>.generate(
          20, (int i) => 'This is sentence number $i of a longer answer.').join(' ');
      final List<String>? c = NaturalVoiceClient.chunks(text);
      expect(c, isNotNull);
      expect(c!.length, greaterThan(1));
      for (final String s in c) {
        expect(s.length, lessThanOrEqualTo(NaturalVoiceClient.chunkChars));
        expect(s.endsWith('.'), isTrue);
      }
      expect(c.join(' ').replaceAll(RegExp(r'\s+'), ' '),
          text.replaceAll(RegExp(r'\s+'), ' '));
    });

    test('a very long text is left to the device voice', () {
      final String text = List<String>.filled(400, 'Another full sentence here.')
          .join(' ');
      expect(NaturalVoiceClient.chunks(text), isNull);
    });

    test('one huge sentence is cut at spaces, never past the limit', () {
      final String text = List<String>.filled(200, 'word').join(' ');
      final List<String>? c = NaturalVoiceClient.chunks(text);
      expect(c, isNotNull);
      for (final String s in c!) {
        expect(s.length, lessThanOrEqualTo(NaturalVoiceClient.chunkChars));
      }
    });
  });

  group('the client', () {
    test('no address built in: not configured, nothing is sent', () async {
      final NaturalVoiceClient c = NaturalVoiceClient(baseUrl: '');
      expect(c.configured, isFalse);
      expect(await c.fetch(VoiceProfile.hadi, 'Hello.'), isNull);
    });

    test('sends the role and the text, returns the audio', () async {
      final _Relay r = _Relay();
      final Uint8List? bytes =
          await _client(r).fetch(VoiceProfile.wasia, 'Peace.');
      expect(bytes, isNotNull);
      expect(r.requests.single,
          <String, dynamic>{'role': 'wasia', 'text': 'Peace.', 'lang': 'en'});
    });

    test('a failure is retried, then quiet; the relay is never paused', () async {
      final _Relay r = _Relay()..status = 502;
      final NaturalVoiceClient c = _client(r);
      expect(await c.fetch(VoiceProfile.hadi, 'Hello.'), isNull);
      expect(r.requests.length, NaturalVoiceClient.attempts);
      expect(c.available, isTrue);
      r.status = 200;
      expect(await c.fetch(VoiceProfile.hadi, 'Back.'), isNotNull);
    });

    test('a sleeping relay that answers on the second try is used', () async {
      int calls = 0;
      final NaturalVoiceClient c = NaturalVoiceClient(
        baseUrl: 'https://relay.example',
        client: MockClient((http.Request q) async {
          calls++;
          if (calls == 1) return http.Response('', 503);
          return http.Response.bytes(<int>[1, 2, 3], 200);
        }),
      );
      expect(await c.fetch(VoiceProfile.wasia, 'Peace.'), isNotNull);
      expect(calls, 2);
    });

    test('a refused request is not asked again', () async {
      int calls = 0;
      final NaturalVoiceClient c = NaturalVoiceClient(
        baseUrl: 'https://relay.example',
        client: MockClient((http.Request q) async {
          calls++;
          return http.Response('', 403);
        }),
      );
      expect(await c.fetch(VoiceProfile.wasia, 'Peace.'), isNull);
      expect(calls, 1);
    });

    test('a network error is swallowed', () async {
      final NaturalVoiceClient c = NaturalVoiceClient(
        baseUrl: 'https://relay.example',
        client: MockClient((http.Request _) async => throw Exception('down')),
      );
      expect(await c.fetch(VoiceProfile.hadi, 'Hello.'), isNull);
    });
  });

  group('SpeechService with the natural voices', () {
    Future<SpeechService> service(
      _Relay r,
      _FakeSink sink, {
      Map<String, Object> prefs = const <String, Object>{},
      bool configured = true,
    }) async {
      // Natural voices are off until the person turns them on.
      SharedPreferences.setMockInitialValues(
          <String, Object>{'ar.voice.natural': true, ...prefs});
      return SpeechService(
        await SharedPreferences.getInstance(),
        configured ? _client(r) : NaturalVoiceClient(baseUrl: ''),
        sink,
      );
    }

    test('Hadi English is spoken through the relay as the man', () async {
      final _Relay r = _Relay();
      final _FakeSink sink = _FakeSink();
      final SpeechService s = await service(r, sink);
      await s.speak('As-salaamu alaykum.', profile: VoiceProfile.hadi);
      expect(r.requests.single['role'], 'hadi');
      expect(sink.played, hasLength(1));
      expect(s.isSpeaking, isFalse);
    });

    test('Wasia is spoken as the woman', () async {
      final _Relay r = _Relay();
      final _FakeSink sink = _FakeSink();
      final SpeechService s = await service(r, sink);
      await s.speak('Welcome to the lesson.', profile: VoiceProfile.wasia);
      expect(r.requests.single['role'], 'wasia');
    });

    test('markdown and links are stripped before sending', () async {
      final _Relay r = _Relay();
      final SpeechService s = await service(r, _FakeSink());
      await s.speak('**Hello** see https://example.com now',
          profile: VoiceProfile.hadi);
      expect(r.requests.single['text'], 'Hello see now');
    });

    test('a child-safe caller can keep the words off the relay', () async {
      final _Relay r = _Relay();
      final _FakeSink sink = _FakeSink();
      final SpeechService s = await service(r, sink);
      await s.speak('A question about the lesson.',
          profile: VoiceProfile.wasia, natural: false);
      expect(r.requests, isEmpty);
      expect(sink.played, isEmpty);
    });

    test('Arabic and neutral voices never go to the relay', () async {
      final _Relay r = _Relay();
      final SpeechService s = await service(r, _FakeSink());
      await s.speak('الحمد لله',
          profile: VoiceProfile.hadi);
      await s.speak('Hello there.');
      expect(r.requests, isEmpty);
    });

    test('English around Arabic is natural; the Arabic never leaves the device',
        () async {
      final _Relay r = _Relay();
      final _FakeSink sink = _FakeSink();
      final SpeechService s = await service(r, sink);
      await s.speak('Today we meet Alif (ا), a deep open sound. Take your time.',
          profile: VoiceProfile.wasia);
      expect(r.requests, isNotEmpty);
      // Without arabicNatural the Arabic stays on the device voice.
      for (final Map<String, dynamic> req in r.requests) {
        final String text = req['text'] as String;
        expect(text.runes.any(SpeechRuns.isArabicRune), isFalse);
        expect(req['role'], 'wasia');
      }
    });

    test('Arabic goes to the relay only when the caller allows it', () async {
      final _Relay r = _Relay();
      final SpeechService s = await service(r, _FakeSink());
      await s.speak('الحمد لله', profile: VoiceProfile.hadi);
      expect(r.requests, isEmpty);
      await s.speak('هَذَا حَرْفُ الْأَلِفِ',
          profile: VoiceProfile.wasia, arabicNatural: true);
      expect(r.requests.single['lang'], 'ar');
      expect(r.requests.single['role'], 'wasia');
    });

    test('a mixed line is fetched ahead and played in order, all natural',
        () async {
      final _Relay r = _Relay();
      final _FakeSink sink = _FakeSink();
      final SpeechService s = await service(r, sink);
      await s.speak('Meet Alif (ا) today, it is a door.',
          profile: VoiceProfile.wasia, arabicNatural: true);
      expect(r.requests.map((Map<String, dynamic> q) => q['lang']),
          <Object?>['en', 'ar', 'en']);
      expect(sink.played.length, 3);
    });

    test('the person can turn it off', () async {
      final _Relay r = _Relay();
      final SpeechService s = await service(
          r, _FakeSink(), prefs: <String, Object>{'ar.voice.natural': false});
      expect(s.naturalAvailable, isFalse);
      await s.speak('Hello there.', profile: VoiceProfile.hadi);
      expect(r.requests, isEmpty);
    });

    test('no relay built in: nothing is sent and nothing breaks', () async {
      final _Relay r = _Relay();
      final SpeechService s =
          await service(r, _FakeSink(), configured: false);
      expect(s.naturalAvailable, isFalse);
      await s.speak('Hello there.', profile: VoiceProfile.hadi);
      expect(r.requests, isEmpty);
    });

    test('a relay failure stays silent: no robotic voice, no error', () async {
      final _Relay r = _Relay()..status = 503;
      final _FakeSink sink = _FakeSink();
      final SpeechService s = await service(r, sink);
      await s.speak('Hello there.', profile: VoiceProfile.hadi);
      expect(sink.played, isEmpty);
      expect(s.isSpeaking, isFalse);
    });

    test('a player that cannot play stays silent', () async {
      final _Relay r = _Relay();
      final _FakeSink sink = _FakeSink()..canPlay = false;
      final SpeechService s = await service(r, sink);
      await s.speak('Hello there.', profile: VoiceProfile.wasia);
      expect(sink.played, isEmpty);
      expect(s.isSpeaking, isFalse);
    });

    test('a long answer is spoken in chunks, one after the other', () async {
      final _Relay r = _Relay();
      final _FakeSink sink = _FakeSink();
      final SpeechService s = await service(r, sink);
      final String text = List<String>.generate(
          20, (int i) => 'This is sentence number $i of a longer answer.').join(' ');
      await s.speak(text, profile: VoiceProfile.hadi);
      expect(r.requests.length, greaterThan(1));
      expect(sink.played.length, r.requests.length);
    });

    test('stop ends the audio and the reading', () async {
      final _Relay r = _Relay();
      final _FakeSink sink = _FakeSink()..hold = Completer<void>();
      final SpeechService s = await service(r, sink);
      final Future<void> speaking =
          s.speak('Hello there.', profile: VoiceProfile.hadi);
      await Future<void>.delayed(const Duration(milliseconds: 10));
      expect(s.isSpeaking, isTrue);
      await s.stop();
      await speaking;
      expect(sink.stops, greaterThan(0));
      expect(s.isSpeaking, isFalse);
    });
  });
}
