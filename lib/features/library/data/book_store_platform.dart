/// The store for the running platform: files on the phone, Cache Storage in
/// the browser.
export 'book_store_io.dart'
    if (dart.library.js_interop) 'book_store_web.dart'
    show createPlatformBookStore, platformLibraryBase;
