import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:ar_rayaan/app/core/providers.dart' show sharedPreferencesProvider;
import 'package:ar_rayaan/features/library/application/library_controller.dart';
import 'package:ar_rayaan/features/library/data/book_store.dart';
import 'package:ar_rayaan/features/library/domain/library_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// In-memory store; `server` is what the "site" would send for each address.
class FakeStore implements BookFileStore {
  FakeStore(this.server);
  final Map<String, Uint8List> server;
  final Map<String, Uint8List> kept = <String, Uint8List>{};
  @override
  bool get supported => true;
  @override
  Future<BookSaveOutcome> save(BookFileRef f) async {
    final Uint8List? d = server[f.url];
    if (d == null) return BookSaveOutcome.failed;
    kept[f.url] = d;
    return BookSaveOutcome.stored;
  }

  @override
  Future<Uint8List?> read(BookFileRef f) async => kept[f.url];
  @override
  Future<void> remove(Iterable<BookFileRef> files) async {
    for (final BookFileRef f in files) {
      kept.remove(f.url);
    }
  }
}

LibBook book({
  String id = 'demo-book',
  int version = 1,
  int bookJsonBytes = 12,
  String licence = 'Public domain',
  String basis = 'Stories of the prophets from the Qur\'an and hadith',
}) =>
    LibBook(
      id: id,
      title: 'Demo',
      author: 'Someone',
      category: 'prophets',
      audience: '7-10',
      summary: 'A demo.',
      cover: 'cover.jpg',
      pages: 1,
      islamicBasis: basis,
      version: version,
      files: <LibFile>[LibFile('book.json', bookJsonBytes), const LibFile('cover.jpg', 5)],
      licence: LibLicence(
        name: licence,
        sourceUrl: 'https://example.org/licence',
        verifiedOn: '2026-12-07',
      ),
    );

void main() {
  group('catalogue on disk', () {
    final Map<String, dynamic> cat =
        jsonDecode(File('web/library/catalogue.json').readAsStringSync())
            as Map<String, dynamic>;
    final List<LibBook> books = <LibBook>[
      for (final dynamic b in cat['books'] as List<dynamic>)
        LibBook.fromJson(b as Map<String, dynamic>),
    ];

    test('every listed book has a recorded licence and passes every check', () {
      final Set<String> ids = <String>{};
      final List<String> problems = <String>[];
      for (final LibBook b in books) {
        expect(ids.add(b.id), isTrue, reason: 'duplicate ${b.id}');
        problems.addAll(libraryProblems(b));
      }
      expect(problems, isEmpty, reason: problems.join('\n'));
    });

    test('every file exists with exactly the listed size, and the pages agree', () {
      for (final LibBook b in books) {
        for (final LibFile f in b.files) {
          final File file = File('web/library/${b.id}/${f.name}');
          expect(file.existsSync(), isTrue, reason: '${b.id}/${f.name} is missing');
          expect(file.lengthSync(), f.bytes, reason: '${b.id}/${f.name} size');
        }
        final LibPack pack = LibPack.fromJson(
            jsonDecode(File('web/library/${b.id}/book.json').readAsStringSync())
                as Map<String, dynamic>);
        expect(libraryPackProblems(b, pack), isEmpty, reason: b.id);
      }
    });

    test('no book folder is left out of the catalogue', () {
      final Set<String> listed = <String>{for (final LibBook b in books) b.id};
      for (final FileSystemEntity e in Directory('web/library').listSync()) {
        if (e is Directory) {
          expect(listed.contains(e.uri.pathSegments[e.uri.pathSegments.length - 2]), isTrue,
              reason: '${e.path} is not in catalogue.json');
        }
      }
    });
  });

  group('rules', () {
    test('a book with no licence is refused', () {
      expect(libraryProblems(book(licence: '')), isNotEmpty);
      expect(libraryProblems(book()), isEmpty);
    });

    test('a book that does not say what Islamic teaching it carries is refused', () {
      expect(libraryProblems(book(basis: '')), isNotEmpty);
      expect(libraryProblems(book(basis: '   ')), isNotEmpty);
    });

    test('a review needs a name and a date together', () {
      final LibBook b = LibBook.fromJson(<String, dynamic>{
        ...book().toJson(),
        'reviewedBy': 'Named Scholar',
      });
      expect(b.reviewed, isFalse);
      expect(libraryProblems(b), isNotEmpty);
      final LibBook ok = LibBook.fromJson(<String, dynamic>{
        ...book().toJson(),
        'reviewedBy': 'Named Scholar',
        'reviewedOn': '2026-12-08',
      });
      expect(ok.reviewed, isTrue);
      expect(libraryProblems(ok), isEmpty);
      expect(ok.reviewNeeded, isFalse);
      expect(book().reviewNeeded, isTrue);
    });

    test('a picture must be listed and described', () {
      final LibPack p = LibPack.fromJson(<String, dynamic>{
        'id': 'demo-book',
        'pages': <dynamic>[
          <String, dynamic>{
            'blocks': <dynamic>[
              <String, dynamic>{'t': 'img', 'file': 'x.jpg', 'alt': ''},
            ],
          },
        ],
      });
      expect(libraryPackProblems(book(), p), hasLength(2));
    });

    test('Arabic in a book needs its transliteration and meaning', () {
      LibPack pack(Map<String, dynamic> block) => LibPack.fromJson(<String, dynamic>{
            'id': 'demo-book',
            'pages': <dynamic>[
              <String, dynamic>{'blocks': <dynamic>[block]},
            ],
          });
      expect(
          libraryPackProblems(book(), pack(<String, dynamic>{'t': 'ar', 'text': 'x'})),
          isNotEmpty);
      expect(
          libraryPackProblems(
              book(),
              pack(<String, dynamic>{'t': 'ar', 'text': 'x', 'tr': 'ex', 'mean': 'why'})),
          isEmpty);
    });

    test('the catalogue keeps only books that pass the checks', () {
      final String raw = jsonEncode(<String, dynamic>{
        'books': <dynamic>[
          book().toJson(),
          book(id: 'no-licence', licence: '').toJson(),
        ],
      });
      expect(parseCatalogue(raw).map((LibBook b) => b.id), <String>['demo-book']);
    });
  });

  group('downloading', () {
    const String base = 'https://site.test/library';
    final Uint8List json = Uint8List.fromList(List<int>.filled(12, 1));
    final Uint8List cover = Uint8List.fromList(List<int>.filled(5, 2));

    Future<(ProviderContainer, FakeStore)> make(Map<String, Uint8List> server) async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final FakeStore store = FakeStore(server);
      final ProviderContainer c = ProviderContainer(overrides: <Override>[
        sharedPreferencesProvider.overrideWithValue(prefs),
        bookStoreProvider.overrideWithValue(store),
        libraryBaseProvider.overrideWithValue(base),
      ]);
      addTearDown(c.dispose);
      return (c, store);
    }

    test('saves every file, then lists the book as saved', () async {
      final (ProviderContainer c, FakeStore s) = await make(<String, Uint8List>{
        '$base/demo-book/book.json': json,
        '$base/demo-book/cover.jpg': cover,
      });
      await c.read(libraryProvider.notifier).download(book());
      expect(c.read(libraryProvider).saved.keys, <String>['demo-book']);
      expect(c.read(libraryProvider).active, isEmpty);
      expect(s.kept, hasLength(2));
      // A new session still knows the book is saved.
      final ProviderContainer again = ProviderContainer(overrides: <Override>[
        sharedPreferencesProvider.overrideWithValue(await SharedPreferences.getInstance()),
        bookStoreProvider.overrideWithValue(s),
        libraryBaseProvider.overrideWithValue(base),
      ]);
      addTearDown(again.dispose);
      expect(again.read(libraryProvider).saved.keys, <String>['demo-book']);
    });

    test('a file that is not the listed size means nothing is kept', () async {
      final (ProviderContainer c, FakeStore s) = await make(<String, Uint8List>{
        '$base/demo-book/book.json': json,
        // The site answered with a web page instead of the picture.
        '$base/demo-book/cover.jpg': Uint8List.fromList(List<int>.filled(99, 3)),
      });
      await c.read(libraryProvider.notifier).download(book());
      expect(c.read(libraryProvider).saved, isEmpty);
      expect(s.kept, isEmpty);
      expect(c.read(libraryProvider).active['demo-book']!.failed, isTrue);
    });

    test('a missing file means nothing is kept, and a retry can succeed', () async {
      final Map<String, Uint8List> server = <String, Uint8List>{
        '$base/demo-book/book.json': json,
      };
      final (ProviderContainer c, FakeStore s) = await make(server);
      await c.read(libraryProvider.notifier).download(book());
      expect(s.kept, isEmpty);
      expect(c.read(libraryProvider).active['demo-book']!.error, kLibMsgOffline);
      server['$base/demo-book/cover.jpg'] = cover;
      await c.read(libraryProvider.notifier).download(book());
      expect(c.read(libraryProvider).saved.containsKey('demo-book'), isTrue);
      expect(c.read(libraryProvider).active, isEmpty);
    });

    test('delete removes the files and the record; the pages can be read while saved', () async {
      final (ProviderContainer c, FakeStore s) = await make(<String, Uint8List>{
        '$base/demo-book/book.json': Uint8List.fromList(
            utf8.encode('{"id":"demo-book","pages":[]}')),
        '$base/demo-book/cover.jpg': cover,
      });
      final LibBook b = book(bookJsonBytes: utf8.encode('{"id":"demo-book","pages":[]}').length);
      final LibraryController ctl = c.read(libraryProvider.notifier);
      await ctl.download(b);
      expect((await ctl.readPack(b))!.id, 'demo-book');
      expect(await ctl.readFile(b, 'cover.jpg'), cover);
      await ctl.delete('demo-book');
      expect(c.read(libraryProvider).saved, isEmpty);
      expect(s.kept, isEmpty);
      expect(await ctl.readPack(b), isNull);
    });

    test('a newer version of a saved book is reported as an update', () async {
      final (ProviderContainer c, _) = await make(<String, Uint8List>{
        '$base/demo-book/book.json': json,
        '$base/demo-book/cover.jpg': cover,
      });
      final LibraryController ctl = c.read(libraryProvider.notifier);
      await ctl.download(book());
      expect(ctl.hasUpdate(book()), isFalse);
      expect(ctl.hasUpdate(book(version: 2)), isTrue);
    });
  });
}
