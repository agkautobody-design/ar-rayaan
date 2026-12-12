/// The kids' path: one graded, ordered list of small steps made only from
/// content that already exists in the app and is open to children: the
/// letters lessons, the short surahs, the short duas and the gentle stories.
///
/// A parent sets the child's starting level. The path then begins at that
/// level's first step; the earlier steps stay one tap away but are tucked
/// out of the way. Nothing here locks, scores or compares: a step is "done"
/// only when the child (or the lesson itself) says so, and it is saved on
/// this device alone.
///
/// Every id below is checked against the real content by
/// test/kids_path_test.dart, so a renamed lesson, surah, dua or story fails a
/// test instead of leaving a dead step.
library;

import '../../academy/domain/letters_data.dart';
import 'child_duas.dart';

/// The levels a parent can choose from. [id] is what is saved.
enum KidsLevel {
  starting('starting', 'Starting out', 'New to Arabic letters and the first short surahs.'),
  growing('growing', 'Growing', 'Knows the first letters and some short surahs.'),
  confident('confident', 'Confident', 'Knows most letters and several surahs.');

  const KidsLevel(this.id, this.title, this.blurb);

  final String id;
  final String title;
  final String blurb;

  static KidsLevel fromId(String? id) {
    for (final KidsLevel l in KidsLevel.values) {
      if (l.id == id) return l;
    }
    return KidsLevel.starting;
  }
}

enum KidsStepKind { letter, surah, dua, story }

/// One step of the path.
class KidsPathStep {
  const KidsPathStep({
    required this.id,
    required this.kind,
    required this.title,
    required this.subtitle,
    required this.route,
    required this.stage,
  });

  /// Stable id, saved when the step is marked done. For a letter lesson it
  /// is the lesson id (`letters-03`), so lesson progress can tick it too.
  final String id;
  final KidsStepKind kind;
  final String title;
  final String subtitle;
  final String route;

  /// 0 = Starting out, 1 = Growing, 2 = Confident.
  final int stage;
}

/// The content of each stage, by the ids the rest of the app already uses.
class _Stage {
  const _Stage({
    required this.letters,
    required this.surahs,
    required this.duas,
    required this.stories,
  });

  /// 1-based letter lesson numbers (`letters-NN`).
  final List<int> letters;
  final List<int> surahs;
  final List<String> duas;
  final List<String> stories;
}

const List<_Stage> _stages = <_Stage>[
  _Stage(
    letters: <int>[1, 2, 3, 4, 5, 6, 7],
    surahs: <int>[1, 112, 108],
    duas: <String>['dua-waking', 'dua-eat-before'],
    stories: <String>['prophet-adam'],
  ),
  _Stage(
    letters: <int>[8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21],
    surahs: <int>[103, 110, 113, 114],
    duas: <String>['dua-exit-home', 'dua-parents'],
    stories: <String>['prophet-nuh', 'prophet-yunus', 'prophet-ibrahim'],
  ),
  _Stage(
    letters: <int>[22, 23, 24, 25, 26, 27, 28],
    surahs: <int>[105, 106, 107, 109],
    duas: <String>['dua-rain'],
    stories: <String>['prophet-yusuf', 'prophet-isa', 'tale-cave-people'],
  ),
];

/// How many stages there are, and what each is called.
const List<String> kKidsStageTitles = <String>[
  'Starting out',
  'Growing',
  'Confident',
];

/// Child-friendly names for the surahs the path uses. A test checks every
/// number is in the children's surah set.
const Map<int, String> kKidsSurahNames = <int, String>{
  1: 'Al-Fatihah',
  103: 'Al-Asr',
  105: 'Al-Fil',
  106: 'Quraysh',
  107: 'Al-Ma’un',
  108: 'Al-Kawthar',
  109: 'Al-Kafirun',
  110: 'An-Nasr',
  112: 'Al-Ikhlas',
  113: 'Al-Falaq',
  114: 'An-Nas',
};

/// Story titles for children. A test checks every id is in the children's
/// story set.
const Map<String, String> kKidsStoryTitles = <String, String>{
  'prophet-adam': 'The story of Adam',
  'prophet-nuh': 'The story of Nuh',
  'prophet-yunus': 'The story of Yunus',
  'prophet-ibrahim': 'The story of Ibrahim',
  'prophet-yusuf': 'The story of Yusuf',
  'prophet-isa': 'The story of Isa',
  'tale-cave-people': 'The people of the cave',
};

/// The order the kinds are mixed in, so a child is not given ten letters in a
/// row: letter, letter, surah, letter, letter, dua, letter, story, then round
/// again. A kind that has run out is skipped; leftovers follow in order.
const String _pattern = 'LLSLLDLT';

List<KidsPathStep> _stageSteps(int stage) {
  final _Stage s = _stages[stage];
  final List<KidsPathStep> letters = <KidsPathStep>[
    for (final int n in s.letters)
      KidsPathStep(
        id: 'letters-${n.toString().padLeft(2, '0')}',
        kind: KidsStepKind.letter,
        title: 'Letter ${kHijaiLetters[n - 1].name}',
        subtitle: 'Arabic letters, lesson $n',
        route: '/academy/letters/lesson/'
            'letters-${n.toString().padLeft(2, '0')}',
        stage: stage,
      ),
  ];
  final List<KidsPathStep> surahs = <KidsPathStep>[
    for (final int n in s.surahs)
      KidsPathStep(
        id: 'surah-$n',
        kind: KidsStepKind.surah,
        title: kKidsSurahNames[n] ?? 'Surah $n',
        subtitle: 'A short surah to read and listen to',
        route: '/quran/$n',
        stage: stage,
      ),
  ];
  final List<KidsPathStep> duas = <KidsPathStep>[
    for (final String id in s.duas)
      () {
        final ChildDua d = kChildDuas.firstWhere((ChildDua x) => x.storyId == id);
        return KidsPathStep(
          id: id,
          kind: KidsStepKind.dua,
          title: d.title,
          subtitle: 'A dua to say',
          route: '/stories/read?id=$id',
          stage: stage,
        );
      }(),
  ];
  final List<KidsPathStep> stories = <KidsPathStep>[
    for (final String id in s.stories)
      KidsPathStep(
        id: id,
        kind: KidsStepKind.story,
        title: kKidsStoryTitles[id] ?? id,
        subtitle: 'A story to read and talk about',
        route: '/stories/read?id=$id',
        stage: stage,
      ),
  ];
  final Map<String, List<KidsPathStep>> queues = <String, List<KidsPathStep>>{
    'L': letters,
    'S': surahs,
    'D': duas,
    'T': stories,
  };
  final List<KidsPathStep> out = <KidsPathStep>[];
  final Map<String, int> next = <String, int>{'L': 0, 'S': 0, 'D': 0, 'T': 0};
  final int total = letters.length + surahs.length + duas.length + stories.length;
  int p = 0;
  int guard = 0;
  while (out.length < total && guard < total * _pattern.length + 8) {
    final String k = _pattern[p % _pattern.length];
    p++;
    guard++;
    final List<KidsPathStep> q = queues[k]!;
    if (next[k]! < q.length) {
      out.add(q[next[k]!]);
      next[k] = next[k]! + 1;
    }
  }
  // Anything left (a kind with more steps than the pattern reached).
  for (final String k in queues.keys) {
    final List<KidsPathStep> q = queues[k]!;
    while (next[k]! < q.length) {
      out.add(q[next[k]!]);
      next[k] = next[k]! + 1;
    }
  }
  return out;
}

/// The whole path, stage by stage.
final List<KidsPathStep> kKidsPath = <KidsPathStep>[
  for (int i = 0; i < _stages.length; i++) ..._stageSteps(i),
];

/// What a child sees at [level]: the steps from the level's start onward, the
/// earlier steps (tucked away), and the next step to do.
class KidsPathView {
  const KidsPathView({
    required this.earlier,
    required this.current,
    required this.next,
    required this.doneCount,
    required this.totalCount,
  });

  final List<KidsPathStep> earlier;
  final List<KidsPathStep> current;

  /// The first step at or after the level's start that is not done; null when
  /// the whole path is done.
  final KidsPathStep? next;

  /// Steps done among [current].
  final int doneCount;
  final int totalCount;
}

/// Builds the view for [level]. [done] holds the ids of finished steps.
KidsPathView kidsPathView(KidsLevel level, Set<String> done) {
  final int startStage = level.index;
  final List<KidsPathStep> earlier = <KidsPathStep>[
    for (final KidsPathStep s in kKidsPath)
      if (s.stage < startStage) s,
  ];
  final List<KidsPathStep> current = <KidsPathStep>[
    for (final KidsPathStep s in kKidsPath)
      if (s.stage >= startStage) s,
  ];
  KidsPathStep? next;
  for (final KidsPathStep s in current) {
    if (!done.contains(s.id)) {
      next = s;
      break;
    }
  }
  return KidsPathView(
    earlier: earlier,
    current: current,
    next: next,
    doneCount: current.where((KidsPathStep s) => done.contains(s.id)).length,
    totalCount: current.length,
  );
}
