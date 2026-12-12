import 'package:flutter/material.dart' hide Text;

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/tr_text.dart';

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
class LayerBox extends StatelessWidget {
  const LayerBox({
    required this.title,
    required this.items,
    required this.dashed,
    this.chips = const <String>[],
    super.key,
  });
  final List<String> chips;
  final String title;
  final List<String> items;
  final bool dashed;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      foregroundPainter: _OutlinePainter(dashed: dashed),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
          Text(title, style: AppText.titleMedium.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          for (final String s in items)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[
                const Text('•  '),
                Expanded(child: Text(s, style: AppText.bodyMuted.copyWith(height: 1.5))),
              ]),
            ),
          if (chips.isNotEmpty)
            Wrap(spacing: 8, runSpacing: 8, children: <Widget>[
              for (final String c in chips)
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
