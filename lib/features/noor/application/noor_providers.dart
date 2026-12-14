import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/core/providers.dart';
import '../data/bundled_noor_repository.dart';
import '../domain/noor_entry.dart';

/// Repository provider — bundled, offline.
final Provider<BundledNoorRepository> noorRepositoryProvider =
    Provider<BundledNoorRepository>((ref) => BundledNoorRepository());

/// Today's NOOR entry.
final FutureProvider<NoorEntry> todayNoorProvider = FutureProvider<NoorEntry>((
  ref,
) {
  return ref.watch(noorRepositoryProvider).entryFor(DateTime.now());
});

/// What a saved reflection was written about, and when. Kept beside the text
/// (never inside it) so older reflections, which have none, still load.
class ReflectionMeta {
  const ReflectionMeta({this.at, this.source, this.prompt});

  factory ReflectionMeta.fromJson(Map<String, dynamic> j) => ReflectionMeta(
    at: DateTime.tryParse((j['at'] as String?) ?? ''),
    source: j['src'] as String?,
    prompt: j['prompt'] as String?,
  );

  /// When it was written (local time).
  final DateTime? at;

  /// The NOOR it was written about, e.g. "Qur'an 13:28".
  final String? source;

  /// The question it answered, if any.
  final String? prompt;

  Map<String, dynamic> toJson() => <String, dynamic>{
    if (at != null) 'at': at!.toIso8601String(),
    if (source != null) 'src': source,
    if (prompt != null) 'prompt': prompt,
  };
}

/// The user's saved reflections - persisted on this device only. Newest
/// first, capped at [cap]. The text list keeps its original storage key; the
/// date and source of each live in a parallel list under [_metaKey].
final NotifierProvider<NoorReflectionsController, List<String>>
noorReflectionsProvider =
    NotifierProvider<NoorReflectionsController, List<String>>(
      NoorReflectionsController.new,
    );

class NoorReflectionsController extends Notifier<List<String>> {
  static const String _key = 'ar.noor.reflections';
  static const String _metaKey = 'ar.noor.reflections.meta';
  static const int cap = 50;

  List<ReflectionMeta?> _meta = <ReflectionMeta?>[];

  @override
  List<String> build() {
    try {
      final SharedPreferences prefs = ref.watch(sharedPreferencesProvider);
      final String? raw = prefs.getString(_key);
      final List<String> texts = (raw == null || raw.isEmpty)
          ? <String>[]
          : (jsonDecode(raw) as List<dynamic>).cast<String>();
      _meta = <ReflectionMeta?>[];
      try {
        final String? m = prefs.getString(_metaKey);
        if (m != null && m.isNotEmpty) {
          for (final dynamic e in jsonDecode(m) as List<dynamic>) {
            _meta.add(e is Map<String, dynamic> ? ReflectionMeta.fromJson(e) : null);
          }
        }
      } catch (_) {
        _meta = <ReflectionMeta?>[];
      }
      _fit(texts.length);
      return texts;
    } catch (_) {
      _meta = <ReflectionMeta?>[];
      return <String>[];
    }
  }

  void _fit(int n) {
    while (_meta.length < n) {
      _meta.add(null);
    }
    if (_meta.length > n) _meta = _meta.sublist(0, n);
  }

  /// Date and source of the reflection at [index] (null for older ones).
  ReflectionMeta? metaAt(int index) =>
      index >= 0 && index < _meta.length ? _meta[index] : null;

  Future<void> add(String text, {ReflectionMeta? meta}) async {
    final String trimmed = text.trim();
    if (trimmed.isEmpty) return;
    final List<String> next = <String>[trimmed, ...state];
    _meta = <ReflectionMeta?>[meta ?? ReflectionMeta(at: DateTime.now()), ..._meta];
    if (next.length > cap) next.removeRange(cap, next.length);
    _fit(next.length);
    state = next;
    await _persist();
  }

  /// Replaces the text of the reflection at [index]; its date is kept.
  Future<void> update(int index, String text) async {
    final String trimmed = text.trim();
    if (trimmed.isEmpty || index < 0 || index >= state.length) return;
    final List<String> next = <String>[...state];
    next[index] = trimmed;
    state = next;
    await _persist();
  }

  /// Deletes the reflection at [index] (newest first, as shown).
  Future<void> removeAt(int index) async {
    if (index < 0 || index >= state.length) return;
    final List<String> next = <String>[...state]..removeAt(index);
    _fit(state.length);
    _meta.removeAt(index);
    state = next;
    await _persist();
  }

  /// Deletes every saved reflection.
  Future<void> clear() async {
    _meta = <ReflectionMeta?>[];
    state = <String>[];
    await _persist();
  }

  Future<void> _persist() async {
    try {
      final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
      await prefs.setString(_key, jsonEncode(state));
      await prefs.setString(
        _metaKey,
        jsonEncode(<dynamic>[for (final ReflectionMeta? m in _meta) m?.toJson()]),
      );
    } catch (_) {
      // Preferences unavailable (e.g. tests) - state stays in memory.
    }
  }
}
