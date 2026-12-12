import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../quran/application/quran_providers.dart';
import '../../quran/domain/quran_models.dart';
import '../../quran/domain/quran_texts.dart';
import '../data/prophets_history_provider.dart';

/// The label a prophet's account carries (Established, Interpretive,
/// Disputed in the sources …). Shown as an icon plus words, never colour
/// alone. Nothing is drawn when the data has no label.
class ProphetLabelChip extends StatelessWidget {
  const ProphetLabelChip(this.label, {super.key});
  final String? label;

  @override
  Widget build(BuildContext context) {
    final String? l = label;
    if (l == null || l.isEmpty) return const SizedBox.shrink();
    final bool established = l.toLowerCase().startsWith('established');
    return Semantics(
      label: 'Label: $l',
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.gold.withValues(alpha: 0.7)),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: <Widget>[
          Icon(established ? Icons.check_circle_outline : Icons.help_outline,
              size: 14, color: AppColors.gold),
          const SizedBox(width: 5),
          Flexible(
            child: Text(l,
                style: AppText.bodyMuted
                    .copyWith(fontSize: 12, color: AppColors.gold)),
          ),
        ]),
      ),
    );
  }
}

/// A rounded box whose outline is solid or dashed. The two layers of a
/// prophet's page differ by this outline as well as by their headings.
///
/// A long list of rows shows only the first [collapseAfter] and puts the rest
/// behind a counted "Show N more" toggle, so one prophet's page stays short.
class LayerBox extends StatefulWidget {
  const LayerBox({
    required this.title,
    required this.rows,
    required this.dashed,
    this.chips = const <String>[],
    this.collapseAfter,
    this.moreNoun = 'more',
    super.key,
  });
  final List<String> chips;
  final String title;

  /// Each row is a built widget (a Qur'an line or a hadith line).
  final List<Widget> rows;
  final bool dashed;

  /// When set and there are more rows than this, only this many show at first.
  final int? collapseAfter;

  /// Word after the count in the toggle, e.g. 'hadith' in "Show 12 more hadith".
  final String moreNoun;

  @override
  State<LayerBox> createState() => _LayerBoxState();
}

class _LayerBoxState extends State<LayerBox> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final int? limit = widget.collapseAfter;
    final bool collapsible = limit != null && widget.rows.length > limit;
    final List<Widget> shown = (collapsible && !_expanded)
        ? widget.rows.take(limit).toList()
        : widget.rows;
    final int hidden = collapsible ? widget.rows.length - limit : 0;
    return CustomPaint(
      foregroundPainter: _OutlinePainter(dashed: widget.dashed),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
          Text(widget.title, style: AppText.titleMedium.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          for (final Widget r in shown)
            Padding(padding: const EdgeInsets.only(bottom: 10), child: r),
          if (collapsible)
            Semantics(
              button: true,
              expanded: _expanded,
              child: TextButton.icon(
                key: const Key('layer-toggle'),
                onPressed: () => setState(() => _expanded = !_expanded),
                style: TextButton.styleFrom(
                    minimumSize: const Size(48, 48),
                    foregroundColor: AppColors.gold),
                icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more,
                    size: 20),
                label: Text(_expanded
                    ? 'Show fewer'
                    : 'Show $hidden more ${widget.moreNoun}'),
              ),
            ),
          if (widget.chips.isNotEmpty)
            Wrap(spacing: 8, runSpacing: 8, children: <Widget>[
              for (final String c in widget.chips)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: AppColors.gold.withValues(alpha: 0.6)),
                  ),
                  child: Text(c, style: AppText.bodyMuted.copyWith(fontSize: 12.5)),
                ),
            ]),
        ]),
      ),
    );
  }
}

class _OutlinePainter extends CustomPainter {
  _OutlinePainter({required this.dashed});
  final bool dashed;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()
      ..color = AppColors.gold.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    final Path path = Path()
      ..addRRect(RRect.fromRectAndRadius(
          Offset.zero & size, const Radius.circular(16)));
    if (!dashed) {
      canvas.drawPath(path, p);
      return;
    }
    for (final metric in path.computeMetrics()) {
      double d = 0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, d + 6), p);
        d += 11;
      }
    }
  }

  @override
  bool shouldRepaint(_OutlinePainter old) => old.dashed != dashed;
}

/// "7:65-72" -> surah 7, ayahs 65 to 72. "10:98" -> one ayah. Null for
/// anything that is not a Qur'an reference.
({int surah, int from, int to})? parseVerseRef(String? ref) {
  if (ref == null) return null;
  final RegExpMatch? m =
      RegExp(r'^\s*(\d{1,3}):(\d{1,3})(?:\s*[-\u2013]\s*(\d{1,3}))?\s*$')
          .firstMatch(ref);
  if (m == null) return null;
  final int surah = int.parse(m.group(1)!);
  final int from = int.parse(m.group(2)!);
  final int to = m.group(3) == null ? from : int.parse(m.group(3)!);
  if (surah < 1 || surah > 114 || from < 1 || to < from) return null;
  return (surah: surah, from: from, to: to);
}

/// A Qur'an line: the reference, the note, and a button that opens the
/// translation of those verses, read from the bundled text (never copied).
/// A reference that cannot be read shows the note alone.
class QuranRow extends StatelessWidget {
  const QuranRow({required this.ref, this.note, super.key});
  final String? ref;
  final String? note;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
      if (ref != null) Text('Qur\u2019an $ref', style: AppText.eyebrow),
      if (note != null)
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(note!, style: AppText.bodyMuted.copyWith(height: 1.5)),
        ),
      if (parseVerseRef(ref) != null) VerseText(ref: ref!),
    ]);
  }
}

/// One hadith line: collection and number, the grade and who gave it.
class HadithRow extends StatelessWidget {
  const HadithRow({required this.item, super.key});
  final ProphetTraditionItem item;

  @override
  Widget build(BuildContext context) {
    final List<String> head = <String>[
      if (item.ref != null) item.ref!,
      if (item.grade != null) item.grade!,
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
      if (head.isNotEmpty) Text(head.join(' \u00b7 '), style: AppText.eyebrow),
      if (item.grader != null)
        Text('Graded by ${item.grader}',
            style: AppText.bodyMuted.copyWith(fontSize: 12)),
      if (item.summary != null)
        Padding(
          padding: const EdgeInsets.only(top: 2),
          child: Text(item.summary!, style: AppText.bodyMuted.copyWith(height: 1.5)),
        ),
    ]);
  }
}

/// The translation of a verse or a run of verses, shown when the person
/// asks. If the text cannot be loaded nothing else on the page changes.
class VerseText extends ConsumerStatefulWidget {
  const VerseText({required this.ref, super.key});
  final String ref;

  @override
  ConsumerState<VerseText> createState() => _VerseTextState();
}

class _VerseTextState extends ConsumerState<VerseText> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final ({int surah, int from, int to}) r = parseVerseRef(widget.ref)!;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
      TextButton.icon(
        key: Key('verse-toggle-${widget.ref}'),
        onPressed: () => setState(() => _open = !_open),
        icon: Icon(_open ? Icons.expand_less : Icons.expand_more,
            size: 18, color: AppColors.gold),
        label: Text(_open ? 'Hide the verses' : 'Read the verses',
            style: AppText.bodyMuted.copyWith(color: AppColors.gold)),
        style: TextButton.styleFrom(
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 4),
          alignment: Alignment.centerLeft,
        ),
      ),
      if (_open) _verses(r),
    ]);
  }

  Widget _verses(({int surah, int from, int to}) r) {
    final AsyncValue<Surah> surah = ref.watch(surahProvider(r.surah));
    return surah.when(
      loading: () => const SizedBox(height: 24),
      error: (Object e, StackTrace s) => Text(
        'These verses could not be loaded.',
        key: Key('verse-error-${widget.ref}'),
        style: AppText.bodyMuted,
      ),
      data: (Surah s) {
        final List<Ayah> ayahs = <Ayah>[
          for (final Ayah a in s.ayahs)
            if (a.number >= r.from && a.number <= r.to) a,
        ];
        if (ayahs.isEmpty) {
          return Text('These verses could not be loaded.',
              key: Key('verse-error-${widget.ref}'), style: AppText.bodyMuted);
        }
        final String credit =
            (ref.watch(quranTextsProvider).value ?? QuranTexts.fallback)
                .translation
                .short;
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
          for (final Ayah a in ayahs)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text('${s.meta.number}:${a.number}  ${a.english}',
                  key: Key('verse-${s.meta.number}:${a.number}'),
                  style: AppText.bodyMuted.copyWith(height: 1.55)),
            ),
          Text('English: $credit.',
              style: AppText.bodyMuted.copyWith(fontSize: 12)),
        ]);
      },
    );
  }
}
