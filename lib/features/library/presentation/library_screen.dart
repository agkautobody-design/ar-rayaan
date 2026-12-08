import 'dart:typed_data';

import 'package:http/http.dart' as http;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/material.dart' as m show Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/core/scholar_review.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/library_controller.dart';
import '../domain/library_models.dart';

/// Which shelf filters are on.
final StateProvider<String> libraryAudienceProvider =
    StateProvider<String>((Ref ref) => 'all');
final StateProvider<String> libraryCategoryProvider =
    StateProvider<String>((Ref ref) => 'all');
final StateProvider<bool> libraryOnlyMineProvider =
    StateProvider<bool>((Ref ref) => false);

/// "12.4 MB" / "340 KB".
String libSizeText(int bytes) {
  if (bytes >= 1024 * 1024) return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  return '${(bytes / 1024).ceil()} KB';
}

/// The books people can download, read, keep and delete.
class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AsyncValue<List<LibBook>> cat = ref.watch(libraryCatalogueProvider);
    final LibraryState lib = ref.watch(libraryProvider);
    final String aud = ref.watch(libraryAudienceProvider);
    final String catKey = ref.watch(libraryCategoryProvider);
    final bool mine = ref.watch(libraryOnlyMineProvider);

    // What is listed: the online catalogue, plus saved books the catalogue no
    // longer lists (so a saved book is never lost from view).
    final List<LibBook> online = cat.valueOrNull ?? <LibBook>[];
    final Set<String> onlineIds = <String>{for (final LibBook b in online) b.id};
    final List<LibBook> all = <LibBook>[
      ...online,
      for (final SavedBook s in lib.saved.values)
        if (!onlineIds.contains(s.book.id)) s.book,
    ];
    final List<LibBook> shown = <LibBook>[
      for (final LibBook b in all)
        if ((aud == 'all' || b.audience == aud || b.audience == 'all') &&
            (catKey == 'all' || b.category == catKey) &&
            (!mine || lib.saved.containsKey(b.id)))
          b,
    ];
    final Set<String> cats = <String>{for (final LibBook b in all) b.category};

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
        children: <Widget>[
          const ScreenHeader(title: 'Books', close: true),
          const ScholarReviewNote(
            reviewKey: 'library',
            detail: kScholarReviewNeededDetail,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Text(
              'Download a book, read it here, keep it or delete it. Saved books '
              'open with no connection.',
              style: AppText.bodyMuted,
            ),
          ),
          Wrap(spacing: 8, runSpacing: 8, children: <Widget>[
            ChoiceChip(
              label: const Text('All books'),
              selected: !mine,
              onSelected: (_) => ref.read(libraryOnlyMineProvider.notifier).state = false,
            ),
            ChoiceChip(
              label: m.Text('On this device (${lib.saved.length})'),
              selected: mine,
              onSelected: (_) => ref.read(libraryOnlyMineProvider.notifier).state = true,
            ),
          ]),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: <Widget>[
              for (final (String, String) a in kLibAudiences)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: ChoiceChip(
                    label: m.Text(a.$2),
                    selected: aud == a.$1,
                    onSelected: (_) => ref.read(libraryAudienceProvider.notifier).state = a.$1,
                  ),
                ),
            ]),
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: <Widget>[
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: ChoiceChip(
                  label: const Text('Every shelf'),
                  selected: catKey == 'all',
                  onSelected: (_) => ref.read(libraryCategoryProvider.notifier).state = 'all',
                ),
              ),
              for (final (String, String) c in kLibCategories)
                if (cats.contains(c.$1))
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: m.Text(c.$2),
                      selected: catKey == c.$1,
                      onSelected: (_) =>
                          ref.read(libraryCategoryProvider.notifier).state = c.$1,
                    ),
                  ),
            ]),
          ),
          const SizedBox(height: 14),
          if (cat.isLoading && all.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator(color: AppColors.gold)),
            )
          else if (cat.hasError && all.isEmpty)
            GlassCard(
              padding: const EdgeInsets.all(16),
              onTap: () => ref.invalidate(libraryCatalogueProvider),
              child: Text(
                'The shelves could not load. Check your connection. Tap to try again.',
                style: AppText.body,
              ),
            )
          else if (shown.isEmpty)
            GlassCard(
              padding: const EdgeInsets.all(16),
              child: Text(
                mine
                    ? 'No books are saved on this device yet. Open All books and download one.'
                    : 'No books on this shelf yet. A book is listed only once its licence '
                        'is recorded, and it is marked until a scholar has reviewed it.',
                style: AppText.body,
              ),
            )
          else
            for (final LibBook b in shown) _BookCard(book: b),
        ],
      ),
    );
  }
}

/// One picture of a book: the saved copy when there is one, otherwise (for a
/// cover on the shelf, when [fromSite] is true) the site's copy. The bytes are
/// read once per file, never again on a rebuild.
class BookImage extends ConsumerStatefulWidget {
  const BookImage({
    required this.book,
    required this.file,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fromSite = false,
    this.label = '',
    super.key,
  });
  final LibBook book;
  final String file;
  final double? width;
  final double? height;
  final BoxFit fit;
  final bool fromSite;
  final String label;

  @override
  ConsumerState<BookImage> createState() => _BookImageState();
}

class _BookImageState extends ConsumerState<BookImage> {
  Uint8List? _bytes;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(BookImage old) {
    super.didUpdateWidget(old);
    if (old.book.id != widget.book.id ||
        old.file != widget.file ||
        old.book.version != widget.book.version) {
      _done = false;
      _bytes = null;
      _load();
    }
  }

  Future<void> _load() async {
    final LibBook b = widget.book;
    final String f = widget.file;
    Uint8List? got;
    try {
      got = await ref.read(libraryProvider.notifier).readFile(b, f);
      if (got == null && widget.fromSite) {
        final http.Response r = await ref
            .read(libraryHttpProvider)
            .get(Uri.parse(b.fileUrl(ref.read(libraryBaseProvider), f)))
            .timeout(const Duration(seconds: 20));
        if (r.statusCode == 200 && r.bodyBytes.isNotEmpty) got = r.bodyBytes;
      }
    } catch (e) {
      debugPrint('Library: could not load ${b.id}/$f: $e');
    }
    if (!mounted || widget.book.id != b.id || widget.file != f) return;
    setState(() {
      _bytes = got;
      _done = true;
    });
  }

  Widget _box(Widget child) => Container(
        width: widget.width,
        height: widget.height ?? 120,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.navy,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColors.goldDark),
        ),
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    final Uint8List? d = _bytes;
    if (!_done) {
      return _box(const SizedBox(
        width: 20,
        height: 20,
        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.gold),
      ));
    }
    if (d == null) {
      return _box(const Icon(Icons.menu_book_outlined, color: AppColors.gold));
    }
    return Semantics(
      image: true,
      label: widget.label,
      child: Image.memory(
        d,
        width: widget.width,
        height: widget.height,
        fit: widget.fit,
        gaplessPlayback: true,
        errorBuilder: (BuildContext c, Object e, StackTrace? st) {
          debugPrint('Library: could not draw ${widget.book.id}/${widget.file}: $e');
          return _box(const Icon(Icons.broken_image_outlined, color: AppColors.goldDark));
        },
      ),
    );
  }
}

/// The cover shown on the shelf and in the sheet.
class BookCover extends StatelessWidget {
  const BookCover({required this.book, this.size = 72, super.key});
  final LibBook book;
  final double size;

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: BookImage(
          book: book,
          file: book.cover,
          width: size,
          height: size * 1.35,
          fromSite: true,
          label: 'Cover of ${book.title}',
        ),
      );
}

class _BookCard extends ConsumerWidget {
  const _BookCard({required this.book});
  final LibBook book;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final LibraryState lib = ref.watch(libraryProvider);
    final bool saved = lib.saved.containsKey(book.id);
    final LibProgress? prog = lib.active[book.id];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(12),
        onTap: () => showBookSheet(context, book),
        semanticsLabel: '${book.title}, ${book.author}',
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
          BookCover(book: book),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
              m.Text(book.title, style: AppText.titleMedium),
              if (book.subtitle.isNotEmpty)
                m.Text(book.subtitle, style: AppText.bodyMuted.copyWith(fontSize: 13)),
              const SizedBox(height: 2),
              m.Text(book.author, style: AppText.caption),
              const SizedBox(height: 4),
              m.Text(
                '${libAudienceLabel(book.audience)} · ${libCategoryLabel(book.category)}'
                ' · ${book.pages} pages · ${libSizeText(book.totalBytes)}',
                style: AppText.caption,
              ),
              if (book.reviewNeeded)
                const Padding(
                  padding: EdgeInsets.only(top: 4),
                  child: Text(kScholarReviewNeeded,
                      style: TextStyle(color: AppColors.goldLight, fontSize: 12)),
                ),
              const SizedBox(height: 8),
              BookActions(book: book, saved: saved, progress: prog),
            ]),
          ),
        ]),
      ),
    );
  }
}

/// Download / progress / Read / Update / Delete for one book.
class BookActions extends ConsumerWidget {
  const BookActions({required this.book, required this.saved, required this.progress, super.key});
  final LibBook book;
  final bool saved;
  final LibProgress? progress;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final LibraryController c = ref.read(libraryProvider.notifier);
    final LibProgress? p = progress;
    if (p != null && !p.failed) {
      return Row(children: <Widget>[
        Expanded(
          child: LinearProgressIndicator(
            value: p.fraction == 0 ? null : p.fraction,
            color: AppColors.gold,
            backgroundColor: AppColors.navy,
          ),
        ),
        const SizedBox(width: 8),
        m.Text('${(p.fraction * 100).round()}%', style: AppText.caption),
      ]);
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
      if (p != null && p.failed)
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: m.Text(p.error!, style: AppText.caption.copyWith(color: AppColors.destructive)),
        ),
      Wrap(spacing: 8, runSpacing: 6, children: <Widget>[
        if (saved)
          FilledButton.icon(
            onPressed: () => context.open(
                '${AppRoutes.libraryRead}?id=${Uri.encodeQueryComponent(book.id)}'),
            icon: const Icon(Icons.menu_book),
            label: const Text('Read'),
          )
        else
          FilledButton.icon(
            onPressed: () => c.download(book),
            icon: const Icon(Icons.download),
            label: m.Text(p != null && p.failed
                ? 'Try again'
                : 'Download · ${libSizeText(book.totalBytes)}'),
          ),
        if (saved && c.hasUpdate(book))
          OutlinedButton.icon(
            onPressed: () => c.download(book),
            icon: const Icon(Icons.update),
            label: const Text('Update'),
          ),
        if (saved)
          OutlinedButton.icon(
            onPressed: () => confirmDeleteBook(context, ref, book),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete'),
          ),
      ]),
    ]);
  }
}

Future<void> confirmDeleteBook(BuildContext context, WidgetRef ref, LibBook book) async {
  final bool? yes = await showDialog<bool>(
    context: context,
    builder: (BuildContext c) => AlertDialog(
      title: const Text('Delete this book?'),
      content: m.Text(
          '“${book.title}” will be removed from this device. You can download it '
          'again any time.'),
      actions: <Widget>[
        TextButton(onPressed: () => Navigator.of(c).pop(false), child: const Text('Keep it')),
        TextButton(onPressed: () => Navigator.of(c).pop(true), child: const Text('Delete')),
      ],
    ),
  );
  if (yes == true) await ref.read(libraryProvider.notifier).delete(book.id);
}

/// The detail sheet: what the book is, who made it, where its licence comes from.
void showBookSheet(BuildContext context, LibBook book) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.deepBlue,
    builder: (BuildContext c) => Consumer(
      builder: (BuildContext c, WidgetRef ref, _) {
        final LibraryState lib = ref.watch(libraryProvider);
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                BookCover(book: book, size: 90),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                    m.Text(book.title, style: AppText.titleMedium),
                    if (book.subtitle.isNotEmpty) m.Text(book.subtitle, style: AppText.bodyMuted),
                    m.Text(book.author, style: AppText.caption),
                  ]),
                ),
              ]),
              const SizedBox(height: 12),
              m.Text(book.summary, style: AppText.body),
              const SizedBox(height: 10),
              if (book.reviewNeeded || book.reviewed)
                ScholarReviewNote(
                  reviewKey: 'library',
                  reviewedBy: book.reviewedBy,
                  reviewedOn: book.reviewedOn,
                  detail: kScholarReviewNeededDetail,
                ),
              m.Text('Licence: ${book.licence.name}', style: AppText.caption),
              if (book.licence.credit.isNotEmpty)
                m.Text(book.licence.credit, style: AppText.caption),
              if (book.licence.notes.isNotEmpty)
                m.Text(book.licence.notes, style: AppText.caption),
              m.Text('Source: ${book.licence.sourceUrl == 'app' ? 'written for this app' : book.licence.sourceUrl}',
                  style: AppText.caption),
              const SizedBox(height: 14),
              BookActions(
                book: book,
                saved: lib.saved.containsKey(book.id),
                progress: lib.active[book.id],
              ),
            ]),
          ),
        );
      },
    ),
  );
}
