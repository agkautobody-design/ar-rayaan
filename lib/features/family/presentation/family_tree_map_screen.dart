import 'dart:math' as math;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/core/scholar_review.dart';
import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/focus_ring.dart';
import '../../../app/theme/widgets/named_sheet.dart';
import '../../../app/theme/widgets/needs_internet_view.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../elder/application/elder_mode.dart';
import '../../reading/presentation/arabic_block.dart';
import '../../stories/data/stories_repository.dart';
import '../../stories/domain/story.dart';
import '../data/family_tree_provider.dart';
import '../domain/family_paths.dart';

/// The overview map of the Messengers' Tree: a few well-known people, how they
/// connect, and how firmly each link is known. Everything drawn comes from
/// `assets/family/tree.json`; nothing here adds a person, a link or a source.
class FamilyTreeMapScreen extends ConsumerStatefulWidget {
  const FamilyTreeMapScreen({super.key});

  @override
  ConsumerState<FamilyTreeMapScreen> createState() => _FamilyTreeMapScreenState();
}

const List<String> _mainLine = <String>[
  'adam',
  'nuh',
  'ibrahim',
  'ismail',
  'muhammad',
];

/// The branches that leave Ya'qub, each a list of people in order.
const List<List<String>> _yaqubBranches = <List<String>>[
  <String>['yusuf'],
  <String>['musa-harun'],
  <String>['dawud', 'sulayman'],
  <String>['zakariya', 'yahya'],
  <String>['maryam', 'isa'],
];

class _FamilyTreeMapScreenState extends ConsumerState<FamilyTreeMapScreen> {
  bool? _mainLineOverride;
  Set<String> _lit = <String>{};
  FamilyPath? _path;
  String? _pathName;
  bool _noPath = false;
  final Map<String, GlobalKey> _keys = <String, GlobalKey>{};

  GlobalKey _keyFor(String id) => _keys.putIfAbsent(id, () => GlobalKey());

  Color _kindColor(LinkKind k) {
    switch (k) {
      case LinkKind.established:
        return AppColors.goldLight;
      case LinkKind.interpretive:
        return AppColors.sand;
      case LinkKind.disputed:
        return const Color(0xFFE6A96B);
      case LinkKind.gap:
        return AppColors.textFaint;
    }
  }

  static String _kindWord(LinkKind k) {
    switch (k) {
      case LinkKind.established:
        return 'Established';
      case LinkKind.interpretive:
        return 'Interpretive';
      case LinkKind.disputed:
        return 'Disputed in the sources';
      case LinkKind.gap:
        return 'Gap';
    }
  }

  void _clearPath() => setState(() {
        _lit = <String>{};
        _path = null;
        _pathName = null;
        _noPath = false;
      });

  void _showPath(FamilyTreeData data, FamilyNode from) {
    final FamilyPath? p = pathToMuhammad(data, from.id);
    setState(() {
      _path = p;
      _pathName = from.name;
      _noPath = p == null;
      _lit = p == null ? <String>{} : p.ids.toSet();
    });
  }

  void _focusOn(FamilyTreeData data, FamilyNode n) {
    final bool onMap = _mainLine.contains(n.id) ||
        n.id == 'ishaq' ||
        n.id == 'yaqub' ||
        n.isUnplaced ||
        _yaqubBranches.any((List<String> b) => b.contains(n.id));
    if (!onMap) {
      _openNode(data, n);
      return;
    }
    setState(() {
      _path = null;
      _noPath = false;
      _lit = <String>{n.id};
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final BuildContext? c = _keys[n.id]?.currentContext;
      if (c != null) {
        Scrollable.ensureVisible(c,
            duration: const Duration(milliseconds: 250), alignment: 0.3);
      }
    });
  }

  Future<void> _openStory(BuildContext context, FamilyNode node) async {
    final String? id = node.story;
    Story? found;
    if (id != null) {
      try {
        final List<Story> all = await ref.read(storiesProvider.future);
        for (final Story st in all) {
          if (st.id == id) {
            found = st;
            break;
          }
        }
      } catch (_) {
        found = null;
      }
    }
    if (!context.mounted) return;
    if (found != null) {
      context.open(AppRoutes.storyReader, extra: found);
    } else {
      context.open(AppRoutes.stories);
    }
  }

  // ---- links -------------------------------------------------------------

  _Link _link(FamilyTreeData data, String a, String b) {
    final List<String> chain = chainBetween(data, a, b) ?? <String>[a, b];
    return _Link(
      from: a,
      to: b,
      chain: chain,
      kind: linkKindOf(data, chain),
    );
  }

  void _openLink(FamilyTreeData data, _Link l) {
    final FamilyNode? a = data.byId[l.from];
    final FamilyNode? b = data.byId[l.to];
    if (a == null || b == null) return;
    final List<FamilyNode> between = <FamilyNode>[
      for (final String id in l.between)
        if (data.byId[id] != null) data.byId[id]!,
    ];
    _sheet(
      label: 'How these two are linked',
      builder: (BuildContext ctx) => <Widget>[
        Text('${a.name} to ${b.name}', style: AppText.titleMedium),
        const SizedBox(height: 6),
        _KindChip(kind: l.kind, word: _kindWord(l.kind)),
        if (l.kind == LinkKind.gap) ...<Widget>[
          const SizedBox(height: 8),
          Text('Names from tradition, not checked here',
              style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
        ],
        const SizedBox(height: 12),
        if (between.isEmpty)
          Text(
            'These two are linked directly in the sources.',
            style: AppText.body.copyWith(height: 1.55),
          )
        else ...<Widget>[
          Text('IN BETWEEN', style: AppText.eyebrow),
          const SizedBox(height: 4),
          for (final FamilyNode n in between)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                isFoldedRow(n) ? n.name : '${n.name} · ${n.sourceLabel}',
                style: AppText.body.copyWith(height: 1.5),
              ),
            ),
        ],
        for (final FamilyNode n in <FamilyNode>[b, ...between])
          if (n.lineageNote != null) ...<Widget>[
            const SizedBox(height: 10),
            Text('HOW WE KNOW THIS LINK', style: AppText.eyebrow),
            const SizedBox(height: 4),
            Text(n.lineageNote!,
                style: AppText.bodyMuted.copyWith(height: 1.55, fontSize: 13)),
          ],
        const SizedBox(height: 12),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ),
      ],
    );
  }

  // ---- sheets ------------------------------------------------------------

  Future<void> _sheet({
    required String label,
    required List<Widget> Function(BuildContext ctx) builder,
  }) {
    return showNamedSheet<void>(
      label: label,
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0A0F18),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(22, 18, 22, 30),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: builder(ctx),
          ),
        ),
      ),
    );
  }

  void _openHowToRead(FamilyTreeData data) {
    _sheet(
      label: 'How to read this map',
      builder: (BuildContext ctx) => <Widget>[
        Text('How to read this', style: AppText.titleMedium),
        const SizedBox(height: 10),
        const _LegendRow(kind: LinkKind.established, word: 'Established',
            note: 'Stated in the sources named on each card.'),
        const _LegendRow(kind: LinkKind.interpretive, word: 'Interpretive',
            note: 'Comes from scholars’ tradition, not from the Qur’an by name.'),
        const _LegendRow(kind: LinkKind.gap, word: 'Gap',
            note: 'Generations the tradition names with less certainty, or does not list. Tap the line to see who is in between.'),
        const _LegendRow(kind: LinkKind.disputed, word: 'Disputed in the sources',
            note: 'The sources disagree.'),
        const SizedBox(height: 10),
        Text(
          'Each box is a person. Tap a box for their card; tap a line to see how two people are linked. '
          'Ibrahim’s line splits into two rivers: one through Ismail to the Prophet, one through Ishaq and Ya’qub.',
          style: AppText.bodyMuted.copyWith(height: 1.55),
        ),
        const SizedBox(height: 16),
        _GotIt(onPressed: () => Navigator.of(ctx).pop()),
      ],
    );
  }

  void _openSearch(FamilyTreeData data) {
    final TextEditingController ctl = TextEditingController();
    showNamedSheet<void>(
      label: 'Find a prophet',
      context: context,
      isScrollControlled: true,
      avoidKeyboard: true,
      backgroundColor: const Color(0xFF0A0F18),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext ctx) => StatefulBuilder(
        builder: (BuildContext ctx, StateSetter setSheet) {
          final List<FamilyNode> results = searchTree(data, ctl.text);
          return Padding(
            padding: const EdgeInsets.fromLTRB(22, 18, 22, 30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('Find a prophet', style: AppText.titleMedium),
                const SizedBox(height: 10),
                TextField(
                  controller: ctl,
                  autofocus: true,
                  style: AppText.body,
                  decoration: const InputDecoration(
                    hintText: 'A name: Yusuf, Joseph, or in Arabic',
                    prefixIcon: Icon(Icons.search),
                  ),
                  onChanged: (_) => setSheet(() {}),
                ),
                const SizedBox(height: 10),
                if (ctl.text.trim().isNotEmpty && results.isEmpty)
                  Text('No one in this tree has that name.',
                      style: AppText.bodyMuted),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: <Widget>[
                      for (final FamilyNode n in results)
                        _SearchResult(
                          node: n,
                          onShow: () {
                            Navigator.of(ctx).pop();
                            _focusOn(data, n);
                          },
                          onCard: () {
                            Navigator.of(ctx).pop();
                            _openNode(data, n);
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  List<FamilyNode> _childrenOf(FamilyTreeData data, FamilyNode n) {
    final Set<String> ids = <String>{
      ...n.children,
      for (final FamilyNode o in data.nodes)
        if (o.parents.contains(n.id)) o.id,
    };
    return <FamilyNode>[
      for (final FamilyNode o in data.nodes)
        if (ids.contains(o.id)) o,
    ];
  }

  void _openNode(FamilyTreeData data, FamilyNode node) {
    final List<FamilyNode> parents = <FamilyNode>[
      for (final String p in node.parents)
        if (data.byId[p] != null) data.byId[p]!,
    ];
    final List<FamilyNode> spouses = <FamilyNode>[
      for (final String p in node.spouses)
        if (data.byId[p] != null) data.byId[p]!,
    ];
    final List<FamilyNode> kids = _childrenOf(data, node);
    final List<FamilyRelation> relations = <FamilyRelation>[
      for (final FamilyRelation r in node.relations)
        if (data.byId.containsKey(r.id)) r,
    ];
    Widget rel(BuildContext ctx, String title, List<FamilyNode> list) {
      if (list.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: AppText.eyebrow),
            const SizedBox(height: 4),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: <Widget>[
                for (final FamilyNode o in list)
                  _Pill(
                    text: o.name,
                    onTap: () {
                      Navigator.of(ctx).pop();
                      _openNode(data, o);
                    },
                  ),
              ],
            ),
          ],
        ),
      );
    }

    final bool isMuhammad = node.id == 'muhammad';
    _sheet(
      label: 'Family member',
      builder: (BuildContext ctx) => <Widget>[
        Text(node.name, style: AppText.titleMedium),
        if (node.nameAr != null && node.members.isEmpty)
          ArabicBlock(arabic: node.nameAr!, arabicSize: 26),
        for (final FamilyMember m in node.members)
          if (m.nameAr != null) ...<Widget>[
            Text(m.name, style: AppText.bodyMuted),
            ArabicBlock(arabic: m.nameAr!, arabicSize: 24),
          ],
        const SizedBox(height: 4),
        Text('${node.era}', style: AppText.bodyMuted.copyWith(fontSize: 12)),
        const SizedBox(height: 6),
        _KindChip(
          kind: node.sourceLabel == 'Established'
              ? LinkKind.established
              : node.sourceLabel == 'Disputed in the sources'
                  ? LinkKind.disputed
                  : LinkKind.interpretive,
          word: node.sourceLabel,
        ),
        const SizedBox(height: 12),
        Text(node.description,
            style: AppText.body.copyWith(height: 1.6, fontSize: 13.5)),
        rel(ctx, 'PARENTS', parents),
        rel(ctx, 'SPOUSES', spouses),
        rel(ctx, 'CHILDREN', kids),
        if (node.lineageNote != null) ...<Widget>[
          const SizedBox(height: 12),
          Text('HOW WE KNOW THIS LINK', style: AppText.eyebrow),
          const SizedBox(height: 4),
          Text(node.lineageNote!,
              style: AppText.bodyMuted.copyWith(height: 1.55, fontSize: 13)),
        ],
        if (relations.isNotEmpty) ...<Widget>[
          const SizedBox(height: 12),
          Text('ALSO RELATED', style: AppText.eyebrow),
          const SizedBox(height: 4),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: <Widget>[
              for (final FamilyRelation r in relations)
                _Pill(
                  text: '${r.label} · ${data.byId[r.id]!.name}',
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _openNode(data, data.byId[r.id]!);
                  },
                ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        Text('SOURCES', style: AppText.eyebrow),
        const SizedBox(height: 4),
        for (final String s in node.sources)
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text(s, style: AppText.bodyMuted.copyWith(fontSize: 12)),
          ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: <Widget>[
            if (!isMuhammad && !isFoldedRow(node))
              OutlinedButton(
                style: OutlinedButton.styleFrom(minimumSize: const Size(48, 56)),
                onPressed: () {
                  Navigator.of(ctx).pop();
                  _showPath(data, node);
                },
                child: const Text('Show my path to Muhammad ﷺ'),
              ),
            if (node.story != null)
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(ctx).pop();
                  _openStory(context, node);
                },
                icon: const Icon(Icons.auto_stories_outlined, size: 16),
                label: const Text('Read the story'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(48, 56),
                  backgroundColor: AppColors.gold,
                  foregroundColor: const Color(0xFF0A0F18),
                ),
              ),
          ],
        ),
      ],
    );
  }

  // ---- map pieces --------------------------------------------------------

  Widget _person(FamilyTreeData data, String id, {bool compact = false}) {
    final FamilyNode? n = data.byId[id];
    if (n == null) return const SizedBox.shrink();
    return _PersonBox(
      key: _keyFor(id),
      node: n,
      lit: _lit.contains(id),
      compact: compact,
      onTap: () => _openNode(data, n),
    );
  }

  Widget _linkTo(FamilyTreeData data, String a, String b) {
    final _Link l = _link(data, a, b);
    final String more = l.between.isEmpty
        ? ''
        : ' · ${l.between.length == 1 ? '1 step' : '${l.between.length} steps'} in between';
    return _LinkRow(
      kind: l.kind,
      color: _kindColor(l.kind),
      lit: _lit.contains(a) && _lit.contains(b),
      label: '${_kindWord(l.kind)}$more',
      onTap: () => _openLink(data, l),
    );
  }

  Widget _chain(FamilyTreeData data, List<String> ids) {
    final List<Widget> out = <Widget>[];
    for (int i = 0; i < ids.length; i++) {
      if (i > 0) out.add(_linkTo(data, ids[i - 1], ids[i]));
      out.add(_person(data, ids[i]));
    }
    return Column(children: out);
  }

  Widget _pathCard(FamilyTreeData data) {
    if (_pathName == null) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.6)),
        color: AppColors.glassFill,
      ),
      child: Column(
        key: const Key('family-map-path'),
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Path from $_pathName to Muhammad ﷺ',
              style: AppText.titleMedium.copyWith(fontSize: 16)),
          const SizedBox(height: 8),
          if (_noPath)
            Text(
              'The sources do not place $_pathName in this line, so there is no path to show.',
              style: AppText.body.copyWith(height: 1.5),
            )
          else if (_path != null) ..._pathRows(data, _path!),
          const SizedBox(height: 8),
          TextButton(
            style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
            onPressed: _clearPath,
            child: const Text('Clear the path'),
          ),
        ],
      ),
    );
  }

  List<Widget> _pathRows(FamilyTreeData data, FamilyPath p) {
    final List<Widget> rows = <Widget>[];
    for (int i = 0; i < p.ids.length; i++) {
      final FamilyNode? n = data.byId[p.ids[i]];
      if (n == null) continue;
      if (i > 0) {
        final bool spouse = p.spouseHopAt == i - 1;
        final LinkKind k = spouse
            ? LinkKind.established
            : linkKindOf(data, <String>[p.ids[i - 1], p.ids[i]]);
        rows.add(_LinkRow(
          kind: k,
          color: _kindColor(k),
          lit: true,
          label: spouse ? 'Marriage' : _kindWord(k),
          onTap: () => _openLink(data, _link(data, p.ids[i - 1], p.ids[i])),
        ));
      }
      rows.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: isFoldedRow(n)
            ? Text(n.name,
                style: AppText.bodyMuted.copyWith(fontStyle: FontStyle.italic))
            : InkWell(
                onTap: () => _openNode(data, n),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 48),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(n.name, style: AppText.body),
                  ),
                ),
              ),
      ));
    }
    return rows;
  }

  Widget _branch(FamilyTreeData data, List<String> b) {
        return Container(
          margin: const EdgeInsets.only(top: 6),
          padding: const EdgeInsets.fromLTRB(6, 0, 6, 10),
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(color: AppColors.gold.withValues(alpha: 0.25)),
            ),
          ),
          child: Column(children: <Widget>[
            _linkTo(data, 'yaqub', b.first),
            _person(data, b.first),
            for (int i = 1; i < b.length; i++) ...<Widget>[
              _linkTo(data, b[i - 1], b[i]),
              _person(data, b[i]),
            ],
            if (b.last == 'isa' && data.byId['isa']?.lineageNote != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  children: <Widget>[
                    Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text('No father',
                          style: AppText.bodyMuted.copyWith(
                              fontSize: 12,
                              color: const Color(0xFF0A0F18),
                              fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      data.byId['isa']!.lineageNote!,
                      textAlign: TextAlign.center,
                      style: AppText.bodyMuted
                          .copyWith(fontSize: 12.5, height: 1.45),
                    ),
                  ],
                ),
              ),
          ]),
        );
  }

  Widget _body(FamilyTreeData data, bool mainOnly, bool elder) {
    final List<Widget> kids = <Widget>[];
    if (mainOnly) {
      kids.add(_chain(data, _mainLine));
    } else {
      final FamilyNode adam = data.byId['adam']!;
      kids.add(_person(data, 'adam'));
      final List<FamilyNode> sons = <FamilyNode>[
        for (final FamilyNode o in _childrenOf(data, adam))
          if (!isFoldedRow(o)) o,
      ];
      if (sons.isNotEmpty) {
        kids.add(Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Wrap(
            alignment: WrapAlignment.center,
            spacing: 6,
            runSpacing: 4,
            children: <Widget>[
              for (final FamilyNode s in sons)
                _Pill(text: s.name, onTap: () => _openNode(data, s)),
            ],
          ),
        ));
      }
      kids.add(_linkTo(data, 'adam', 'nuh'));
      kids.add(_person(data, 'nuh'));
      kids.add(_linkTo(data, 'nuh', 'ibrahim'));
      kids.add(_person(data, 'ibrahim'));
      kids.add(const SizedBox(height: 10));
      kids.add(Text('IBRAHIM’S TWO RIVERS',
          textAlign: TextAlign.center, style: AppText.eyebrow));
      kids.add(const SizedBox(height: 4));
      kids.add(LayoutBuilder(builder: (BuildContext c, BoxConstraints box) {
        final Widget left = Column(children: <Widget>[
          _linkTo(data, 'ibrahim', 'ismail'),
          _person(data, 'ismail', compact: true),
          _linkTo(data, 'ismail', 'muhammad'),
          _person(data, 'muhammad', compact: true),
        ]);
        final Widget right = Column(children: <Widget>[
          _linkTo(data, 'ibrahim', 'ishaq'),
          _person(data, 'ishaq', compact: true),
          _linkTo(data, 'ishaq', 'yaqub'),
          _person(data, 'yaqub', compact: true),
        ]);
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(child: left),
            const SizedBox(width: 8),
            Expanded(child: right),
          ],
        );
      }));
      kids.add(const SizedBox(height: 18));
      kids.add(Text('FROM YA’QUB',
          textAlign: TextAlign.center, style: AppText.eyebrow));
      kids.add(LayoutBuilder(builder: (BuildContext c, BoxConstraints box) {
        final int cols = box.maxWidth >= 640 ? 4 : 2;
        final List<Widget> rows = <Widget>[
          _branch(data, _yaqubBranches.first),
        ];
        final List<List<String>> rest = _yaqubBranches.sublist(1);
        for (int i = 0; i < rest.length; i += cols) {
          final List<List<String>> chunk = rest.sublist(i, math.min(i + cols, rest.length));
          rows.add(Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (int j = 0; j < cols; j++)
                Expanded(
                  child: j < chunk.length
                      ? _branch(data, chunk[j])
                      : const SizedBox.shrink(),
                ),
            ],
          ));
        }
        return Column(children: rows);
      }));
      final List<FamilyNode> others = <FamilyNode>[
        for (final FamilyNode o in data.nodes)
          if (o.isUnplaced) o,
      ];
      if (others.isNotEmpty) {
        kids.add(const SizedBox(height: 22));
        kids.add(Text('OTHER PROPHETS THE QUR’AN NAMES',
            textAlign: TextAlign.center, style: AppText.eyebrow));
        kids.add(const SizedBox(height: 2));
        kids.add(Text('Not placed in a family line',
            textAlign: TextAlign.center,
            style: AppText.bodyMuted.copyWith(fontWeight: FontWeight.w600)));
        kids.add(const SizedBox(height: 6));
        if (data.unplacedNote != null) {
          kids.add(Text(data.unplacedNote!,
              textAlign: TextAlign.center,
              style: AppText.bodyMuted.copyWith(height: 1.5)));
        }
        kids.add(const SizedBox(height: 8));
        kids.add(LayoutBuilder(builder: (BuildContext c, BoxConstraints box) {
          final int cols = elder ? 2 : (box.maxWidth >= 640 ? 5 : 3);
          const double gap = 8;
          final double w = (box.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(
            spacing: gap,
            runSpacing: gap,
            children: <Widget>[
              for (final FamilyNode o in others)
                SizedBox(
                  width: w,
                  child: KeyedSubtree(
                    key: _keyFor(o.id),
                    child: _Pill(
                      text: o.name,
                      lit: _lit.contains(o.id),
                      expand: true,
                      onTap: () => _openNode(data, o),
                    ),
                  ),
                ),
            ],
          );
        }));
        kids.add(const SizedBox(height: 10));
        kids.add(Text(
          'The Qur\u2019an names 25 prophets; some are not told to us.',
          textAlign: TextAlign.center,
          style: AppText.bodyMuted.copyWith(height: 1.5),
        ));
      }
    }
    return Column(children: kids);
  }

  @override
  Widget build(BuildContext context) {
    final AsyncValue<FamilyTreeData> tree = ref.watch(familyTreeProvider);
    final bool elder = ref.watch(elderModeProvider);
    final bool mainOnly = _mainLineOverride ?? elder;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: tree.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: AppColors.gold),
        ),
        error: (Object e, StackTrace _) => SafeArea(
          child: Column(
            key: const Key('family-tree-error'),
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                child: ScreenHeader(title: 'Family Trees', close: true),
              ),
              Expanded(
                child: NeedsInternetView(
                  what: 'The family trees',
                  hint: 'To have them ready without a connection, save '
                      '“Family tree, feelings, games and Q&A” in '
                      'Settings > Downloads while you are online.',
                  onRetry: () => ref.invalidate(familyTreeProvider),
                ),
              ),
            ],
          ),
        ),
        data: (FamilyTreeData data) => ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
          children: <Widget>[
            const ScreenHeader(title: 'The Messengers’ Tree', close: true),
            const NativeReviewNote(),
            const ScholarReviewNote(reviewKey: 'story.prophets'),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                _Pill(
                  text: 'How to read this',
                  icon: Icons.help_outline,
                  onTap: () => _openHowToRead(data),
                ),
                _Pill(
                  text: 'Find a prophet',
                  icon: Icons.search,
                  onTap: () => _openSearch(data),
                ),
                _Pill(
                  text: 'See the full tree',
                  icon: Icons.account_tree_outlined,
                  onTap: () => context.open(AppRoutes.familyTreeFull),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const _Legend(),
            SwitchListTile(
              key: const Key('family-main-line-toggle'),
              contentPadding: EdgeInsets.zero,
              activeThumbColor: AppColors.gold,
              title: Text('Main line only', style: AppText.body),
              subtitle: Text(
                'Adam, Nuh, Ibrahim, Ismail, Muhammad ﷺ',
                style: AppText.bodyMuted.copyWith(fontSize: 12.5),
              ),
              value: mainOnly,
              onChanged: (bool v) => setState(() => _mainLineOverride = v),
            ),
            const SizedBox(height: 6),
            _pathCard(data),
            _body(data, mainOnly, elder),
            if (data.lineageWarning != null) ...<Widget>[
              const SizedBox(height: 22),
              Text('WHERE THE LINEAGE IS UNCERTAIN', style: AppText.eyebrow),
              const SizedBox(height: 4),
              Text(data.lineageWarning!,
                  style: AppText.bodyMuted.copyWith(height: 1.55)),
            ],
          ],
        ),
      ),
    );
  }
}

class _Link {
  const _Link({
    required this.from,
    required this.to,
    required this.chain,
    required this.kind,
  });
  final String from;
  final String to;
  final List<String> chain;
  final LinkKind kind;

  List<String> get between =>
      chain.length <= 2 ? const <String>[] : chain.sublist(1, chain.length - 1);
}

// ---- small widgets -------------------------------------------------------

class _PersonBox extends ConsumerWidget {
  const _PersonBox({
    super.key,
    required this.node,
    required this.lit,
    required this.compact,
    required this.onTap,
  });

  final FamilyNode node;
  final bool lit;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool established = node.sourceLabel == 'Established';
    return Semantics(
      button: true,
      label: '${node.name}, ${node.sourceLabel}. Opens their card.',
      excludeSemantics: true,
      child: FocusRing(
        borderRadius: 14,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
            constraints: BoxConstraints(
              minHeight: 56,
              maxWidth: compact ? 220 : 280,
            ),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.glassFill,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: lit
                    ? AppColors.gold
                    : AppColors.gold.withValues(alpha: 0.3),
                width: lit ? 2.5 : 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(node.name,
                    textAlign: TextAlign.center,
                    style: AppText.titleMedium.copyWith(fontSize: 16)),
                if (node.nameAr != null && node.members.isEmpty)
                  ArabicBlock(
                      arabic: node.nameAr!, arabicSize: 20, centered: true),
                for (final FamilyMember m in node.members)
                  if (m.nameAr != null)
                    ArabicBlock(
                        arabic: m.nameAr!, arabicSize: 18, centered: true),
                Text(
                  established ? 'Established' : node.sourceLabel,
                  style: AppText.bodyMuted.copyWith(fontSize: 11.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({
    required this.kind,
    required this.color,
    required this.lit,
    required this.label,
    required this.onTap,
  });

  final LinkKind kind;
  final Color color;
  final bool lit;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$label link. Opens who is in between.',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(
                width: 24,
                height: 48,
                child: CustomPaint(
                  painter: _LinePainter(
                    kind: kind,
                    color: lit ? AppColors.gold : color,
                    width: lit ? 3.5 : 2,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  kind == LinkKind.disputed ? '? $label' : label,
                  style: AppText.bodyMuted.copyWith(fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A vertical line whose pattern carries the meaning, so colour alone never
/// does: solid, dashed, dotted, or dash-dot.
class _LinePainter extends CustomPainter {
  const _LinePainter({required this.kind, required this.color, required this.width});
  final LinkKind kind;
  final Color color;
  final double width;

  List<double> get _pattern {
    switch (kind) {
      case LinkKind.established:
        return const <double>[];
      case LinkKind.interpretive:
        return const <double>[8, 5];
      case LinkKind.gap:
        return const <double>[1, 6];
      case LinkKind.disputed:
        return const <double>[8, 4, 1, 4];
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final Paint p = Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = kind == LinkKind.gap ? StrokeCap.round : StrokeCap.butt;
    final double x = size.width / 2;
    final List<double> pat = _pattern;
    if (pat.isEmpty) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), p);
      return;
    }
    double y = 0;
    int i = 0;
    while (y < size.height) {
      final double len = pat[i % pat.length];
      if (i.isEven) {
        canvas.drawLine(Offset(x, y), Offset(x, math.min(y + len, size.height)), p);
      }
      y += len;
      i++;
    }
  }

  @override
  bool shouldRepaint(_LinePainter o) =>
      o.kind != kind || o.color != color || o.width != width;
}

class _Legend extends StatelessWidget {
  const _Legend();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 14,
      runSpacing: 4,
      children: const <Widget>[
        _LegendKey(kind: LinkKind.established, word: 'Established'),
        _LegendKey(kind: LinkKind.interpretive, word: 'Interpretive'),
        _LegendKey(kind: LinkKind.gap, word: 'Gap'),
        _LegendKey(kind: LinkKind.disputed, word: 'Disputed ?'),
      ],
    );
  }
}

class _LegendKey extends StatelessWidget {
  const _LegendKey({required this.kind, required this.word});
  final LinkKind kind;
  final String word;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          width: 16,
          height: 28,
          child: CustomPaint(
            painter: _LinePainter(kind: kind, color: AppColors.sand, width: 2),
          ),
        ),
        const SizedBox(width: 4),
        Text(word, style: AppText.bodyMuted.copyWith(fontSize: 12)),
      ],
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({required this.kind, required this.word, required this.note});
  final LinkKind kind;
  final String word;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 24,
            height: 40,
            child: CustomPaint(
              painter: _LinePainter(kind: kind, color: AppColors.sand, width: 2),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(kind == LinkKind.disputed ? '$word ?' : word,
                    style: AppText.body.copyWith(fontWeight: FontWeight.w600)),
                Text(note,
                    style: AppText.bodyMuted.copyWith(height: 1.45, fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _KindChip extends StatelessWidget {
  const _KindChip({required this.kind, required this.word});
  final LinkKind kind;
  final String word;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SizedBox(
          width: 16,
          height: 24,
          child: CustomPaint(
            painter: _LinePainter(kind: kind, color: AppColors.sand, width: 2),
          ),
        ),
        const SizedBox(width: 6),
        Text(word, style: AppText.bodyMuted.copyWith(fontSize: 12.5)),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text, required this.onTap, this.icon, this.lit = false, this.expand = false});
  final String text;
  final VoidCallback onTap;
  final IconData? icon;
  final bool lit;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    return FocusRing(
      borderRadius: 24,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: lit ? AppColors.gold : AppColors.gold.withValues(alpha: 0.35),
                width: lit ? 2.5 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
              mainAxisAlignment:
                  expand ? MainAxisAlignment.center : MainAxisAlignment.start,
              children: <Widget>[
                if (icon != null) ...<Widget>[
                  Icon(icon, size: 16, color: AppColors.sand),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(text, style: AppText.bodyMuted.copyWith(fontSize: 13)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GotIt extends StatelessWidget {
  const _GotIt({required this.onPressed});
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(48, 56),
          backgroundColor: AppColors.gold,
          foregroundColor: const Color(0xFF0A0F18),
        ),
        child: const Text('Got it'),
      ),
    );
  }
}

class _SearchResult extends StatelessWidget {
  const _SearchResult({
    required this.node,
    required this.onShow,
    required this.onCard,
  });
  final FamilyNode node;
  final VoidCallback onShow;
  final VoidCallback onCard;

  @override
  Widget build(BuildContext context) {
    final LinkKind k = node.sourceLabel == 'Established'
        ? LinkKind.established
        : node.sourceLabel == 'Disputed in the sources'
            ? LinkKind.disputed
            : LinkKind.interpretive;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.gold.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(node.name, style: AppText.titleMedium.copyWith(fontSize: 16)),
            if (node.nameAr != null && node.members.isEmpty)
              ArabicBlock(arabic: node.nameAr!, arabicSize: 20),
            for (final FamilyMember m in node.members)
              if (m.nameAr != null) ArabicBlock(arabic: m.nameAr!, arabicSize: 18),
            const SizedBox(height: 4),
            _KindChip(kind: k, word: node.sourceLabel),
            Wrap(
              spacing: 8,
              children: <Widget>[
                TextButton(
                  style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                  onPressed: onShow,
                  child: const Text('Show on the map'),
                ),
                TextButton(
                  style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
                  onPressed: onCard,
                  child: const Text('Open card'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
