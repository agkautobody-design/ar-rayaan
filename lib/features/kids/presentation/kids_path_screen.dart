import 'package:flutter/material.dart' hide Text;
import '../../../app/theme/widgets/tr_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../academy/application/academy_providers.dart';
import '../../academy/application/family_service.dart';
import '../../academy/presentation/widgets/parent_gate.dart';
import '../domain/kids_path.dart';

/// /kids/path - one small list of steps for the child, in order, starting at
/// the level a parent chose. Only existing children's content is used. Ticks
/// are saved on this device only.
class KidsPathScreen extends ConsumerStatefulWidget {
  const KidsPathScreen({super.key});

  @override
  ConsumerState<KidsPathScreen> createState() => _KidsPathScreenState();
}

class _KidsPathScreenState extends ConsumerState<KidsPathScreen> {
  String? _childId;
  KidsLevel _level = KidsLevel.starting;
  Set<String> _done = <String>{};
  bool _loaded = false;
  bool _showEarlier = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final FamilyService fam = ref.read(familyServiceProvider);
    final String? id = await fam.activeChildId();
    final String level = await fam.kidsLevel(id);
    final Set<String> done = await fam.kidsPathDone(id);
    if (!mounted) return;
    setState(() {
      _childId = id;
      _level = KidsLevel.fromId(level);
      _done = done;
      _loaded = true;
    });
  }

  Future<void> _toggle(KidsPathStep s, bool done) async {
    setState(() {
      done ? _done.add(s.id) : _done.remove(s.id);
      _done = Set<String>.of(_done);
    });
    await ref.read(familyServiceProvider).setKidsPathDone(_childId, s.id, done);
  }

  Future<void> _changeLevel() async {
    if (!await requireParent(context, ref)) return;
    if (!mounted) return;
    final KidsLevel? picked = await showDialog<KidsLevel>(
      context: context,
      builder: (BuildContext ctx) => SimpleDialog(
        semanticLabel: 'Choose the level',
        backgroundColor: const Color(0xFF0A0F18),
        title: Text('Where should the path start?', style: AppText.titleMedium),
        children: <Widget>[
          for (final KidsLevel l in KidsLevel.values)
            SimpleDialogOption(
              key: Key('kids-level-${l.id}'),
              onPressed: () => Navigator.pop(ctx, l),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(l.title, style: AppText.body),
                    Text(l.blurb, style: AppText.bodyMuted.copyWith(fontSize: 14)),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
    if (picked == null) return;
    await ref.read(familyServiceProvider).setKidsLevel(_childId, picked.id);
    if (!mounted) return;
    setState(() {
      _level = picked;
      _showEarlier = false;
    });
  }

  IconData _icon(KidsStepKind k) => switch (k) {
        KidsStepKind.letter => Icons.abc,
        KidsStepKind.surah => Icons.menu_book_outlined,
        KidsStepKind.dua => Icons.back_hand_outlined,
        KidsStepKind.story => Icons.auto_stories_outlined,
      };

  Widget _row(KidsPathStep s, Set<String> done, {required bool isNext}) {
    final bool isDone = done.contains(s.id);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        key: Key('kids-path-${s.id}'),
        strong: isNext,
        semanticsLabel: '${s.title}. ${s.subtitle}.${isDone ? ' Done.' : ''}',
        onTap: () => context.open(s.route),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: <Widget>[
            Icon(_icon(s.kind), color: AppColors.gold),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(s.title,
                      style: AppText.titleMedium.copyWith(fontSize: 18)),
                  Text(isNext ? 'Next: ${s.subtitle}' : s.subtitle,
                      style: AppText.bodyMuted.copyWith(fontSize: 14)),
                ],
              ),
            ),
            IconButton(
              key: Key('kids-path-tick-${s.id}'),
              tooltip: isDone ? 'Mark as not done' : 'Mark as done',
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              onPressed: () => _toggle(s, !isDone),
              icon: Icon(
                isDone ? Icons.check_circle : Icons.circle_outlined,
                color: AppColors.gold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = ref.watch(academyProgressProvider);
    // With a child chosen, only THAT child's finished letter lessons count,
    // so a sibling's progress never shows as done for them. With nobody
    // chosen the device-wide record is used.
    Set<String>? childLetters;
    if (_childId != null) {
      try {
        final Map<String, dynamic>? p =
            ref.watch(progressProvider(_childId!)).valueOrNull;
        childLetters = <String>{
          for (final Object? k in ((p?['lessons'] as Map?) ?? const {}).keys)
            if ('$k'.startsWith('letters-')) '$k',
        };
      } catch (_) {}
    }
    final Set<String> done = <String>{
      ..._done,
      if (childLetters != null)
        ...childLetters
      else
        for (final e in progress.entries)
          if (e.key.startsWith('letters-') && e.value.completed) e.key,
    };
    final KidsPathView view = kidsPathView(_level, done);
    return ScenicScaffold.pattern(
      body: SafeArea(
        child: !_loaded
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                children: <Widget>[
                  const ScreenHeader(title: 'My path', showSettings: false),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 4, 4, 8),
                    child: Text(
                      'One small step at a time. Tap a step to open it, and '
                      'tick it when you are done.',
                      style: AppText.body.copyWith(fontSize: 17, height: 1.4),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text('Level: ${_level.title}',
                            key: const Key('kids-path-level'),
                            style: AppText.bodyMuted),
                        Text('${view.doneCount} of ${view.totalCount} done',
                            key: const Key('kids-path-count'),
                            style: AppText.bodyMuted),
                        TextButton(
                          key: const Key('kids-path-change-level'),
                          onPressed: _changeLevel,
                          child: Text('A grown-up can change the level',
                              style: AppText.body.copyWith(fontSize: 14)),
                        ),
                      ],
                    ),
                  ),
                  if (view.earlier.isNotEmpty) ...<Widget>[
                    TextButton(
                      key: const Key('kids-path-earlier-toggle'),
                      onPressed: () =>
                          setState(() => _showEarlier = !_showEarlier),
                      child: Text(_showEarlier
                          ? 'Hide earlier steps'
                          : 'Show earlier steps (${view.earlier.length})'),
                    ),
                    if (_showEarlier)
                      for (final KidsPathStep s in view.earlier)
                        _row(s, done, isNext: false),
                  ],
                  for (final KidsPathStep s in view.current)
                    _row(s, done, isNext: identical(s, view.next)),
                  if (view.next == null)
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text('You finished every step. Well done!',
                          key: const Key('kids-path-finished'),
                          style: AppText.body),
                    ),
                ],
              ),
      ),
    );
  }
}
