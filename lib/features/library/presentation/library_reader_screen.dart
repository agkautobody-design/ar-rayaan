import 'dart:typed_data';

import 'package:flutter/material.dart' hide Text;
import 'package:flutter/material.dart' as m show Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../app/core/providers.dart' show sharedPreferencesProvider;
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../reading/presentation/arabic_block.dart';
import '../application/library_controller.dart';
import '../domain/library_models.dart';

/// Reads a saved book page by page, with its pictures. Works with no
/// connection: everything comes from the files saved on this device.
class LibraryReaderScreen extends ConsumerStatefulWidget {
  const LibraryReaderScreen({required this.bookId, super.key});
  final String? bookId;

  @override
  ConsumerState<LibraryReaderScreen> createState() => _LibraryReaderScreenState();
}

class _LibraryReaderScreenState extends ConsumerState<LibraryReaderScreen> {
  PageController? _pc;
  LibPack? _pack;
  bool _loaded = false;
  int _page = 0;

  String get _pageKey => 'ar.lib.page.${widget.bookId}';

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    final SavedBook? s = ref.read(libraryProvider).saved[widget.bookId];
    LibPack? pack;
    if (s != null) pack = await ref.read(libraryProvider.notifier).readPack(s.book);
    int start = 0;
    try {
      final SharedPreferences p = ref.read(sharedPreferencesProvider);
      start = p.getInt(_pageKey) ?? 0;
    } catch (_) {}
    if (pack != null) start = start.clamp(0, pack.pages.length - 1);
    if (!mounted) return;
    setState(() {
      _pack = pack;
      _page = start;
      _pc = PageController(initialPage: start);
      _loaded = true;
    });
  }

  void _go(int to) {
    final LibPack? p = _pack;
    if (p == null || to < 0 || to >= p.pages.length) return;
    _pc?.animateToPage(to,
        duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
  }

  void _changed(int i) {
    setState(() => _page = i);
    try {
      ref.read(sharedPreferencesProvider).setInt(_pageKey, i);
    } catch (_) {}
  }

  @override
  void dispose() {
    _pc?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final SavedBook? s = ref.watch(libraryProvider).saved[widget.bookId];
    final LibPack? pack = _pack;
    if (!_loaded) {
      return const Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(child: CircularProgressIndicator(color: AppColors.gold)),
      );
    }
    if (s == null || pack == null || pack.pages.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(children: <Widget>[
          const ScreenHeader(title: 'Book', close: true),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: <Widget>[
              Text(
                s == null
                    ? 'This book is not on this device. Download it from Books.'
                    : 'This book’s files could not be read. Delete it and download it again.',
                style: AppText.body,
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () => context.go(AppRoutes.library),
                child: const Text('Back to Books'),
              ),
            ]),
          ),
        ]),
      );
    }
    final LibBook book = s.book;
    final int n = pack.pages.length;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(children: <Widget>[
        ScreenHeader(title: book.title, close: true, titleMaxLines: 1),
        Expanded(
          child: PageView.builder(
            controller: _pc,
            itemCount: n,
            onPageChanged: _changed,
            itemBuilder: (BuildContext c, int i) =>
                _BookPage(book: book, page: pack.pages[i], index: i),
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
            child: Row(children: <Widget>[
              IconButton(
                tooltip: 'Previous page',
                onPressed: _page > 0 ? () => _go(_page - 1) : null,
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: Column(mainAxisSize: MainAxisSize.min, children: <Widget>[
                  m.Text('Page ${_page + 1} of $n', style: AppText.caption),
                  const SizedBox(height: 4),
                  LinearProgressIndicator(
                    value: (_page + 1) / n,
                    color: AppColors.gold,
                    backgroundColor: AppColors.navy,
                  ),
                ]),
              ),
              IconButton(
                tooltip: 'Next page',
                onPressed: _page < n - 1 ? () => _go(_page + 1) : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ]),
          ),
        ),
      ]),
    );
  }
}

class _BookPage extends ConsumerWidget {
  const _BookPage({required this.book, required this.page, required this.index});
  final LibBook book;
  final LibPage page;
  final int index;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Book text is shown as written: it never goes through the app's phrase
    // translation (plain Flutter Text).
    return Directionality(
      textDirection: book.rtl ? TextDirection.rtl : TextDirection.ltr,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: <Widget>[
          for (final LibBlock b in page.blocks) _block(context, ref, b),
        ],
      ),
    );
  }

  Widget _block(BuildContext context, WidgetRef ref, LibBlock b) {
    switch (b.kind) {
      case 'h':
        return Padding(
          padding: const EdgeInsets.only(top: 8, bottom: 10),
          child: m.Text(b.text, style: AppText.titleMedium),
        );
      case 'ar':
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: ArabicBlock(
            arabic: b.text,
            translit: b.translit,
            meaning: b.meaning,
            needsReview: book.reviewNeeded,
            centered: true,
          ),
        );
      case 'quote':
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            border: const BorderDirectional(start: BorderSide(color: AppColors.gold, width: 3)),
            color: AppColors.glassFill,
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
            m.Text(b.text, style: AppText.body.copyWith(fontStyle: FontStyle.italic)),
            if (b.ref.isNotEmpty) m.Text(b.ref, style: AppText.caption),
          ]),
        );
      case 'img':
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: FutureBuilder<Uint8List?>(
            future: ref.read(libraryProvider.notifier).readFile(book, b.file),
            builder: (BuildContext c, AsyncSnapshot<Uint8List?> s) {
              final Uint8List? d = s.data;
              if (d == null) {
                return Container(
                  height: 160,
                  alignment: Alignment.center,
                  color: AppColors.navy,
                  child: s.connectionState == ConnectionState.done
                      ? const Icon(Icons.broken_image_outlined, color: AppColors.goldDark)
                      : const CircularProgressIndicator(color: AppColors.gold),
                );
              }
              return Semantics(
                image: true,
                label: b.alt,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.memory(d, fit: BoxFit.fitWidth, width: double.infinity,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.broken_image_outlined, color: AppColors.goldDark)),
                ),
              );
            },
          ),
        );
      default:
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: m.Text(b.text, style: AppText.body.copyWith(height: 1.6)),
        );
    }
  }
}
