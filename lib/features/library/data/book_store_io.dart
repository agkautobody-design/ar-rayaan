import 'dart:io';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../../share/application/share_text.dart' show kInviteUrl;
import 'book_store.dart';

/// The Android / iPhone store: `<app support>/library/<book>/<file>`.
class IoBookFileStore implements BookFileStore {
  IoBookFileStore({http.Client? client, Future<Directory> Function()? baseDir})
      : _client = client ?? http.Client(),
        _baseDir = baseDir ?? _defaultBase;

  final http.Client _client;
  final Future<Directory> Function() _baseDir;

  static Future<Directory> _defaultBase() async {
    final Directory b = await getApplicationSupportDirectory();
    return Directory('${b.path}/library');
  }

  Future<File> _file(BookFileRef f) async {
    final Directory base = await _baseDir();
    return File('${base.path}/${f.bookId}/${f.name}');
  }

  @override
  bool get supported => true;

  @override
  Future<BookSaveOutcome> save(BookFileRef file) async {
    try {
      final http.Response r =
          await _client.get(Uri.parse(file.url)).timeout(const Duration(seconds: 40));
      if (r.statusCode != 200 || r.bodyBytes.isEmpty) return BookSaveOutcome.failed;
      final File f = await _file(file);
      await f.parent.create(recursive: true);
      // Written beside the real name first, so a half-written file is never read.
      final File tmp = File('${f.path}.part');
      await tmp.writeAsBytes(r.bodyBytes, flush: true);
      await tmp.rename(f.path);
      return BookSaveOutcome.stored;
    } on FileSystemException catch (e) {
      final int? code = e.osError?.errorCode;
      return code == 28 || code == 112 ? BookSaveOutcome.storageFull : BookSaveOutcome.failed;
    } catch (_) {
      return BookSaveOutcome.failed;
    }
  }

  @override
  Future<Uint8List?> read(BookFileRef file) async {
    try {
      final File f = await _file(file);
      if (!await f.exists()) return null;
      return await f.readAsBytes();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> remove(Iterable<BookFileRef> files) async {
    final Set<String> dirs = <String>{};
    for (final BookFileRef r in files) {
      try {
        final File f = await _file(r);
        dirs.add(f.parent.path);
        if (await f.exists()) await f.delete();
      } catch (_) {}
    }
    for (final String d in dirs) {
      try {
        final Directory dir = Directory(d);
        if (await dir.exists() && (await dir.list().isEmpty)) await dir.delete();
      } catch (_) {}
    }
  }
}

BookFileStore createPlatformBookStore() => IoBookFileStore();

/// What a book's files are fetched from on this platform.
String platformLibraryBase() => '$kInviteUrl/library';
