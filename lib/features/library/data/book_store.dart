/// Where a downloaded book's files live, behind one small interface.
///
/// The phone apps keep one file per book file under the app's own folder; the
/// browser keeps them in Cache Storage (`ar-dl-books-v1`, a name the page's
/// clean-up on a new build leaves alone). Tests use an in-memory fake.
library;

import 'dart:typed_data';

/// How one file download ended.
enum BookSaveOutcome { stored, failed, storageFull }

/// One file of one book.
class BookFileRef {
  const BookFileRef(this.bookId, this.name, this.url);
  final String bookId;
  final String name;
  final String url;
}

abstract class BookFileStore {
  /// False when this browser or device cannot keep files (private window,
  /// plain http, blocked site data).
  bool get supported;

  /// Fetches [file] and keeps it. Never throws.
  Future<BookSaveOutcome> save(BookFileRef file);

  /// The stored bytes, or null when the file is not stored.
  Future<Uint8List?> read(BookFileRef file);

  /// Deletes the stored copies. Missing ones are ignored.
  Future<void> remove(Iterable<BookFileRef> files);
}
