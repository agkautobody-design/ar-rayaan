import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/core/content_loader.dart';
import '../../../app/core/providers.dart';
import '../../academy/application/family_service.dart';
import '../data/bundled_quran_repository.dart';
import '../domain/khatmah.dart';
import '../domain/quran_models.dart';
import '../domain/translation_pack.dart';
import 'quran_repository.dart';
import 'translation_providers.dart';

final Provider<QuranRepository> quranRepositoryProvider =
    Provider<QuranRepository>((ref) {
      // A new choice of translation builds a new repository (and so reloads
      // the text with the chosen translation).
      ref.watch(translationSelectionProvider);
      return BundledQuranRepository(
        translation: () async {
          final ActiveTranslation active =
              await ref.read(activeTranslationProvider.future);
          return active.pack;
        },
      );
    });

/// Tells the Home tile the text may now be stored. A load that was replaced
/// by a retry finishes with a disposed ref, which must not surface.
void _refreshOfflineNote(Ref<Object?> ref) {
  try {
    ref.invalidate(quranOfflineReadyProvider);
  } catch (_) {
    // Superseded by a newer load: nothing to refresh.
  }
}

/// All 114 surahs' metadata.
final FutureProvider<List<SurahMeta>> quranIndexProvider =
    FutureProvider<List<SurahMeta>>((ref) async {
      // Names and ayah counts only (bundled in the code): no download, so
      // the list shows at once. The text loads per surah, see [surahProvider].
      return ref.watch(quranRepositoryProvider).index();
    });

/// Full text of one surah.
final FutureProviderFamily<Surah, int> surahProvider =
    FutureProvider.family<Surah, int>((ref, int number) async {
      final Surah s = await ref.watch(quranRepositoryProvider).surah(number);
      _refreshOfflineNote(ref);
      return s;
    });

/// The whole Qur'an, for offline search (parsed once, held in memory).
final FutureProvider<List<Surah>> quranAllProvider =
    FutureProvider<List<Surah>>((ref) async {
      final List<Surah> all = await ref.watch(quranRepositoryProvider).all();
      _refreshOfflineNote(ref);
      return all;
    });

/// Continue-Reading position, persisted locally (syncs to the profile
/// record when Firestore lands with O-4).
class ReadingPositionController extends Notifier<ReadingPosition?> {
  static const String _key = 'ar.quran.lastRead';
  static const String _perSurahKey = 'ar.quran.positions';

  /// Last saved ayah for each surah, so opening another surah never wipes
  /// your place in this one.
  Map<int, int> _perSurah = <int, int>{};

  /// The ayah last saved inside [surah], or 1 if it was never opened.
  int ayahFor(int surah) => _perSurah[surah] ?? 1;

  /// How many different surahs have been opened (each has a saved place).
  int get surahsOpened => _perSurah.length;

  /// A copy of the saved place in every opened surah, for the khatmah card.
  Map<int, int> get positions => Map<int, int>.of(_perSurah);

  @override
  ReadingPosition? build() {
    _perSurah = <int, int>{};
    try {
      final SharedPreferences p = ref.watch(sharedPreferencesProvider);
      final String? rawMap = p.getString(_perSurahKey);
      if (rawMap != null) {
        final Map<String, dynamic> m =
            jsonDecode(rawMap) as Map<String, dynamic>;
        m.forEach((String k, dynamic v) {
          final int? s = int.tryParse(k);
          if (s != null && v is int) _perSurah[s] = v;
        });
      }
    } catch (_) {
      // Unreadable positions map — start empty.
    }
    try {
      final SharedPreferences prefs = ref.watch(sharedPreferencesProvider);
      final String? raw = prefs.getString(_key);
      if (raw != null) {
        final Map<String, dynamic> j = jsonDecode(raw) as Map<String, dynamic>;
        final int surah = j['surah'] as int;
        final int ayah = j['ayah'] as int;
        _perSurah.putIfAbsent(surah, () => ayah);
        return ReadingPosition(surah: surah, ayah: ayah);
      }
    } catch (_) {
      // No persistence in this context — position lives in memory only.
    }
    return null;
  }

  Future<void> save(ReadingPosition position) async {
    state = position;
    _perSurah[position.surah] = position.ayah;
    try {
      final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
      await prefs.setString(
        _perSurahKey,
        jsonEncode(<String, int>{
          for (final MapEntry<int, int> e in _perSurah.entries)
            '${e.key}': e.value,
        }),
      );
      await prefs.setString(
        _key,
        jsonEncode(<String, dynamic>{
          'surah': position.surah,
          'ayah': position.ayah,
        }),
      );
    } catch (_) {
      // In-memory only.
    }
    // A parent who switched on tracking sees where the child read to. This
    // does nothing unless that sync is on (and never throws).
    try {
      ref.read(familyServiceProvider).syncSoon();
    } catch (_) {}
  }
}

final NotifierProvider<ReadingPositionController, ReadingPosition?>
readingPositionProvider =
    NotifierProvider<ReadingPositionController, ReadingPosition?>(
      ReadingPositionController.new,
    );

/// Arabic text size in the reader, chosen by the person and kept on this
/// device. It is separate from the system text scale so the mushaf text can
/// be made larger without enlarging every label.
class ArabicSizeController extends Notifier<double> {
  static const String prefsKey = 'ar.quran.arabicSize';
  static const double min = 16;
  static const double max = 40;
  static const double step = 3;
  static const double defaultSize = 21;

  @override
  double build() {
    try {
      final double? v =
          ref.watch(sharedPreferencesProvider).getDouble(prefsKey);
      if (v != null) return v.clamp(min, max).toDouble();
    } catch (_) {
      // No storage: default size.
    }
    return defaultSize;
  }

  Future<void> _set(double v) async {
    state = v.clamp(min, max).toDouble();
    try {
      await ref.read(sharedPreferencesProvider).setDouble(prefsKey, state);
    } catch (_) {
      // Session only.
    }
  }

  Future<void> larger() => _set(state + step);
  Future<void> smaller() => _set(state - step);
}

final NotifierProvider<ArabicSizeController, double> arabicSizeProvider =
    NotifierProvider<ArabicSizeController, double>(ArabicSizeController.new);

/// The person's khatmah plan (read the whole Qur'an once), kept on this device.
class KhatmahController extends Notifier<KhatmahPlan?> {
  static const String _key = 'ar.quran.khatmah';

  @override
  KhatmahPlan? build() {
    try {
      final String? raw = ref.watch(sharedPreferencesProvider).getString(_key);
      if (raw != null) return KhatmahPlan.fromJson(jsonDecode(raw));
    } catch (_) {
      // Unreadable plan: start without one.
    }
    return null;
  }

  Future<void> start(int days, {DateTime? now}) async {
    final KhatmahPlan plan = KhatmahPlan(start: now ?? DateTime.now(), days: days);
    state = plan;
    try {
      await ref
          .read(sharedPreferencesProvider)
          .setString(_key, jsonEncode(plan.toJson()));
    } catch (_) {
      // In memory only.
    }
  }

  Future<void> clear() async {
    state = null;
    try {
      await ref.read(sharedPreferencesProvider).remove(_key);
    } catch (_) {}
  }
}

final NotifierProvider<KhatmahController, KhatmahPlan?> khatmahProvider =
    NotifierProvider<KhatmahController, KhatmahPlan?>(KhatmahController.new);
