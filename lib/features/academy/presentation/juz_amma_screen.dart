/// Juz Amma, one surah at a time: the short surahs at the end of the Qur'an
/// in a gentle order (Al-Fatihah first, then the shortest), each opening in
/// the reader. The learner ticks a surah when it is learned; kept on this
/// device only. Nothing is scored. Tajweed and memory are best checked by a
/// teacher who can hear you.
library;

import 'package:flutter/material.dart' hide Text;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/core/providers.dart' show sharedPreferencesProvider;
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../../app/theme/widgets/tr_text.dart';
import '../../quran/domain/quran_index.dart';
import '../../quran/domain/quran_models.dart';

/// Surah numbers in the suggested order: the surah read in every prayer, then
/// the short ones that are easiest to hold, then the rest of Juz Amma working
/// back from the shortest to the longest.
const List<int> kJuzAmmaOrder = <int>[
  1, 112, 113, 114, 108, 103, 110, 109, 106, 105, 107, 111, //
  102, 104, 101, 100, 99, 98, 97, 95, 94, 93, 92, 91, 90, 89, 88, 87, 86, //
  85, 84, 83, 82, 81, 80, 79, 78, 96,
];

const String kJuzAmmaDonePref = 'ar.juzamma.done.v1';

class JuzAmmaScreen extends ConsumerStatefulWidget {
  const JuzAmmaScreen({super.key});

  @override
  ConsumerState<JuzAmmaScreen> createState() => _JuzAmmaScreenState();
}

class _JuzAmmaScreenState extends ConsumerState<JuzAmmaScreen> {
  Set<String> _done = <String>{};

  @override
  void initState() {
    super.initState();
    try {
      _done = (ref
                  .read(sharedPreferencesProvider)
                  .getStringList(kJuzAmmaDonePref) ??
              <String>[])
          .toSet();
    } catch (_) {
      _done = <String>{};
    }
  }

  void _toggle(int n) {
    final String k = '$n';
    setState(() {
      if (!_done.remove(k)) _done.add(k);
    });
    try {
      ref
          .read(sharedPreferencesProvider)
          .setStringList(kJuzAmmaDonePref, _done.toList());
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            children: <Widget>[
              const ScreenHeader(title: 'Juz Amma, one surah at a time'),
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'Start at the top and go down. Say a line aloud, then the next, then the two together. '
                  'Review yesterday\u2019s before you add a new line. A teacher who can hear you is the surest check.',
                  style: AppText.bodyMuted.copyWith(height: 1.5),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  '${_done.length} of ${kJuzAmmaOrder.length} learned',
                  key: const Key('juz-amma-count'),
                  style: AppText.eyebrow,
                ),
              ),
              for (final int n in kJuzAmmaOrder)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _row(context, kSurahIndex[n - 1]),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _row(BuildContext context, SurahMeta s) {
    final bool done = _done.contains('${s.number}');
    return GlassCard(
      onTap: () => context.go('/quran/${s.number}'),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('${s.number} \u00b7 ${s.transliteration}',
                    style: AppText.titleMedium.copyWith(color: AppColors.gold)),
                const SizedBox(height: 2),
                Text('${s.englishMeaning} \u00b7 ${s.ayahCount} ayat',
                    style: AppText.bodyMuted),
              ],
            ),
          ),
          OutlinedButton(
            key: Key('juz-amma-done-${s.number}'),
            onPressed: () => _toggle(s.number),
            style: OutlinedButton.styleFrom(minimumSize: const Size(48, 48)),
            child: Text(done ? 'Learned \u2713' : 'I know it'),
          ),
        ],
      ),
    );
  }
}
