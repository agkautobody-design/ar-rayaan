/// Every screen of the app that Hādi can take a person to by name.
///
/// "Open the maze game", "take me to my playlists", "where is the feedback
/// form": the phrase after the cue is matched against [kHadiScreens]. Nothing
/// here is religious content; it only names screens that exist.
///
/// Each route MUST be a real route in router.dart, plain-openable (no id
/// needed) and reachable without signing in to anything special
/// (test/hadi_screens_test.dart checks the route exists and is allowed).
library;

class HadiScreen {
  const HadiScreen(this.route, this.name, this.aliases);
  final String route;
  final String name;

  /// Whole phrases, lower case, no apostrophes.
  final List<String> aliases;
}

const List<HadiScreen> kHadiScreens = <HadiScreen>[
  // Games
  HadiScreen('/games/maze', 'the Maze', <String>['maze', 'maze game']),
  HadiScreen('/games/mathquest', 'Math Quest',
      <String>['math quest', 'maths quest', 'math game', 'maths game']),
  HadiScreen('/games/pattern', 'the Pattern game',
      <String>['pattern game', 'patterns game']),
  HadiScreen('/games/sliding', 'Sliding Tiles',
      <String>['sliding tiles', 'sliding puzzle', 'tile puzzle']),
  HadiScreen('/games/merge', 'Number Merge',
      <String>['number merge', 'merge game', '2048']),
  HadiScreen('/games/logicgrid', 'Logic Grid',
      <String>['logic grid', 'logic puzzle']),
  HadiScreen('/games/colorsort', 'Colour Sort',
      <String>['colour sort', 'color sort', 'sort colours', 'sort colors']),
  HadiScreen('/games/tower', 'the Tower game', <String>['tower game']),
  HadiScreen('/games/familyquiz', 'the Family Quiz',
      <String>['family quiz', 'family quiz game']),
  HadiScreen('/games/jigsaw', 'the Jigsaw',
      <String>['jigsaw', 'jigsaw puzzle']),
  HadiScreen('/games/gooddeeds', 'the Good Deeds game',
      <String>['good deeds game', 'good deeds']),
  HadiScreen('/games/seerahjourney', 'the Seerah Journey',
      <String>['seerah journey', 'seerah game']),
  HadiScreen('/games/hajjmapchallenge', 'the Hajj Map Challenge',
      <String>['hajj map', 'hajj map challenge', 'hajj game']),
  HadiScreen('/games/matching', 'the Matching game',
      <String>['matching game', 'matching']),
  HadiScreen('/games/flashcards', 'Flashcards',
      <String>['flashcards', 'flash cards']),
  HadiScreen('/games/memnum', 'Memory Numbers',
      <String>['memory numbers', 'number memory']),
  HadiScreen('/games/cluehunt', 'Clue Hunt',
      <String>['clue hunt', 'treasure hunt']),
  HadiScreen('/games/sudoku', 'Sudoku', <String>['sudoku']),
  HadiScreen('/games/connect4', 'Connect Four',
      <String>['connect four', 'connect 4', 'connect4']),
  HadiScreen('/games/draughts', 'Draughts',
      <String>['draughts', 'checkers']),
  HadiScreen('/games/shapes', 'the Shapes game',
      <String>['shapes game', 'shapes']),
  HadiScreen('/games/names99/quiz', 'the 99 Names quiz', <String>[
    '99 names quiz',
    'names of allah quiz',
    'asma ul husna quiz',
    'names quiz',
  ]),
  HadiScreen('/games/lineage', 'the Lineage Challenge',
      <String>['lineage challenge', 'lineage game']),
  HadiScreen('/games/hijrah', 'the Hijrah Map',
      <String>['hijrah map', 'hijrah game']),
  HadiScreen('/games/ayah', 'the Ayah game',
      <String>['ayah game', 'verse game']),
  HadiScreen('/games/race', 'the Race game', <String>['race game']),
  HadiScreen('/games/community', 'Community games', <String>[
    'community games',
    'multiplayer games',
    'play with friends',
    'games with friends',
  ]),
  HadiScreen('/games/invite', 'Game invites',
      <String>['game invite', 'game invites', 'invite to a game']),
  HadiScreen('/games/settings', 'Game settings', <String>['game settings']),

  // Children
  HadiScreen('/kids/surahs', 'Surahs for children', <String>[
    'kids surahs',
    'childrens surahs',
    'surahs for kids',
    'surahs for children',
  ]),
  HadiScreen('/kids/path', 'the children’s learning path', <String>[
    'kids path',
    'kids learning path',
    'childrens path',
    'childrens learning path',
  ]),
  HadiScreen('/kids/duas', 'Du’as for children', <String>[
    'kids duas',
    'childrens duas',
    'duas for kids',
    'duas for children',
  ]),
  HadiScreen('/kids/ask', 'Ask (for children)',
      <String>['kids ask', 'ask for kids', 'childrens ask']),
  HadiScreen('/kids/grownups', 'the grown-ups area', <String>[
    'grownups area',
    'grown ups area',
    'grownups corner',
    'kids grownups',
  ]),

  // Nasheed player
  HadiScreen('/player/downloads', 'Free nasheed downloads', <String>[
    'free downloads',
    'free nasheed downloads',
    'nasheed downloads',
  ]),
  HadiScreen('/player/my-additions', 'My nasheed additions',
      <String>['my additions', 'my nasheeds', 'my naats']),
  HadiScreen('/player/playlists', 'Nasheed playlists',
      <String>['playlists', 'my playlists', 'nasheed playlists']),
  HadiScreen('/player/request', 'Request a nasheed', <String>[
    'request a nasheed',
    'nasheed request',
    'request a naat',
    'request nasheed',
  ]),
  HadiScreen('/player/words', 'Naat words',
      <String>['naat words', 'words of naats', 'nasheed words']),

  // Sakina
  HadiScreen('/sakina/mood', 'the mood check',
      <String>['mood check', 'mood checkin', 'check my mood']),
  HadiScreen('/sakina/safety', 'the safety plan',
      <String>['safety plan', 'my safety plan']),
  HadiScreen('/sakina/steady', 'the steadying exercise', <String>[
    'steadying exercise',
    'grounding exercise',
    'calming exercise',
    'steady exercise',
  ]),
  HadiScreen('/sakina/marriage', 'the marriage support screen', <String>[
    'marriage support',
    'marriage support screen',
    'sakina marriage',
  ]),

  // Body, Mind and Soul
  HadiScreen('/body-mind-soul', 'Body, Mind and Soul',
      <String>['body mind soul', 'body mind and soul']),
  HadiScreen('/body-mind-soul/topics', 'the Body, Mind and Soul topics',
      <String>['body mind soul topics', 'health topics']),
  HadiScreen('/body-mind-soul/ask', 'Ask in Body, Mind and Soul',
      <String>['body mind soul ask', 'ask body mind soul']),
  HadiScreen('/body-mind-soul/myths', 'the myth check',
      <String>['myth check', 'health myths', 'body mind soul myths']),
  HadiScreen('/body-mind-soul/habits', 'the healthy habits screen',
      <String>['healthy habits', 'body mind soul habits']),
  HadiScreen('/body-mind-soul/timeline', 'the Body, Mind and Soul timeline',
      <String>['body mind soul timeline', 'health timeline']),
  HadiScreen('/body-mind-soul/kids', 'Body, Mind and Soul for children',
      <String>['body mind soul for kids', 'health for kids']),
  HadiScreen('/body-mind-soul/khutbahs', 'the health khutbahs',
      <String>['body mind soul khutbahs', 'health khutbahs']),

  // Books, community, family, support, app
  HadiScreen('/library', 'the Library',
      <String>['library', 'book library', 'books to download', 'books']),
  HadiScreen('/community', 'the Community',
      <String>['community', 'community screen']),
  HadiScreen('/community/forums', 'the Community forums',
      <String>['forums', 'community forums', 'forum']),
  HadiScreen('/community/meetups', 'Meet-ups',
      <String>['meetups', 'meet ups', 'community meetups']),
  HadiScreen('/community/friends', 'Friends',
      <String>['community friends', 'my friends', 'friends list']),
  HadiScreen('/community/rules', 'the Community rules',
      <String>['community rules', 'forum rules']),
  HadiScreen('/majlis', 'the Majlis', <String>['majlis', 'majlis discussion']),
  HadiScreen('/family', 'the Family tab',
      <String>['family tab', 'my family', 'family wing tab']),
  HadiScreen('/family/manage', 'Family management',
      <String>['manage family', 'family management', 'manage my family']),
  HadiScreen('/support/teachers', 'guidance for teachers',
      <String>['teacher guidance', 'guidance for teachers', 'teachers guide']),
  HadiScreen('/settings/support', 'support settings',
      <String>['support settings', 'wellbeing settings']),
  HadiScreen('/feedback', 'Feedback',
      <String>['feedback', 'send feedback', 'beta feedback', 'feedback form']),
  HadiScreen('/help-improve', 'Help improve the app',
      <String>['help improve', 'help improve the app', 'improve the app']),
  HadiScreen('/help-improve/rate', 'rate the app',
      <String>['rate the app', 'rate this app', 'rate answers']),
  HadiScreen('/help-improve/ideas', 'share an idea',
      <String>['share an idea', 'suggest an idea', 'app ideas']),
  HadiScreen('/help-improve/mine', 'my suggestions',
      <String>['my suggestions', 'my ideas']),
  HadiScreen('/share-app', 'Share the app', <String>[
    'share the app',
    'share this app',
    'share app',
    'app qr code',
    'qr code',
    'invite a friend to the app',
  ]),
  HadiScreen('/places/add', 'Add a place', <String>[
    'add a mosque',
    'add a place',
    'add a halal place',
    'add a masjid',
    'add halal food place',
  ]),
  HadiScreen('/prayer/after', 'dhikr after prayer', <String>[
    'after prayer',
    'after prayer dhikr',
    'dhikr after prayer',
    'adhkar after prayer',
  ]),
  HadiScreen('/prophets/history', 'the history of the prophets',
      <String>['prophets history', 'history of the prophets']),
  HadiScreen('/family-tree/full', 'the full family tree',
      <String>['full family tree', 'whole family tree']),
  HadiScreen('/academy/dhikr', 'the dhikr session',
      <String>['dhikr session', 'academy dhikr']),
  HadiScreen('/noor/reflections', 'my saved reflections',
      <String>['my reflections', 'saved reflections', 'noor reflections']),
  HadiScreen('/menu', 'the Menu', <String>['menu', 'main menu', 'app menu']),
];

/// Routes of [kHadiScreens], written out so they can sit in const sets
/// (test/hadi_screens_test.dart checks this matches the list).
const Set<String> kHadiScreenRoutes = <String>{
  '/games/maze', '/games/mathquest', '/games/pattern', '/games/sliding',
  '/games/merge', '/games/logicgrid', '/games/colorsort', '/games/tower',
  '/games/familyquiz', '/games/jigsaw', '/games/gooddeeds',
  '/games/seerahjourney', '/games/hajjmapchallenge', '/games/matching',
  '/games/flashcards', '/games/memnum', '/games/cluehunt', '/games/sudoku',
  '/games/connect4', '/games/draughts', '/games/shapes',
  '/games/names99/quiz', '/games/lineage', '/games/hijrah', '/games/ayah',
  '/games/race', '/games/community', '/games/invite', '/games/settings',
  '/kids/surahs', '/kids/path', '/kids/duas', '/kids/ask', '/kids/grownups',
  '/player/downloads', '/player/my-additions', '/player/playlists',
  '/player/request', '/player/words',
  '/sakina/mood', '/sakina/safety', '/sakina/steady', '/sakina/marriage',
  '/body-mind-soul', '/body-mind-soul/topics', '/body-mind-soul/ask',
  '/body-mind-soul/myths', '/body-mind-soul/habits',
  '/body-mind-soul/timeline', '/body-mind-soul/kids',
  '/body-mind-soul/khutbahs',
  '/library', '/community', '/community/forums', '/community/meetups',
  '/community/friends', '/community/rules', '/majlis', '/family',
  '/family/manage', '/support/teachers', '/settings/support', '/feedback',
  '/help-improve', '/help-improve/rate', '/help-improve/ideas',
  '/help-improve/mine', '/share-app', '/places/add', '/prayer/after',
  '/prophets/history', '/family-tree/full', '/academy/dhikr',
  '/noor/reflections', '/menu',
};

/// Button names for the screens above.
const Map<String, String> kHadiScreenNames = <String, String>{
  '/games/maze': 'the Maze',
  '/games/mathquest': 'Math Quest',
  '/games/pattern': 'the Pattern game',
  '/games/sliding': 'Sliding Tiles',
  '/games/merge': 'Number Merge',
  '/games/logicgrid': 'Logic Grid',
  '/games/colorsort': 'Colour Sort',
  '/games/tower': 'the Tower game',
  '/games/familyquiz': 'the Family Quiz',
  '/games/jigsaw': 'the Jigsaw',
  '/games/gooddeeds': 'the Good Deeds game',
  '/games/seerahjourney': 'the Seerah Journey',
  '/games/hajjmapchallenge': 'the Hajj Map Challenge',
  '/games/matching': 'the Matching game',
  '/games/flashcards': 'Flashcards',
  '/games/memnum': 'Memory Numbers',
  '/games/cluehunt': 'Clue Hunt',
  '/games/sudoku': 'Sudoku',
  '/games/connect4': 'Connect Four',
  '/games/draughts': 'Draughts',
  '/games/shapes': 'the Shapes game',
  '/games/names99/quiz': 'the 99 Names quiz',
  '/games/lineage': 'the Lineage Challenge',
  '/games/hijrah': 'the Hijrah Map',
  '/games/ayah': 'the Ayah game',
  '/games/race': 'the Race game',
  '/games/community': 'Community games',
  '/games/invite': 'Game invites',
  '/games/settings': 'Game settings',
  '/kids/surahs': 'Surahs for children',
  '/kids/path': 'the children’s learning path',
  '/kids/duas': 'Du’as for children',
  '/kids/ask': 'Ask (for children)',
  '/kids/grownups': 'the grown-ups area',
  '/player/downloads': 'Free nasheed downloads',
  '/player/my-additions': 'My nasheed additions',
  '/player/playlists': 'Nasheed playlists',
  '/player/request': 'Request a nasheed',
  '/player/words': 'Naat words',
  '/sakina/mood': 'the mood check',
  '/sakina/safety': 'the safety plan',
  '/sakina/steady': 'the steadying exercise',
  '/sakina/marriage': 'the marriage support screen',
  '/body-mind-soul': 'Body, Mind and Soul',
  '/body-mind-soul/topics': 'the Body, Mind and Soul topics',
  '/body-mind-soul/ask': 'Ask in Body, Mind and Soul',
  '/body-mind-soul/myths': 'the myth check',
  '/body-mind-soul/habits': 'the healthy habits screen',
  '/body-mind-soul/timeline': 'the Body, Mind and Soul timeline',
  '/body-mind-soul/kids': 'Body, Mind and Soul for children',
  '/body-mind-soul/khutbahs': 'the health khutbahs',
  '/library': 'the Library',
  '/community': 'the Community',
  '/community/forums': 'the Community forums',
  '/community/meetups': 'Meet-ups',
  '/community/friends': 'Friends',
  '/community/rules': 'the Community rules',
  '/majlis': 'the Majlis',
  '/family': 'the Family tab',
  '/family/manage': 'Family management',
  '/support/teachers': 'guidance for teachers',
  '/settings/support': 'support settings',
  '/feedback': 'Feedback',
  '/help-improve': 'Help improve the app',
  '/help-improve/rate': 'rate the app',
  '/help-improve/ideas': 'share an idea',
  '/help-improve/mine': 'my suggestions',
  '/share-app': 'Share the app',
  '/places/add': 'Add a place',
  '/prayer/after': 'dhikr after prayer',
  '/prophets/history': 'the history of the prophets',
  '/family-tree/full': 'the full family tree',
  '/academy/dhikr': 'the dhikr session',
  '/noor/reflections': 'my saved reflections',
  '/menu': 'the Menu',
};

/// "Open the maze", "take me to my playlists", "where is the feedback form".
abstract final class HadiScreens {
  // A request to go somewhere, or to find a screen. The phrase must follow
  // straight after, so a question that merely mentions a word never moves.
  static final RegExp _go = RegExp(
    r'^(?:(?:please|hadi|hi|salaam|hey|can you|could you|will you|i want to|'
    r'i would like to|id like to|let me|lets)\s+)*'
    r'(?:open|take me to|take me|bring me to|bring up|go to|goto|show me|'
    r'show|launch|start|play|where is|wheres|where are|where can i find|'
    r'where do i find|where do i see|how do i get to|how do i open|'
    r'find me|find|view|get me|navigate to)\s+'
    r'(?:the|my|our|a|an|to)?\s*(.+)$',
  );

  static String _norm(String s) => s
      .toLowerCase()
      .replaceAll(RegExp(r"['’‘`]"), '')
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim();

  /// The screen [question] asks to open, or null.
  static HadiScreen? find(String question) {
    final String n = _norm(question);
    if (n.isEmpty || n.split(' ').length > 9) return null;
    final RegExpMatch? m = _go.firstMatch(n);
    if (m == null) return null;
    String rest = (m.group(1) ?? '').trim();
    rest = rest
        .replaceAll(RegExp(r'\b(?:screen|page|please|for me|now|section|'
            r'feature|area)\b'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    // "the" / "my" left over after a filler word.
    rest = rest.replaceFirst(RegExp(r'^(?:the|my|our|a|an)\s+'), '');
    if (rest.isEmpty) return null;
    HadiScreen? best;
    int bestLen = 0;
    for (final HadiScreen s in kHadiScreens) {
      for (final String a in s.aliases) {
        if (rest == a && a.length > bestLen) {
          best = s;
          bestLen = a.length;
        }
      }
    }
    return best;
  }

  /// A one-line reply with the button, or null.
  static String? reply(String question) {
    final HadiScreen? s = find(question);
    if (s == null) return null;
    return 'Here is ${s.name}.\n[GO:${s.route}]';
  }
}
