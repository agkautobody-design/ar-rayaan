import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/core/providers.dart' show sharedPreferencesProvider;
import '../data/book_store.dart';
import '../data/book_store_platform.dart';
import '../domain/library_models.dart';

/// Preference keys.
const String kLibSavedKey = 'ar.lib.saved';
const String kLibCatalogueKey = 'ar.lib.catalogue';

/// The file store for this platform. Tests override it with a fake.
final Provider<BookFileStore> bookStoreProvider =
    Provider<BookFileStore>((Ref ref) => createPlatformBookStore());

/// Where books are fetched from. Tests override it.
final Provider<String> libraryBaseProvider =
    Provider<String>((Ref ref) => platformLibraryBase());

/// The HTTP client for the catalogue. Tests override it.
final Provider<http.Client> libraryHttpProvider =
    Provider<http.Client>((Ref ref) => http.Client());

/// One saved book and when it was saved.
class SavedBook {
  const SavedBook(this.book, this.at);
  final LibBook book;
  final DateTime at;
}

/// Progress of one download.
class LibProgress {
  const LibProgress(this.fraction, {this.error});
  final double fraction;

  /// Plain words for why it stopped; null while it is running.
  final String? error;
  bool get failed => error != null;
}

class LibraryState {
  const LibraryState({
    this.saved = const <String, SavedBook>{},
    this.active = const <String, LibProgress>{},
  });
  final Map<String, SavedBook> saved;
  final Map<String, LibProgress> active;
}

const String kLibMsgOffline =
    'It could not be downloaded. Check your connection and try again. Nothing was kept.';
const String kLibMsgFull =
    'There is not enough room on this device. Delete a book and try again. Nothing was kept.';
const String kLibMsgUnsupported =
    'This browser cannot keep books (a private window or blocked site data). Open the app in a normal window.';

/// The books on the shelves. Fetched from the site; the last good copy is
/// kept so the shelves still open without a connection. A book whose licence
/// is not recorded is never listed.
final FutureProvider<List<LibBook>> libraryCatalogueProvider =
    FutureProvider<List<LibBook>>((Ref ref) async {
  final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
  final String base = ref.read(libraryBaseProvider);
  String? raw;
  try {
    final http.Response r = await ref
        .read(libraryHttpProvider)
        .get(Uri.parse('$base/catalogue.json'))
        .timeout(const Duration(seconds: 15));
    if (r.statusCode == 200) {
      final Object? j = jsonDecode(utf8.decode(r.bodyBytes));
      if (j is Map<String, dynamic> && j['books'] is List) {
        raw = utf8.decode(r.bodyBytes);
        await prefs.setString(kLibCatalogueKey, raw);
      }
    }
  } catch (_) {}
  raw ??= prefs.getString(kLibCatalogueKey);
  if (raw == null) throw StateError('offline');
  return parseCatalogue(raw);
});

/// Books from catalogue text, keeping only those that pass [libraryProblems].
List<LibBook> parseCatalogue(String raw) {
  final Map<String, dynamic> j = jsonDecode(raw) as Map<String, dynamic>;
  final List<LibBook> out = <LibBook>[];
  for (final dynamic e in (j['books'] as List<dynamic>? ?? <dynamic>[])) {
    try {
      final LibBook b = LibBook.fromJson(e as Map<String, dynamic>);
      if (libraryProblems(b).isEmpty) out.add(b);
    } catch (_) {}
  }
  return out;
}

final NotifierProvider<LibraryController, LibraryState> libraryProvider =
    NotifierProvider<LibraryController, LibraryState>(LibraryController.new);

class LibraryController extends Notifier<LibraryState> {
  @override
  LibraryState build() => LibraryState(saved: _load());

  Map<String, SavedBook> _load() {
    final Map<String, SavedBook> out = <String, SavedBook>{};
    try {
      final String? raw = ref.read(sharedPreferencesProvider).getString(kLibSavedKey);
      if (raw == null) return out;
      for (final dynamic e in jsonDecode(raw) as List<dynamic>) {
        final Map<String, dynamic> m = e as Map<String, dynamic>;
        final LibBook b = LibBook.fromJson(m['book'] as Map<String, dynamic>);
        out[b.id] = SavedBook(b, DateTime.tryParse(m['at'] as String? ?? '') ?? DateTime.now());
      }
    } catch (_) {}
    return out;
  }

  Future<void> _persist(Map<String, SavedBook> saved) async {
    try {
      await ref.read(sharedPreferencesProvider).setString(
            kLibSavedKey,
            jsonEncode(<Map<String, dynamic>>[
              for (final SavedBook s in saved.values)
                <String, dynamic>{'at': s.at.toIso8601String(), 'book': s.book.toJson()},
            ]),
          );
    } catch (_) {}
  }

  List<BookFileRef> _refs(LibBook b) {
    final String base = ref.read(libraryBaseProvider);
    return <BookFileRef>[
      for (final LibFile f in b.files) BookFileRef(b.id, f.name, b.fileUrl(base, f.name)),
    ];
  }

  void _progress(String id, LibProgress? p) {
    final Map<String, LibProgress> a = Map<String, LibProgress>.of(state.active);
    if (p == null) {
      a.remove(id);
    } else {
      a[id] = p;
    }
    state = LibraryState(saved: state.saved, active: a);
  }

  bool isSaved(String id) => state.saved.containsKey(id);

  /// True when the saved copy is older than the catalogue's.
  bool hasUpdate(LibBook latest) {
    final SavedBook? s = state.saved[latest.id];
    return s != null && s.book.version < latest.version;
  }

  /// Downloads every file of [b], checks each against its listed size, and
  /// only then records the book as saved. On any failure nothing is kept.
  Future<void> download(LibBook b) async {
    final LibProgress? now = state.active[b.id];
    if (now != null && !now.failed) return;
    final BookFileStore store = ref.read(bookStoreProvider);
    if (!store.supported) {
      _progress(b.id, const LibProgress(0, error: kLibMsgUnsupported));
      return;
    }
    _progress(b.id, const LibProgress(0));
    final List<BookFileRef> refs = _refs(b);
    // An update: drop files the new version no longer has.
    final SavedBook? old = state.saved[b.id];
    if (old != null) {
      final Set<String> keep = <String>{for (final LibFile f in b.files) f.name};
      await store.remove(_refs(old.book).where((BookFileRef r) => !keep.contains(r.name)));
    }
    for (int i = 0; i < refs.length; i++) {
      final BookSaveOutcome o = await store.save(refs[i]);
      String? why;
      if (o == BookSaveOutcome.storageFull) {
        why = kLibMsgFull;
      } else if (o == BookSaveOutcome.failed) {
        why = kLibMsgOffline;
      } else {
        // The server may answer a missing file with a web page: the stored
        // size must equal the listed size.
        final Uint8List? got = await store.read(refs[i]);
        if (got == null || got.length != b.files[i].bytes) why = kLibMsgOffline;
      }
      if (why != null) {
        await store.remove(refs);
        // A half-replaced older copy is not kept either.
        final Map<String, SavedBook> left = Map<String, SavedBook>.of(state.saved)
          ..remove(b.id);
        if (old != null) await _persist(left);
        state = LibraryState(
          saved: left,
          active: Map<String, LibProgress>.of(state.active)
            ..[b.id] = LibProgress(0, error: why),
        );
        return;
      }
      _progress(b.id, LibProgress((i + 1) / refs.length));
    }
    final Map<String, SavedBook> next = Map<String, SavedBook>.of(state.saved)
      ..[b.id] = SavedBook(b, DateTime.now());
    await _persist(next);
    state = LibraryState(saved: next, active: Map<String, LibProgress>.of(state.active)..remove(b.id));
  }

  /// Deletes the book from this device. It can be downloaded again any time.
  Future<void> delete(String id) async {
    final SavedBook? s = state.saved[id];
    if (s == null) return;
    await ref.read(bookStoreProvider).remove(_refs(s.book));
    final Map<String, SavedBook> next = Map<String, SavedBook>.of(state.saved)..remove(id);
    await _persist(next);
    state = LibraryState(saved: next, active: state.active);
  }

  void dismissError(String id) => _progress(id, null);

  /// The pages of a saved book, or null when it is not stored.
  Future<LibPack?> readPack(LibBook b) async {
    try {
      final Uint8List? bytes = await ref
          .read(bookStoreProvider)
          .read(_refs(b).firstWhere((BookFileRef r) => r.name == 'book.json'));
      if (bytes == null) return null;
      return LibPack.fromJson(jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  /// One picture of a saved book.
  Future<Uint8List?> readFile(LibBook b, String name) async {
    final Iterable<BookFileRef> m = _refs(b).where((BookFileRef r) => r.name == name);
    if (m.isEmpty) return null;
    return ref.read(bookStoreProvider).read(m.first);
  }
}
