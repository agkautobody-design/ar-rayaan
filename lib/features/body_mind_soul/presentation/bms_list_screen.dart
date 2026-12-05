/// The topic list, with filters: pillar, evidence label and "for older
/// readers". The filters start from the address, so a link from the hub
/// opens already filtered.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../application/bms_providers.dart';
import '../domain/bms_models.dart';
import 'bms_widgets.dart';

class BmsListScreen extends ConsumerStatefulWidget {
  const BmsListScreen({
    super.key,
    this.pillar,
    this.evidence,
    this.elderOnly = false,
  });

  final String? pillar;
  final String? evidence;
  final bool elderOnly;

  @override
  ConsumerState<BmsListScreen> createState() => _BmsListScreenState();
}

class _BmsListScreenState extends ConsumerState<BmsListScreen> {
  BmsPillar? _pillar;
  BmsEvidence? _evidence;
  late bool _elder;
  bool _showFilters = false;

  @override
  void initState() {
    super.initState();
    _pillar = _pillarOf(widget.pillar);
    _evidence = _evidenceOf(widget.evidence);
    _elder = widget.elderOnly;
  }

  static BmsPillar? _pillarOf(String? raw) {
    for (final BmsPillar p in BmsPillar.values) {
      if (p.name == raw) return p;
    }
    return null;
  }

  static BmsEvidence? _evidenceOf(String? raw) {
    for (final BmsEvidence e in BmsEvidence.values) {
      if (e.name == raw) return e;
    }
    return null;
  }

  int get _activeCount =>
      (_pillar != null ? 1 : 0) + (_evidence != null ? 1 : 0) + (_elder ? 1 : 0);

  List<BmsTopic> _filtered(BmsData d) => <BmsTopic>[
        for (final BmsTopic t in d.topics)
          if ((_pillar == null || t.pillar == _pillar) &&
              (_evidence == null || t.evidence == _evidence) &&
              (!_elder || t.elder))
            t,
      ];

  @override
  Widget build(BuildContext context) {
    final AsyncValue<BmsData> data = ref.watch(bmsDataProvider);
    final String title = _pillar == null ? 'All topics' : _pillar!.title;
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
            children: <Widget>[
              ScreenHeader(title: title),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  BmsPill(
                    label: _activeCount == 0
                        ? 'Filters'
                        : 'Filters ($_activeCount on)',
                    selected: _showFilters || _activeCount > 0,
                    onTap: () => setState(() => _showFilters = !_showFilters),
                  ),
                  if (_activeCount > 0)
                    BmsPill(
                      label: 'Clear',
                      selected: false,
                      onTap: () => setState(() {
                        _pillar = null;
                        _evidence = null;
                        _elder = false;
                      }),
                    ),
                ],
              ),
              if (_showFilters) ...<Widget>[
                const SizedBox(height: 12),
                  Text('Pillar', style: AppText.eyebrow),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      BmsPill(
                        label: 'All',
                        selected: _pillar == null,
                        onTap: () => setState(() => _pillar = null),
                      ),
                      for (final BmsPillar p in BmsPillar.values)
                        BmsPill(
                          label: p.title,
                          selected: _pillar == p,
                          onTap: () => setState(() => _pillar = p),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('How strong is the evidence?', style: AppText.eyebrow),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      BmsPill(
                        label: 'Any',
                        selected: _evidence == null,
                        onTap: () => setState(() => _evidence = null),
                      ),
                      for (final BmsEvidence e in BmsEvidence.values)
                        BmsPill(
                          label: e.label,
                          selected: _evidence == e,
                          onTap: () => setState(() => _evidence = e),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: <Widget>[
                      BmsPill(
                        label: 'For older readers',
                        selected: _elder,
                        onTap: () => setState(() => _elder = !_elder),
                      ),
                    ],
                  ),
              ],
              const SizedBox(height: 16),
              data.when(
                loading: () => const BmsLoading(),
                error: (Object e, StackTrace s) => BmsLoadError(
                  onRetry: () => ref.invalidate(bmsDataProvider),
                ),
                data: (BmsData d) {
                  final List<BmsTopic> list = _filtered(d);
                  if (list.isEmpty) {
                    return const BmsEmpty(
                      'No topics match these filters. Try removing one.',
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          '${list.length} ${list.length == 1 ? 'topic' : 'topics'}',
                          style: AppText.caption.copyWith(fontSize: 12),
                        ),
                      ),
                      for (final BmsTopic t in list) BmsTopicTile(t),
                    ],
                  );
                },
              ),
              const BmsNotAdvice(),
            ],
          ),
        ),
      ),
    );
  }
}
