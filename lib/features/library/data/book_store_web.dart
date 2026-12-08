import 'dart:js_interop';
import 'dart:typed_data';

import 'book_store.dart';

@JS('caches')
external _CacheStorage? get _cacheStorage;

@JS('location.origin')
external JSString get _origin;

extension type _CacheStorage._(JSObject _) implements JSObject {
  external JSPromise<_Cache> open(JSString name);
}

extension type _Cache._(JSObject _) implements JSObject {
  external JSPromise<JSAny?> add(JSString url);
  external JSPromise<_Resp?> match(JSString url);
  external JSPromise<JSBoolean> delete(JSString url);
}

extension type _Resp._(JSObject _) implements JSObject {
  external JSPromise<JSArrayBuffer> arrayBuffer();
}

/// Books saved in the browser, in a cache named `ar-dl-books-v1`.
class WebBookFileStore implements BookFileStore {
  static const String _name = 'ar-dl-books-v1';

  Future<_Cache?> _open() async {
    try {
      final _CacheStorage? s = _cacheStorage;
      if (s == null) return null;
      return await s.open(_name.toJS).toDart;
    } catch (_) {
      return null;
    }
  }

  @override
  bool get supported {
    try {
      return _cacheStorage != null;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<BookSaveOutcome> save(BookFileRef file) async {
    try {
      final _Cache? c = await _open();
      if (c == null) return BookSaveOutcome.failed;
      final JSString url = file.url.toJS;
      // add() fetches and keeps; it rejects on a failed request or a full store.
      await c.add(url).toDart;
      return await c.match(url).toDart != null
          ? BookSaveOutcome.stored
          : BookSaveOutcome.failed;
    } catch (e) {
      return e.toString().contains('Quota')
          ? BookSaveOutcome.storageFull
          : BookSaveOutcome.failed;
    }
  }

  @override
  Future<Uint8List?> read(BookFileRef file) async {
    try {
      final _Cache? c = await _open();
      if (c == null) return null;
      final _Resp? r = await c.match(file.url.toJS).toDart;
      if (r == null) return null;
      final JSArrayBuffer buf = await r.arrayBuffer().toDart;
      return buf.toDart.asUint8List();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> remove(Iterable<BookFileRef> files) async {
    try {
      final _Cache? c = await _open();
      if (c == null) return;
      for (final BookFileRef f in files) {
        try {
          await c.delete(f.url.toJS).toDart;
        } catch (_) {}
      }
    } catch (_) {}
  }
}

BookFileStore createPlatformBookStore() => WebBookFileStore();

/// The site the app itself came from, so a book is fetched from the same place.
String platformLibraryBase() => '${_origin.toDart}/library';
