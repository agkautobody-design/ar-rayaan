/// The road from zero to finishing the Qur'an: one screen that puts every
/// stage in order and opens the right school for each. Each stage can be
/// ticked off by the learner (kept on this device only). Nothing is scored.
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

class RoadStage {
  const RoadStage(this.id, this.title, this.what, this.route, this.action);
  final String id;
  final String title;
  final String what;
  final String route;
  final String action;
}

/// In the order a learner meets them. Every route is a screen that exists.
const List<RoadStage> kRoadStages = <RoadStage>[
  RoadStage(
      'letters',
      '1 · The 28 letters and their sounds',
      'Meet each letter, hear it, and see where in the mouth it is said. '
          'Seven lessons a unit, with a short exam at the end of each.',
      '/academy/letters',
      'Open the School of Letters'),
  RoadStage(
      'vowels',
      '2 · Short and long vowels, sukun, shaddah, tanween',
      'The small marks that tell you how to say a letter. This is the '
          'step that turns letters into sound.',
      '/academy/letters',
      'Continue in the School of Letters'),
  RoadStage(
      'joining',
      '3 · Joining letters into words',
      'Letters change shape inside a word. Learn the four shapes and the '
          'six letters that do not join forward.',
      '/academy/letters',
      'Continue in the School of Letters'),
  RoadStage(
      'writing',
      '4 · Writing Arabic',
      'Trace each letter alone, at the start, in the middle and at the end '
          'of a word, then hide the guide and write it from memory. Open any '
          'letter lesson and tap Trace it.',
      '/academy/letters/lesson/letters-02',
      'Try writing a letter'),
  RoadStage(
      'tajweed',
      '5 · Reading with tajweed',
      'The rules that make recitation correct: what each mistake is called '
          'and how serious it is. A teacher you trust should hear you read; '
          'an app cannot hear your mouth.',
      '/academy/recitation',
      'Open the tajweed cards'),
  RoadStage(
      'read',
      '6 · Reading the Qur\u2019an itself',
      'Start with Al-Fatiha and the short surahs. Listen to a reciter, '
          'follow the words, then read on your own.',
      '/quran',
      'Open the Qur\u2019an'),
  RoadStage(
      'words',
      '7 · The words of the Qur\u2019an',
      'A deck of the most repeated words, so ayat begin to make sense '
          'while you read.',
      '/academy/quranic-arabic',
      'Open the word deck'),
  RoadStage(
      'hifz',
      '8 · Memorising',
      'A small daily plan with review built in. Start where you pray, '
          'then build outward.',
      '/academy/hifz',
      'Open the Hifz planner'),
  RoadStage(
      'juzamma',
      '9 · Juz Amma, surah by surah',
      'The short surahs at the end of the Qur\u2019an in a gentle order, '
          'from Al-Fatihah and the shortest outward. Tick each one you know.',
      '/academy/juz-amma',
      'Open Juz Amma'),
  RoadStage(
      'arabic',
      '10 · Arabic, the language',
      'Words, sentences and grammar taught from Qur\u2019anic examples.',
      '/academy/arabic-language',
      'Open Arabic Language School'),
  RoadStage(
      'khatmah',
      '11 · Finishing the Qur\u2019an',
      'Read it through, a little each day, and keep your place. '
          'Then read it again with the meaning.',
      '/academy/understanding',
      'Study the meaning'),
];

const String kRoadDonePref = 'ar.road.done.v1';

class RoadScreen extends ConsumerStatefulWidget {
  const RoadScreen({super.key});

  @override
  ConsumerState<RoadScreen> createState() => _RoadScreenState();
}

class _RoadScreenState extends ConsumerState<RoadScreen> {
  Set<String> _done = <String>{};

  @override
  void initState() {
    super.initState();
    try {
      _done = (ref.read(sharedPreferencesProvider).getStringList(kRoadDonePref) ??
              <String>[])
          .toSet();
    } catch (_) {
      _done = <String>{};
    }
  }

  void _toggle(String id) {
    setState(() {
      if (!_done.remove(id)) _done.add(id);
    });
    try {
      ref
          .read(sharedPreferencesProvider)
          .setStringList(kRoadDonePref, _done.toList());
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    int next = kRoadStages.indexWhere((RoadStage s) => !_done.contains(s.id));
    if (next < 0) next = kRoadStages.length;
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            children: <Widget>[
              const ScreenHeader(title: 'From zero to the Qur\u2019an'),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  'One road, in order. Tick a step when you are ready for the '
                  'next. Go slowly; a few minutes a day is enough. Tajweed and '
                  'pronunciation are best checked by a teacher who can hear you.',
                  style: AppText.bodyMuted.copyWith(height: 1.5),
                ),
              ),
              for (int i = 0; i < kRoadStages.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GlassCard(
                    strong: i == next,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(kRoadStages[i].title,
                            style: AppText.titleMedium
                                .copyWith(color: AppColors.gold)),
                        if (i == next) ...<Widget>[
                          const SizedBox(height: 4),
                          Text('YOU ARE HERE', style: AppText.eyebrow),
                        ],
                        const SizedBox(height: 8),
                        Text(kRoadStages[i].what,
                            style: AppText.body.copyWith(height: 1.5)),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: <Widget>[
                            FilledButton(
                              key: Key('road-open-${kRoadStages[i].id}'),
                              onPressed: () => context.go(kRoadStages[i].route),
                              style: FilledButton.styleFrom(
                                  minimumSize: const Size(48, 48)),
                              child: Text(kRoadStages[i].action),
                            ),
                            OutlinedButton(
                              key: Key('road-done-${kRoadStages[i].id}'),
                              onPressed: () => _toggle(kRoadStages[i].id),
                              style: OutlinedButton.styleFrom(
                                  minimumSize: const Size(48, 48)),
                              child: Text(_done.contains(kRoadStages[i].id)
                                  ? 'Done \u2713'
                                  : 'I have done this'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
