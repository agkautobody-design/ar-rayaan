/// The Library: books a person can download, read in the app, keep or delete.
///
/// Pure data and checks (no storage, no network), so the whole catalogue can
/// be validated in plain tests.
///
/// A book is a folder served from `web/library/<id>/`: one `book.json` (the
/// pages) and the picture files the pages use. `web/library/catalogue.json`
/// lists the books. Nothing is listed unless its licence is recorded
/// (see [libraryProblems]); a book is labelled "Scholar review needed" until
/// a named scholar and a date are recorded on its entry.
library;

/// Shelves, in the order they are shown: (key, label).
const List<(String, String)> kLibCategories = <(String, String)>[
  ('prophets', 'Prophets'),
  ('history', 'History and Seerah'),
  ('endtimes', 'Gog and Magog, and the Last Day'),
  ('faith', 'Faith and worship'),
  ('character', 'Character and manners'),
  ('guide', 'Using this library'),
];

/// Who a book is for: (key, label).
const List<(String, String)> kLibAudiences = <(String, String)>[
  ('all', 'Everyone'),
  ('3-6', 'Children 3 to 6'),
  ('7-10', 'Children 7 to 10'),
  ('11-14', 'Ages 11 to 14'),
  ('adult', 'Adults'),
];

/// Block kinds a page may hold.
const Set<String> kLibBlockKinds = <String>{
  'h', // heading
  'p', // paragraph
  'quote', // a quotation with its reference
  'ar', // Arabic text (right to left)
  'img', // a picture from the book's folder
};

String libCategoryLabel(String key) {
  for (final (String, String) c in kLibCategories) {
    if (c.$1 == key) return c.$2;
  }
  return key;
}

String libAudienceLabel(String key) {
  for (final (String, String) a in kLibAudiences) {
    if (a.$1 == key) return a.$2;
  }
  return key;
}

/// One file of a book and its exact size (checked after every download).
class LibFile {
  const LibFile(this.name, this.bytes);
  factory LibFile.fromJson(Map<String, dynamic> j) =>
      LibFile(j['name'] as String? ?? '', (j['bytes'] as num?)?.toInt() ?? 0);
  final String name;
  final int bytes;
  Map<String, dynamic> toJson() => <String, dynamic>{'name': name, 'bytes': bytes};
}

/// Where a book's text and pictures may be used from.
class LibLicence {
  const LibLicence({
    required this.name,
    required this.sourceUrl,
    required this.verifiedOn,
    this.credit = '',
    this.notes = '',
  });
  factory LibLicence.fromJson(Map<String, dynamic> j) => LibLicence(
        name: j['name'] as String? ?? '',
        sourceUrl: j['sourceUrl'] as String? ?? '',
        verifiedOn: j['verifiedOn'] as String? ?? '',
        credit: j['credit'] as String? ?? '',
        notes: j['notes'] as String? ?? '',
      );
  final String name;
  final String sourceUrl;

  /// ISO date the licence was read at the source.
  final String verifiedOn;
  final String credit;
  final String notes;
  Map<String, dynamic> toJson() => <String, dynamic>{
        'name': name,
        'sourceUrl': sourceUrl,
        'verifiedOn': verifiedOn,
        'credit': credit,
        'notes': notes,
      };
}

class LibBook {
  const LibBook({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.audience,
    required this.summary,
    required this.cover,
    required this.pages,
    required this.files,
    required this.licence,
    this.subtitle = '',
    this.language = 'en',
    this.version = 1,
    this.islamicBasis = '',
    this.reviewedBy,
    this.reviewedOn,
  });

  factory LibBook.fromJson(Map<String, dynamic> j) => LibBook(
        id: j['id'] as String? ?? '',
        title: j['title'] as String? ?? '',
        subtitle: j['subtitle'] as String? ?? '',
        author: j['author'] as String? ?? '',
        category: j['category'] as String? ?? '',
        audience: j['audience'] as String? ?? 'all',
        summary: j['summary'] as String? ?? '',
        language: j['language'] as String? ?? 'en',
        cover: j['cover'] as String? ?? '',
        pages: (j['pages'] as num?)?.toInt() ?? 0,
        version: (j['version'] as num?)?.toInt() ?? 1,
        files: <LibFile>[
          for (final dynamic f in (j['files'] as List<dynamic>? ?? <dynamic>[]))
            LibFile.fromJson(f as Map<String, dynamic>),
        ],
        licence: LibLicence.fromJson(
            (j['licence'] as Map<String, dynamic>?) ?? <String, dynamic>{}),
        islamicBasis: j['islamicBasis'] as String? ?? '',
        reviewedBy: j['reviewedBy'] as String?,
        reviewedOn: j['reviewedOn'] as String?,
      );

  final String id;
  final String title;
  final String subtitle;
  final String author;
  final String category;
  final String audience;
  final String summary;
  final String language;
  final String cover;

  /// Number of pages in `book.json`.
  final int pages;

  /// Bumped when the book's files change, so a saved copy knows it is old.
  final int version;
  final List<LibFile> files;
  final LibLicence licence;

  /// One line saying what Islamic teaching or content the book carries (for
  /// example "Hadith-based stories on character"). The Library holds Islamic
  /// content only, so every book except the how-to guide must say it.
  final String islamicBasis;
  final String? reviewedBy;
  final String? reviewedOn;

  bool get rtl => language == 'ar' || language == 'ur';
  int get totalBytes => files.fold<int>(0, (int s, LibFile f) => s + f.bytes);

  /// True only with a named scholar AND a date.
  bool get reviewed =>
      (reviewedBy ?? '').trim().isNotEmpty && (reviewedOn ?? '').trim().isNotEmpty;

  /// The "Scholar review needed" label shows until a review is recorded. The
  /// "guide" shelf (how the library works) holds no religious teaching.
  bool get reviewNeeded => !reviewed && category != 'guide';

  bool get forChildren =>
      audience == '3-6' || audience == '7-10' || audience == '11-14';

  String fileUrl(String base, String name) => '$base/$id/$name';

  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'title': title,
        'subtitle': subtitle,
        'author': author,
        'category': category,
        'audience': audience,
        'summary': summary,
        'language': language,
        'cover': cover,
        'pages': pages,
        'version': version,
        'files': <Map<String, dynamic>>[for (final LibFile f in files) f.toJson()],
        'licence': licence.toJson(),
        if (islamicBasis.isNotEmpty) 'islamicBasis': islamicBasis,
        if (reviewedBy != null) 'reviewedBy': reviewedBy,
        if (reviewedOn != null) 'reviewedOn': reviewedOn,
      };
}

/// One thing on a page.
class LibBlock {
  const LibBlock(this.kind,
      {this.text = '',
      this.file = '',
      this.ref = '',
      this.alt = '',
      this.translit = '',
      this.meaning = ''});
  factory LibBlock.fromJson(Map<String, dynamic> j) => LibBlock(
        j['t'] as String? ?? 'p',
        text: j['text'] as String? ?? '',
        file: j['file'] as String? ?? '',
        ref: j['ref'] as String? ?? '',
        alt: j['alt'] as String? ?? '',
        translit: j['tr'] as String? ?? '',
        meaning: j['mean'] as String? ?? '',
      );
  final String kind;
  final String text;

  /// For 'img': the picture's file name inside the book's folder.
  final String file;

  /// For 'quote': where the words come from.
  final String ref;

  /// For 'img': what the picture shows, read aloud by a screen reader.
  final String alt;

  /// For 'ar': the Arabic in Latin letters, and what it means. Both are
  /// required: Arabic is never shown without them.
  final String translit;
  final String meaning;
}

class LibPage {
  const LibPage(this.blocks);
  final List<LibBlock> blocks;
}

/// The contents of `book.json`.
class LibPack {
  const LibPack({required this.id, required this.pages});
  factory LibPack.fromJson(Map<String, dynamic> j) => LibPack(
        id: j['id'] as String? ?? '',
        pages: <LibPage>[
          for (final dynamic p in (j['pages'] as List<dynamic>? ?? <dynamic>[]))
            LibPage(<LibBlock>[
              for (final dynamic b
                  in ((p as Map<String, dynamic>)['blocks'] as List<dynamic>? ??
                      <dynamic>[]))
                LibBlock.fromJson(b as Map<String, dynamic>),
            ]),
        ],
      );
  final String id;
  final List<LibPage> pages;

  /// Picture files the pages use.
  Set<String> get imageFiles => <String>{
        for (final LibPage p in pages)
          for (final LibBlock b in p.blocks)
            if (b.kind == 'img') b.file,
      };
}

final RegExp _iso = RegExp(r'^\d{4}-\d{2}-\d{2}$');
final RegExp _safeId = RegExp(r'^[a-z0-9][a-z0-9-]{1,60}$');
final RegExp _safeName = RegExp(r'^[A-Za-z0-9][A-Za-z0-9._-]{0,80}$');

/// Everything wrong with a catalogue entry (empty means it may be listed).
/// A book with no recorded licence is never listed.
List<String> libraryProblems(LibBook b) {
  final List<String> out = <String>[];
  void need(bool ok, String why) {
    if (!ok) out.add('${b.id.isEmpty ? '(no id)' : b.id}: $why');
  }

  need(_safeId.hasMatch(b.id), 'id must be lower-case letters, digits and dashes');
  need(b.title.trim().isNotEmpty, 'title is empty');
  need(b.author.trim().isNotEmpty, 'author is empty');
  need(b.summary.trim().isNotEmpty, 'summary is empty');
  need(kLibCategories.any(((String, String) c) => c.$1 == b.category),
      'unknown category "${b.category}"');
  need(kLibAudiences.any(((String, String) a) => a.$1 == b.audience),
      'unknown audience "${b.audience}"');
  need(b.pages > 0, 'no pages');
  need(b.licence.name.trim().isNotEmpty, 'licence name is empty');
  need(b.licence.sourceUrl.startsWith('https://') || b.licence.sourceUrl == 'app',
      'licence source must be an https address, or "app" for text written for this app');
  need(_iso.hasMatch(b.licence.verifiedOn), 'licence verifiedOn must be yyyy-mm-dd');
  need(b.files.any((LibFile f) => f.name == 'book.json'), 'files must list book.json');
  need(b.files.any((LibFile f) => f.name == b.cover), 'the cover must be in files');
  for (final LibFile f in b.files) {
    need(_safeName.hasMatch(f.name), 'bad file name "${f.name}"');
    need(f.bytes > 0, 'file ${f.name} has no size');
  }
  if (b.category != 'guide') {
    need(b.islamicBasis.trim().isNotEmpty,
        'islamicBasis is empty: the Library lists Islamic content only');
  }
  if (b.reviewedBy != null || b.reviewedOn != null) {
    need(b.reviewed && _iso.hasMatch(b.reviewedOn ?? ''),
        'a review needs both a name and a yyyy-mm-dd date');
  }
  return out;
}

/// Everything wrong with a book's pages (picture files must be listed).
List<String> libraryPackProblems(LibBook b, LibPack p) {
  final List<String> out = <String>[];
  if (p.id != b.id) out.add('${b.id}: book.json id is "${p.id}"');
  if (p.pages.length != b.pages) {
    out.add('${b.id}: catalogue says ${b.pages} pages, book.json has ${p.pages.length}');
  }
  final Set<String> listed = <String>{for (final LibFile f in b.files) f.name};
  for (final LibPage pg in p.pages) {
    for (final LibBlock bl in pg.blocks) {
      if (!kLibBlockKinds.contains(bl.kind)) out.add('${b.id}: unknown block "${bl.kind}"');
      if (bl.kind == 'img') {
        if (!listed.contains(bl.file)) out.add('${b.id}: picture ${bl.file} is not in files');
        if (bl.alt.trim().isEmpty) out.add('${b.id}: picture ${bl.file} has no description');
      } else if (bl.text.trim().isEmpty) {
        out.add('${b.id}: empty ${bl.kind} block');
      } else if (bl.kind == 'ar' &&
          (bl.translit.trim().isEmpty || bl.meaning.trim().isEmpty)) {
        out.add('${b.id}: Arabic needs its transliteration and meaning');
      }
    }
  }
  return out;
}
