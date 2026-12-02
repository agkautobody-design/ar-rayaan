import 'dart:async';

import 'package:ar_rayaan/app/core/online_status.dart';
import 'package:ar_rayaan/features/academy/application/letter_audio_provider.dart';
import 'package:ar_rayaan/features/academy/domain/letters_data.dart';
import 'package:ar_rayaan/features/academy/domain/recitation_audio.dart';
import 'package:ar_rayaan/features/academy/presentation/letters_school_screen.dart';
import 'package:ar_rayaan/features/downloads/application/audio_store_provider.dart';
import 'package:ar_rayaan/features/downloads/data/audio_file_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeStore implements AudioFileStore {
  final Set<String> files = <String>{};
  final List<String> saves = <String>[];
  SaveOutcome outcome = SaveOutcome.stored;
  bool ok = true;
  void Function()? onSave;
  Completer<void>? gate;

  @override
  bool get supported => ok;

  @override
  Future<Set<String>> storedFiles(ReciterPack pack) async =>
      Set<String>.of(files);

  @override
  Future<SaveOutcome> save(ReciterPack pack, AyahRef ref) async {
    await Future<void>.delayed(Duration.zero);
    if (gate != null) await gate!.future;
    saves.add(ref.fileName);
    if (outcome == SaveOutcome.stored) files.add(ref.fileName);
    onSave?.call();
    return outcome;
  }

  @override
  Future<void> remove(ReciterPack pack, Iterable<AyahRef> refs) async {}

  @override
  Future<String?> playable(ReciterPack pack, AyahRef ref) async =>
      files.contains(ref.fileName) ? 'local/${ref.fileName}' : null;
}

class FakePlayer implements AyahAudioPlayer {
  final List<String> played = <String>[];
  @override
  Future<void> play(String pathOrUrl) async => played.add(pathOrUrl);
  @override
  Future<void> stop() async {}
}

void main() {
  late FakeStore store;
  late FakePlayer player;
  late LetterAudioProvider audio;
  final LetterEntry alif = kHijaiLetters.first;

  setUp(() {
    store = FakeStore();
    player = FakePlayer();
    audio = LetterAudioProvider.forTest(store: store, player: player);
    final bool? Function() before = deviceOnlineProbe;
    addTearDown(() => deviceOnlineProbe = before);
    deviceOnlineProbe = () => true;
  });

  group('LetterAudioProvider', () {
    test('first play online keeps the ayah, then plays the kept copy', () async {
      await audio.play(alif);
      expect(store.saves, <String>[alif.exampleAyah.fileName]);
      expect(player.played, <String>['local/${alif.exampleAyah.fileName}']);
    });

    test('replay offline uses the kept copy with no fetch', () async {
      await audio.play(alif);
      store.saves.clear();
      deviceOnlineProbe = () => false;
      await audio.play(alif);
      expect(store.saves, isEmpty);
      expect(player.played.length, 2);
      expect(player.played.last, startsWith('local/'));
    });

    test('offline and not kept: throws LetterAudioOffline, plays nothing',
        () async {
      deviceOnlineProbe = () => false;
      await expectLater(
        audio.play(alif),
        throwsA(isA<LetterAudioOffline>()),
      );
      expect(player.played, isEmpty);
      expect(store.saves, isEmpty);
    });

    test('cannot keep files: streams the same ayah URL (unchanged source)',
        () async {
      store.ok = false;
      await audio.play(alif);
      expect(player.played, <String>[
        ReciterPack.alHusary.ayahUrl(alif.exampleAyah),
      ]);
      expect(player.played.single, contains('everyayah.com'));
    });

    test('failed keep (server error) falls back to streaming', () async {
      store.outcome = SaveOutcome.failed;
      await audio.play(alif);
      expect(player.played.single,
          ReciterPack.alHusary.ayahUrl(alif.exampleAyah));
    });

    test('the busy flag clears after an offline error', () async {
      deviceOnlineProbe = () => false;
      await expectLater(audio.play(alif), throwsA(isA<LetterAudioOffline>()));
      deviceOnlineProbe = () => true;
      await audio.play(alif);
      expect(player.played, isNotEmpty);
    });
  });

  group('saveLetterSounds', () {
    final int total = letterSoundRefs().length;

    test('refs are the distinct example ayat of the letters', () {
      expect(total, lessThanOrEqualTo(28));
      expect(total, greaterThan(0));
      expect(letterSoundRefs().toSet().length, total);
    });

    test('saves every missing one and reports progress', () async {
      final List<int> seen = <int>[];
      final LetterSoundsResult r = await saveLetterSounds(
        store: store,
        onProgress: (int d, int t) => seen.add(d),
        cancelled: () => false,
      );
      expect(r.complete, isTrue);
      expect(r.saved, total);
      expect(store.saves.length, total);
      expect(seen.last, total);
    });

    test('skips ones already on the device', () async {
      store.files.add(letterSoundRefs().first.fileName);
      final LetterSoundsResult r = await saveLetterSounds(
        store: store,
        onProgress: (int d, int t) {},
        cancelled: () => false,
      );
      expect(store.saves.length, total - 1);
      expect(r.saved, total);
    });

    test('cancel stops before the next file', () async {
      bool stop = false;
      store.onSave = () => stop = true;
      final LetterSoundsResult r = await saveLetterSounds(
        store: store,
        onProgress: (int d, int t) {},
        cancelled: () => stop,
      );
      expect(r.cancelled, isTrue);
      expect(r.complete, isFalse);
      expect(store.saves.length, 1);
      expect(r.saved, 1);
    });

    test('stops after three failures in a row, in plain words', () async {
      store.outcome = SaveOutcome.failed;
      final LetterSoundsResult r = await saveLetterSounds(
        store: store,
        onProgress: (int d, int t) {},
        cancelled: () => false,
      );
      expect(store.saves.length, 3);
      expect(r.stoppedBecause, contains('connection'));
    });

    test('storage full stops at once', () async {
      store.outcome = SaveOutcome.storageFull;
      final LetterSoundsResult r = await saveLetterSounds(
        store: store,
        onProgress: (int d, int t) {},
        cancelled: () => false,
      );
      expect(store.saves.length, 1);
      expect(r.stoppedBecause, contains('space'));
    });

    test('offline: downloads nothing and says so', () async {
      deviceOnlineProbe = () => false;
      final LetterSoundsResult r = await saveLetterSounds(
        store: store,
        onProgress: (int d, int t) {},
        cancelled: () => false,
      );
      expect(store.saves, isEmpty);
      expect(r.stoppedBecause, contains('offline'));
    });

    test('unsupported store: explains, downloads nothing', () async {
      store.ok = false;
      final LetterSoundsResult r = await saveLetterSounds(
        store: store,
        onProgress: (int d, int t) {},
        cancelled: () => false,
      );
      expect(store.saves, isEmpty);
      expect(r.stoppedBecause, contains('cannot keep files'));
    });
  });

  group('Letters School save row', () {
    Future<void> pump(WidgetTester t) async {
      await t.pumpWidget(
        ProviderScope(
          overrides: [audioFileStoreProvider.overrideWithValue(store)],
          child: const MaterialApp(
            home: Scaffold(body: SaveLetterSoundsRow()),
          ),
        ),
      );
    }

    testWidgets('nothing downloads until the person confirms', (t) async {
      await pump(t);
      expect(store.saves, isEmpty);
      await t.tap(find.byKey(const Key('letter-sounds-save')));
      await t.pumpAndSettle();
      expect(find.textContaining('Wi-Fi or mobile data'), findsOneWidget);
      expect(store.saves, isEmpty);
      await t.tap(find.text('Not now'));
      await t.pumpAndSettle();
      expect(store.saves, isEmpty);
    });

    testWidgets('confirm saves all and shows the result', (t) async {
      await pump(t);
      await t.tap(find.byKey(const Key('letter-sounds-save')));
      await t.pumpAndSettle();
      await t.tap(find.byKey(const Key('letter-sounds-confirm')));
      await t.pumpAndSettle();
      expect(store.saves.length, letterSoundRefs().length);
      expect(find.byKey(const Key('letter-sounds-message')), findsOneWidget);
      expect(find.textContaining('saved on this device'), findsOneWidget);
    });

    testWidgets('cancel button stops the run', (t) async {
      await pump(t);
      await t.tap(find.byKey(const Key('letter-sounds-save')));
      await t.pumpAndSettle();
      store.gate = Completer<void>();
      await t.tap(find.byKey(const Key('letter-sounds-confirm')));
      await t.pump(const Duration(milliseconds: 400));
      expect(find.byKey(const Key('letter-sounds-progress')), findsOneWidget);
      await t.tap(find.byKey(const Key('letter-sounds-cancel')));
      await t.pump();
      store.gate!.complete();
      await t.pumpAndSettle();
      expect(store.saves.length, lessThan(letterSoundRefs().length));
      expect(find.textContaining('Stopped.'), findsOneWidget);
    });
  });
}
