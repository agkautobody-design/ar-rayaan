import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart' show Clipboard, ClipboardData;
import '../../../app/theme/widgets/tr_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/gold_button.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../application/noor_providers.dart';
import '../domain/noor_entry.dart';
import 'reflection_editor.dart';

const List<String> _days = <String>[
  'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
];
const List<String> _months = <String>[
  'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
  'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
];

/// "Today", "Yesterday" or "Sun 13 Dec 2026". Empty when the date is unknown
/// (reflections saved before dates were kept).
String reflectionDateLabel(DateTime? at, DateTime now) {
  if (at == null) return '';
  final DateTime d = DateTime(at.year, at.month, at.day);
  final DateTime t = DateTime(now.year, now.month, now.day);
  final int diff = t.difference(d).inDays;
  if (diff == 0) return 'Today';
  if (diff == 1) return 'Yesterday';
  return '${_days[at.weekday - 1]} ${at.day} ${_months[at.month - 1]} ${at.year}';
}

/// /noor/reflections — a private journal of what the person wrote about
/// NOOR, newest first. They can write here directly, tap one to read, edit,
/// copy or delete it, and search once there are a few. Kept on this device.
class ReflectionsScreen extends ConsumerStatefulWidget {
  const ReflectionsScreen({super.key});

  @override
  ConsumerState<ReflectionsScreen> createState() => _ReflectionsState();
}

class _ReflectionsState extends ConsumerState<ReflectionsScreen> {
  String _query = '';

  /// Write a new one, tied to today's NOOR when it has loaded.
  Future<void> _write() async {
    // Wait for today's NOOR (it is bundled, so this is quick) so the
    // reflection is tied to the verse or hadith of the day.
    NoorEntry? noor;
    try {
      noor = await ref.read(todayNoorProvider.future);
    } catch (_) {
      noor = null;
    }
    if (!mounted) return;
    final String? text = await showReflectionEditor(
      context,
      about: noor?.source,
      prompt: noor?.prompt,
    );
    if (text == null || text.isEmpty) return;
    await ref.read(noorReflectionsProvider.notifier).add(
      text,
      meta: ReflectionMeta(
        at: DateTime.now(),
        source: noor?.source,
        prompt: noor?.prompt,
      ),
    );
    if (!mounted) return;
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      const SnackBar(content: Text('Saved to My Reflections')),
    );
  }

  Future<void> _edit(int index, String current) async {
    final String? text = await showReflectionEditor(
      context,
      initial: current,
      editing: true,
    );
    if (text == null || text.isEmpty) return;
    await ref.read(noorReflectionsProvider.notifier).update(index, text);
  }

  Future<void> _delete(int index) async {
    final bool? yes = await showDialog<bool>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        semanticLabel: 'Delete this reflection?',
        title: const Text('Delete this reflection?'),
        content: const Text('It will be removed from this device.'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Keep'),
          ),
          TextButton(
            key: const Key('reflection-delete-confirm'),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (yes ?? false) {
      await ref.read(noorReflectionsProvider.notifier).removeAt(index);
    }
  }

  Future<void> _copy(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      const SnackBar(content: Text('Copied')),
    );
  }

  Future<void> _view(int index, String text, ReflectionMeta? meta) {
    final String when = reflectionDateLabel(meta?.at, DateTime.now());
    return showDialog<void>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        semanticLabel: 'Your reflection',
        title: const Text('Your reflection'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (when.isNotEmpty || meta?.source != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    <String>[
                      if (when.isNotEmpty) when,
                      if (meta?.source != null) meta!.source!,
                    ].join(' · '),
                    style: AppText.bodyMuted.copyWith(fontSize: 12),
                  ),
                ),
              if (meta?.prompt != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    meta!.prompt!,
                    style: AppText.bodyMuted.copyWith(
                      fontSize: 12,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              SelectableText(text),
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            key: const Key('reflection-delete'),
            onPressed: () {
              Navigator.of(ctx).pop();
              _delete(index);
            },
            child: const Text('Delete'),
          ),
          TextButton(
            key: const Key('reflection-copy'),
            onPressed: () {
              Navigator.of(ctx).pop();
              _copy(text);
            },
            child: const Text('Copy'),
          ),
          TextButton(
            key: const Key('reflection-edit'),
            onPressed: () {
              Navigator.of(ctx).pop();
              _edit(index, text);
            },
            child: const Text('Edit'),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  String _everything(List<String> items, NoorReflectionsController c) {
    final DateTime now = DateTime.now();
    final StringBuffer b = StringBuffer('My Reflections — Ar-Rayaan\n');
    for (int i = 0; i < items.length; i++) {
      final ReflectionMeta? m = c.metaAt(i);
      final String when = reflectionDateLabel(m?.at, now);
      b.write('\n— ');
      b.write(<String>[
        if (when.isNotEmpty) when,
        if (m?.source != null) m!.source!,
      ].join(' · '));
      b.write('\n${items[i]}\n');
    }
    return b.toString();
  }

  @override
  Widget build(BuildContext context) {
    final List<String> items = ref.watch(noorReflectionsProvider);
    final NoorReflectionsController ctrl = ref.read(
      noorReflectionsProvider.notifier,
    );
    final DateTime now = DateTime.now();
    final String q = _query.trim().toLowerCase();
    final List<int> shown = <int>[
      for (int i = 0; i < items.length; i++)
        if (q.isEmpty || items[i].toLowerCase().contains(q)) i,
    ];

    return ScenicScaffold.pattern(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: <Widget>[
            const ScreenHeader(title: 'My Reflections'),
            GoldButton(
              key: const Key('reflection-new'),
              label: 'Write a reflection',
              trailing: const Icon(Icons.edit_outlined, size: 18),
              onPressed: _write,
            ),
            const SizedBox(height: 12),
            if (items.isEmpty)
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Nothing saved yet.',
                      key: const Key('reflections-empty'),
                      style: AppText.titleMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Write a few words about what moved you, a verse you '
                      'read, or something you are grateful for. Only you can '
                      'see them — they stay on this device.',
                      style: AppText.bodyMuted.copyWith(height: 1.5),
                    ),
                  ],
                ),
              )
            else ...<Widget>[
              if (items.length >= 5)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextField(
                    key: const Key('reflection-search'),
                    onChanged: (String v) => setState(() => _query = v),
                    style: AppText.body,
                    decoration: InputDecoration(
                      hintText: 'Search my reflections',
                      hintStyle: AppText.bodyMuted,
                      prefixIcon: const Icon(Icons.search, size: 20),
                      filled: true,
                      fillColor: AppColors.night.withValues(alpha: 0.5),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: AppColors.gold.withValues(alpha: 0.2),
                        ),
                      ),
                    ),
                  ),
                ),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      '${items.length} of ${NoorReflectionsController.cap} saved',
                      key: const Key('reflection-count'),
                      style: AppText.bodyMuted.copyWith(fontSize: 12),
                    ),
                  ),
                  TextButton.icon(
                    key: const Key('reflection-copy-all'),
                    onPressed: () => _copy(_everything(items, ctrl)),
                    icon: const Icon(Icons.copy_all_outlined, size: 16),
                    label: const Text('Copy all'),
                  ),
                ],
              ),
              if (items.length >= NoorReflectionsController.cap)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    'You are at the limit. Saving another will remove the '
                    'oldest — use Copy all first to keep a copy.',
                    key: const Key('reflection-limit'),
                    style: AppText.bodyMuted.copyWith(fontSize: 12),
                  ),
                ),
              if (shown.isEmpty)
                GlassCard(
                  child: Text(
                    'No reflections match that search.',
                    style: AppText.bodyMuted,
                  ),
                ),
              for (final int i in shown)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: GlassCard(
                    onTap: () => _view(i, items[i], ctrl.metaAt(i)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        if (reflectionDateLabel(ctrl.metaAt(i)?.at, now)
                                .isNotEmpty ||
                            ctrl.metaAt(i)?.source != null)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Text(
                              <String>[
                                if (reflectionDateLabel(ctrl.metaAt(i)?.at, now)
                                    .isNotEmpty)
                                  reflectionDateLabel(ctrl.metaAt(i)?.at, now),
                                if (ctrl.metaAt(i)?.source != null)
                                  ctrl.metaAt(i)!.source!,
                              ].join(' · '),
                              key: Key('reflection-when-$i'),
                              style: AppText.eyebrow,
                            ),
                          ),
                        Text(
                          items[i],
                          key: Key('reflection-$i'),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: AppText.body.copyWith(
                            color: AppColors.sand,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
