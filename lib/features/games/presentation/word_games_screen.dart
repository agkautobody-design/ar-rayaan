import 'dart:async' show unawaited;
import 'dart:math';

import 'package:flutter/material.dart' hide Text;
import '../../../app/theme/widgets/tr_text.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../data/game_history.dart';
import '../data/game_settings.dart';
import '../data/games_store.dart';
import '../data/learning_loader.dart';
import '../engine/word_engine.dart';
import '../ui/games_art.dart';
import '../ui/game_stats.dart';
import '../ui/games_theme.dart';
import '../../hadi/data/hadi_game_ask.dart';
import '../ui/learning_widgets.dart';
import '../data/race_link.dart';
import 'game_results_screen.dart';
import 'race_banner.dart';
import '../../../app/theme/widgets/focus_ring.dart';
import '../../../app/theme/widgets/focus_safe_semantics.dart';

const String _wordSource = 'The glossary of the Huda guides in the app: the '
    'plain, literal meanings it gives for these terms. Nothing here states '
    'a ruling.';

/// The Huda glossary terms with their meanings, as a sentence for Hadi.
const String _spellingSource = 'The name as the Qur’an spells it: the same '
    'letters occur as a word in the Qur’an text bundled in the app (the first '
    'verse is shown with each name). English names follow the Messengers’ '
    'tree. There is no audio.';

/// Loads the names for Arabic Spelling, then plays them in the scramble
/// screen with the letters laid out right to left.
class ArabicSpellingScreen extends StatefulWidget {
  const ArabicSpellingScreen({
    super.key,
    this.raceCode,
    this.raceSide,
    this.seed,
  });

  final String? raceCode;
  final String? raceSide;
  final int? seed;

  @override
  State<ArabicSpellingScreen> createState() => _ArabicSpellingState();
}

class _ArabicSpellingState extends State<ArabicSpellingScreen> {
  late final Future<List<WordClue>> _pool = LearningLoader.spellingPool();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<WordClue>>(
      future: _pool,
      builder: (BuildContext c, AsyncSnapshot<List<WordClue>> snap) {
        if (snap.hasError) return const _WordsFailed(title: 'Arabic Spelling');
        final List<WordClue>? pool = snap.data;
        if (pool == null) {
          return const Scaffold(
            backgroundColor: Colors.transparent,
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return ScrambleScreen(
          spellingPool: pool,
          raceCode: widget.raceCode,
          raceSide: widget.raceSide,
          seed: widget.seed,
        );
      },
    );
  }
}

String _askAbout(Iterable<WordClue> words) => HadiGameAsk.words(
      entries: <({String term, String meaning})>[
        for (final WordClue w in words) (term: w.term, meaning: w.clue),
      ],
      source: _wordSource,
    );

// ---------------------------------------------------------------------------
// Word Search
// ---------------------------------------------------------------------------

/// One colour per hidden word, distinct from each other on a dark board.
const List<Color> kWordColors = <Color>[
  Color(0xFFE5A53B), // amber
  Color(0xFF4FB3A9), // teal
  Color(0xFFE0698B), // rose
  Color(0xFF6C9BE8), // blue
  Color(0xFF9BCB5B), // green
  Color(0xFFB27FDD), // violet
  Color(0xFFE8794A), // orange
  Color(0xFF52C7E0), // cyan
  Color(0xFFD9D15A), // yellow
  Color(0xFFC96FC0), // magenta
  Color(0xFF8FA3B5), // slate
  Color(0xFFB98A5E), // bronze
];

/// /games/g/wordsearch/play - find the glossary words hidden in a grid.
/// Tap the first letter, then the last. No timer; free hints.
class WordSearchScreen extends ConsumerStatefulWidget {
  const WordSearchScreen({super.key, this.raceCode, this.raceSide, this.seed});

  /// Racing a friend online: table code, side and the shared seed.
  final String? raceCode;
  final String? raceSide;
  final int? seed;

  @override
  ConsumerState<WordSearchScreen> createState() => _WordSearchState();
}

class _WordSearchState extends ConsumerState<WordSearchScreen> {
  late final Random _rnd =
      widget.seed != null ? Random(widget.seed) : Random();
  RaceLink? _race;
  SearchSession? _s;
  WordLevel _level = WordLevel.medium;
  Cell? _first;
  Cell? _hint;
  String _message = 'Tap the first letter of a word, then its last letter.';
  bool _recorded = false;

  @override
  void initState() {
    super.initState();
    final String? code = widget.raceCode;
    if (code != null && widget.raceSide != null) {
      _race = RaceLink(
        code: code,
        side: widget.raceSide!,
        startN: widget.raceSide == 'host' ? 1 : 0,
      )..listen();
    }
  }

  @override
  void dispose() {
    final RaceLink? r = _race;
    if (r != null) {
      if (!_recorded || r.state.value.opponent.finished) {
        unawaited(r.leave());
      }
      r.dispose();
    }
    super.dispose();
  }

  void _ensure(BuildContext context) {
    if (_s != null) return;
    // At large text the grid is smaller so each cell stays easy to tap.
    final bool large = MediaQuery.textScalerOf(context).scale(10) > 13;
    // A race is the same grid for both players, whatever their text size
    // or level: always Medium.
    final bool race = _race != null;
    final WordLevel lv = race ? WordLevel.medium : _level;
    final bool small = large && !race;
    final WordGrid? g = buildWordGrid(
      LearningLoader.wordPool(),
      _rnd,
      size: small ? min(lv.size, 8) : lv.size,
      count: small ? min(lv.count, 5) : lv.count,
      dirs: lv.dirs,
      crossing: lv.crossing,
      decoys: lv.decoys,
    );
    if (g == null) return;
    _s = SearchSession(
      g,
      hints: _race == null && ref.read(gameSettingsProvider).showHints,
    );
  }

  void _tap(Cell c) {
    final SearchSession s = _s!;
    if (s.finished) return;
    final Cell? a = _first;
    setState(() {
      _hint = null;
      if (a == null) {
        _first = c;
        _message = 'Now tap the last letter of the word.';
        return;
      }
      if (a == c) {
        _first = null;
        _message = 'Tap the first letter of a word, then its last letter.';
        return;
      }
      _first = null;
      final PlacedWord? p = WordGrid.isLine(a, c) ? s.tryLine(a, c) : null;
      if (p == null) {
        _message = 'That is not one of the words. Try again; there is no limit.';
      } else {
        gameHaptic(ref);
        _message = 'Found ${p.clue.term}: ${p.clue.clue}.';
        unawaited(_race?.report(
                s.found.length, s.grid.placed.length, s.found.length) ??
            Future<void>.value());
      }
    });
    if (s.finished && !_recorded) {
      _recorded = true;
      unawaited(_race?.finish(s.grid.placed.length, s.found.length) ??
          Future<void>.value());
      final int now = DateTime.now().millisecondsSinceEpoch;
      unawaited(ref.read(gamesStoreProvider.notifier).record(GameResult(
            id: 'wordsearch-$now',
            gameId: 'wordsearch',
            title: 'Word Search',
            finishedMs: now,
            outcome: 'Found all ${s.grid.placed.length} words',
          )));
    }
  }

  void _hintTap() {
    final SearchSession s = _s!;
    final PlacedWord? p = s.useHint();
    if (p == null) return;
    setState(() {
      _hint = p.start;
      _message = 'A word starts at row ${p.start.r + 1}, column '
          '${p.start.c + 1}.';
    });
  }

  void _setLevel(WordLevel l) {
    if (l == _level) return;
    setState(() {
      _level = l;
      _s = null;
      _first = null;
      _hint = null;
      _recorded = false;
      _message = 'Tap the first letter of a word, then its last letter.';
    });
  }

  void _again() {
    setState(() {
      _s = null;
      _first = null;
      _hint = null;
      _recorded = false;
      _message = 'Tap the first letter of a word, then its last letter.';
    });
  }

  @override
  Widget build(BuildContext context) {
    _ensure(context);
    final SearchSession? s = _s;
    final GameSettings settings = ref.watch(gameSettingsProvider);
    final GamePalette pal = GamePalette.of(settings.theme);
    if (s == null) {
      return const _WordsFailed(title: 'Word Search');
    }
    // Each word gets its own colour, kept for the grid and the word list.
    final Map<String, Color> wordColor = <String, Color>{
      for (int i = 0; i < s.grid.placed.length; i++)
        s.grid.placed[i].clue.word: kWordColors[i % kWordColors.length],
    };
    final Map<int, Color> foundCells = <int, Color>{
      for (final String w in s.found)
        for (final Cell c in s.grid.placed
            .firstWhere((PlacedWord p) => p.clue.word == w)
            .cells)
          c.r * 100 + c.c: wordColor[w]!,
    };
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: <Widget>[
          const ScreenHeader(title: 'Word Search', close: true, showSettings: false),
          if (_race != null)
            RaceBanner(
              link: _race!,
              myScore: s.found.length,
              myTotal: s.grid.placed.length,
              iFinished: s.finished,
            ),
          if (_race == null) ...<Widget>[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                for (final WordLevel l in WordLevel.values)
                  GameChip(
                    label: l.label,
                    selected: l == _level,
                    onTap: () => _setLevel(l),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(_level.summary, style: AppText.bodyMuted),
            const SizedBox(height: 10),
          ],
          GameStatBar(
            stats: <GameStat>[
              GameStat(Icons.search, 'Found',
                  '${s.found.length} of ${s.grid.placed.length} words'),
            ],
          ),
          const SizedBox(height: 8),
          GameProgressBar(
            value: s.found.length / s.grid.placed.length,
            label: '${s.found.length} of ${s.grid.placed.length} found',
          ),
          if (settings.showHints && !s.finished) ...<Widget>[
            const SizedBox(height: 10),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: OutlineAction(
                label: s.hintsLeft > 0
                    ? 'Hint (${s.hintsLeft} left)'
                    : 'No hints left',
                icon: Icons.lightbulb_outline,
                onPressed: s.hintsLeft > 0 ? _hintTap : null,
              ),
            ),
          ],
          const SizedBox(height: 12),
          GameBoardBackdrop(
            slot: ArtSlot.wordSearchGrid,
            palette: pal,
            padding: const EdgeInsets.all(8),
            child: LayoutBuilder(
              builder: (BuildContext context, BoxConstraints box) {
                final double cell = min(box.maxWidth / s.grid.size, 46);
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      for (int r = 0; r < s.grid.size; r++)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            for (int c = 0; c < s.grid.size; c++)
                              _GridCell(
                                size: cell,
                                letter: s.grid.letters[r][c],
                                row: r,
                                col: c,
                                palette: pal,
                                foundColor: foundCells[r * 100 + c],
                                picked: _first == (r: r, c: c),
                                hinted: _hint == (r: r, c: c),
                                onTap: () => _tap((r: r, c: c)),
                              ),
                          ],
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Semantics(
            liveRegion: true,
            child: Text(_message, style: AppText.body.copyWith(height: 1.5)),
          ),
          const SizedBox(height: 12),
          GamePanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Words to find',
                  style: AppText.titleMedium.copyWith(
                    color: GamesTheme.champagne,
                  ),
                ),
                const SizedBox(height: 8),
                for (final PlacedWord p in s.grid.placed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Icon(
                          s.found.contains(p.clue.word)
                              ? Icons.check_circle
                              : Icons.circle_outlined,
                          size: 18,
                          color: s.found.contains(p.clue.word)
                              ? wordColor[p.clue.word]
                              : AppColors.goldLight,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            s.found.contains(p.clue.word)
                                ? '${p.clue.term}: ${p.clue.clue}'
                                : '${p.clue.term} (${p.clue.word.length} letters)',
                            style: AppText.body.copyWith(height: 1.4),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (s.finished) ...<Widget>[
                  const SizedBox(height: 8),
                  Text(
                    'All found. Source: $_wordSource',
                    style: AppText.bodyMuted.copyWith(height: 1.5),
                  ),
                  const SizedBox(height: 12),
                  AskHadiAboutButton(
                    question: _askAbout(
                      s.grid.placed.map((PlacedWord p) => p.clue),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomActions(
        children: <Widget>[
          PlayButton(
            label: s.finished ? 'New puzzle' : 'Start over',
            icon: Icons.replay,
            onPressed: _again,
          ),
          OutlineAction(
            label: 'All games',
            onPressed: () => context.go(AppRoutes.games),
          ),
        ],
      ),
    );
  }
}

class _GridCell extends StatelessWidget {
  const _GridCell({
    required this.size,
    required this.letter,
    required this.row,
    required this.col,
    required this.palette,
    required this.foundColor,
    required this.picked,
    required this.hinted,
    required this.onTap,
  });

  final double size;
  final String letter;
  final int row;
  final int col;
  final GamePalette palette;
  final Color? foundColor;
  final bool picked;
  final bool hinted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool found = foundColor != null;
    final Color bg = picked
        ? palette.accent
        : found
            ? foundColor!.withValues(alpha: 0.55)
            : palette.fill;
    final Color fg = picked ? palette.fill : palette.text;
    return Semantics(
      button: true,
      selected: picked,
      label: 'Row ${row + 1}, column ${col + 1}, letter $letter'
          '${found ? ', part of a found word' : ''}',
      excludeSemantics: true,
      onTap: onTap,
      child: FocusRing(borderRadius: 12, child: InkWell(
        onTap: onTap,
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: bg,
            border: Border.all(
              color: hinted ? palette.accent : palette.border.withValues(alpha: 0.4),
              width: hinted ? 3 : 0.8,
            ),
          ),
          child: Text(
            letter.toUpperCase(),
            textScaler: TextScaler.noScaling,
            style: TextStyle(
              fontFamily: AppFonts.body,
              fontSize: max(14, size * 0.46),
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ),
      )),
    );
  }
}

// ---------------------------------------------------------------------------
// Word Scramble
// ---------------------------------------------------------------------------

/// /games/g/scramble/play - put the letters of a glossary word back in order,
/// with its plain meaning as the clue. No timer; free hints.
class ScrambleScreen extends ConsumerStatefulWidget {
  const ScrambleScreen({
    super.key,
    this.spellingPool,
    this.raceCode,
    this.raceSide,
    this.seed,
  });

  /// Racing a friend online: table code, side and the shared seed.
  final String? raceCode;
  final String? raceSide;
  final int? seed;

  /// Arabic Spelling uses this screen with its own pool of Arabic names. Null
  /// means the glossary Word Scramble.
  final List<WordClue>? spellingPool;

  @override
  ConsumerState<ScrambleScreen> createState() => _ScrambleState();
}

class _ScrambleState extends ConsumerState<ScrambleScreen> {
  late final Random _rnd =
      widget.seed != null ? Random(widget.seed) : Random();
  RaceLink? _race;
  ScrambleSession? _s;
  String _message = '';
  GameResult? _result;

  @override
  void initState() {
    super.initState();
    final String? code = widget.raceCode;
    if (code != null && widget.raceSide != null) {
      _race = RaceLink(
        code: code,
        side: widget.raceSide!,
        startN: widget.raceSide == 'host' ? 1 : 0,
      )..listen();
    }
  }

  @override
  void dispose() {
    final RaceLink? r = _race;
    if (r != null) {
      if (_result == null || r.state.value.opponent.finished) {
        unawaited(r.leave());
      }
      r.dispose();
    }
    super.dispose();
  }

  bool get _spell => widget.spellingPool != null;
  String get _title => _spell ? 'Arabic Spelling' : 'Word Scramble';
  String get _gid => _spell ? 'arabic-spelling' : 'scramble';
  String get _src => _spell ? _spellingSource : _wordSource;

  void _ensure() {
    if (_s != null) return;
    final List<WordClue> pool = (widget.spellingPool ?? LearningLoader.wordPool())
        .toList()
      ..shuffle(_rnd);
    final List<WordClue> words = pool.take(6).toList();
    if (words.length < 3) return;
    _s = ScrambleSession(
      words,
      _rnd,
      hints: _race == null && ref.read(gameSettingsProvider).showHints,
    );
  }

  void _check() {
    final ScrambleSession s = _s!;
    final bool ok = s.check();
    gameHaptic(ref);
    if (ok) {
      unawaited(_race?.report(s.index + 1, s.total, s.firstTry) ??
          Future<void>.value());
    }
    setState(() {
      _message = ok
          ? ''
          : 'Not yet. Tap a placed letter to take it back, and try again. '
              'There is no limit.';
    });
  }

  void _finish() {
    final ScrambleSession s = _s!;
    final int now = DateTime.now().millisecondsSinceEpoch;
    final GameResult r = GameResult(
      id: '$_gid-$now',
      gameId: _gid,
      title: _title,
      finishedMs: now,
      outcome: '${s.firstTry} of ${s.total} words right on the first check',
    );
    unawaited(ref.read(gamesStoreProvider.notifier).record(r));
    unawaited(_race?.finish(s.total, s.firstTry) ?? Future<void>.value());
    setState(() => _result = r);
  }

  void _again() {
    setState(() {
      _s = null;
      _result = null;
      _message = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    _ensure();
    final ScrambleSession? s = _s;
    if (s == null) return _WordsFailed(title: _title);
    final GameResult? done = _result;
    if (done != null) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          children: <Widget>[
            ScreenHeader(
              title: _title,
              close: true,
              showSettings: false,
            ),
            if (_race != null)
              RaceBanner(
                link: _race!,
                myScore: s.firstTry,
                myTotal: s.total,
                iFinished: true,
              ),
            ResultSummaryView(result: done),
            const SizedBox(height: 12),
            Text(
              'Source: $_src',
              textAlign: TextAlign.center,
              style: AppText.bodyMuted.copyWith(height: 1.5),
            ),
            const SizedBox(height: 12),
            Center(
              child: AskHadiAboutButton(question: _askAbout(s.words)),
            ),
          ],
        ),
        bottomNavigationBar: BottomActions(
          children: <Widget>[
            PlayButton(label: 'Play again', icon: Icons.replay, onPressed: _again),
            OutlineAction(
              label: 'All games',
              onPressed: () => context.go(AppRoutes.games),
            ),
          ],
        ),
      );
    }
    final GameSettings settings = ref.watch(gameSettingsProvider);
    final GamePalette pal = GamePalette.of(settings.theme);
    final WordClue w = s.current;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        children: <Widget>[
          ScreenHeader(
            title: _title,
            close: true,
            showSettings: false,
          ),
          if (_race != null)
            RaceBanner(link: _race!, myScore: s.firstTry, myTotal: s.total),
          GamePanel(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    'Word ${s.index + 1} of ${s.total}',
                    style: AppText.titleMedium.copyWith(
                      color: GamesTheme.champagne,
                    ),
                  ),
                ),
                if (s.total <= 12)
                  GameDots(
                    done: s.index + (s.solved ? 1 : 0),
                    total: s.total,
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          GameProgressBar(
            value: (s.index + (s.solved ? 1 : 0)) / s.total,
            label: 'Word ${s.index + 1} of ${s.total}',
          ),
          const SizedBox(height: 12),
          GamePanel(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(_spell ? 'The name' : 'The meaning', style: AppText.eyebrow),
                const SizedBox(height: 6),
                Text(
                  '${w.clue} (${w.word.length} letters)',
                  style: AppText.body.copyWith(fontSize: 18, height: 1.4),
                ),
              ],
            ),
          ),
          if (settings.showHints && !s.solved) ...<Widget>[
            const SizedBox(height: 10),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: OutlineAction(
                label: s.hintsLeft > 0
                    ? 'Hint (${s.hintsLeft} left)'
                    : 'No hints left',
                icon: Icons.lightbulb_outline,
                onPressed: s.hintsLeft > 0
                    ? () {
                        if (s.useHint()) {
                          gameHaptic(ref);
                          setState(() => _message = '');
                        }
                      }
                    : null,
              ),
            ),
          ],
          const SizedBox(height: 12),
          GameBoardBackdrop(
            slot: ArtSlot.scrambleTile,
            palette: pal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text('Your word', style: AppText.bodyMuted),
                const SizedBox(height: 6),
                Directionality(
                  textDirection:
                      _spell ? TextDirection.rtl : TextDirection.ltr,
                  child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: <Widget>[
                    for (int slot = 0; slot < w.word.length; slot++)
                      _Tile(
                        letter: slot < s.built.length
                            ? s.tiles[s.built[slot]]
                            : '',
                        palette: pal,
                        filled: slot < s.built.length,
                        good: s.solved,
                        label: slot < s.built.length
                            ? 'Letter ${slot + 1}: ${s.tiles[s.built[slot]]}. '
                                'Tap to take it back.'
                            : 'Empty place ${slot + 1}',
                        onTap: slot < s.built.length && !s.solved
                            ? () => setState(() => s.removeFrom(slot))
                            : null,
                      ),
                  ],
                  ),
                ),
                const SizedBox(height: 16),
                Text('Letters', style: AppText.bodyMuted),
                const SizedBox(height: 6),
                Directionality(
                  textDirection:
                      _spell ? TextDirection.rtl : TextDirection.ltr,
                  child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: <Widget>[
                    for (int i = 0; i < s.tiles.length; i++)
                      _Tile(
                        letter: s.tiles[i],
                        palette: pal,
                        filled: !s.isUsed(i),
                        good: false,
                        dim: s.isUsed(i),
                        label: s.isUsed(i)
                            ? 'Letter ${s.tiles[i]}, already placed'
                            : 'Letter ${s.tiles[i]}',
                        onTap: s.isUsed(i) || s.solved
                            ? null
                            : () => setState(() {
                                  s.tapTile(i);
                                  _message = '';
                                }),
                      ),
                  ],
                  ),
                ),
              ],
            ),
          ),
          if (_message.isNotEmpty) ...<Widget>[
            const SizedBox(height: 12),
            Semantics(
              liveRegion: true,
              child: Text(_message, style: AppText.body.copyWith(height: 1.5)),
            ),
          ],
          if (s.solved) ...<Widget>[
            const SizedBox(height: 12),
            GamePanel(
              selected: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      const Icon(Icons.check_circle, color: GamesTheme.good),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          w.term,
                          style: AppText.titleMedium.copyWith(
                            color: GamesTheme.champagne,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (_spell)
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        w.word,
                        style: AppText.titleMedium.copyWith(fontSize: 34),
                      ),
                    )
                  else
                    Text(
                      'It means: ${w.clue}.',
                      style: AppText.body.copyWith(height: 1.5),
                    ),
                  const SizedBox(height: 8),
                  Text(
                    'Source: $_src',
                    style: AppText.bodyMuted.copyWith(height: 1.5),
                  ),
                  const SizedBox(height: 12),
                  AskHadiAboutButton(question: _askAbout(<WordClue>[w])),
                ],
              ),
            ),
          ],
        ],
      ),
      bottomNavigationBar: BottomActions(
        children: <Widget>[
          if (!s.solved)
            PlayButton(
              label: 'Check word',
              icon: Icons.check,
              onPressed: s.built.length == w.word.length ? _check : null,
            )
          else
            PlayButton(
              label: s.isLast ? 'See results' : 'Next word',
              icon: Icons.arrow_forward,
              onPressed: () {
                if (s.isLast) {
                  _finish();
                } else if (s.next()) {
                  setState(() => _message = '');
                }
              },
            ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.letter,
    required this.palette,
    required this.filled,
    required this.good,
    required this.label,
    required this.onTap,
    this.dim = false,
  });

  final String letter;
  final GamePalette palette;
  final bool filled;
  final bool good;
  final bool dim;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final Widget box = Container(
      width: GamesTheme.minTap,
      height: GamesTheme.minTap,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: filled ? palette.fill : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: good ? palette.good : palette.border,
          width: good ? 2 : 1,
        ),
      ),
      child: Text(
        letter.toUpperCase(),
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          fontFamily: AppFonts.body,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: palette.text,
        ),
      ),
    );
    return FocusSafeSemantics(
      button: onTap != null,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: FocusRing(borderRadius: 10, child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Opacity(opacity: dim ? 0.35 : 1, child: box),
      )),
    );
  }
}

class _WordsFailed extends StatelessWidget {
  const _WordsFailed({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: <Widget>[
          ScreenHeader(title: title, close: true, showSettings: false),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'The puzzle could not be made. Please go back and try again.',
                  textAlign: TextAlign.center,
                  style: AppText.body,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
