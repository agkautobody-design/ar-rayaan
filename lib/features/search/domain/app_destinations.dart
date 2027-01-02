/// The app's own rooms, findable from the global search ("qibla", "tasbih",
/// "99 names", "hifz"…). Pure Dart — no Flutter, no I/O — so the list and the
/// matching are unit-tested with the plain Dart SDK.
///
/// Every [AppDestination.route] must be a route that exists in
/// `lib/app/router.dart` (a test asserts it). Nothing here is content: a
/// destination only names a screen that already exists and says honestly
/// what is on it.
library;

import '../../legal/legal_routes.dart' show LegalRoutes;
import 'search_text.dart';

class AppDestination {
  const AppDestination({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.route,
    required this.keywords,
  });

  final String id;
  final String title;
  final String subtitle;

  /// A concrete router path (no parameters).
  final String route;

  /// Words and phrases people type to look for this screen.
  final List<String> keywords;

  /// Academy screens disappear with the Academy kill switch.
  bool get isAcademy => route.startsWith('/academy');
}

const List<AppDestination> kAppDestinations = <AppDestination>[
  AppDestination(
    id: 'parent-listening',
    title: 'Listening to a child who is hurting',
    subtitle: 'For parents: bullying, school worries, what to say and when to get help',
    route: '/support/listening-to-your-child',
    keywords: <String>[
      'bullying', 'bullied', 'my child is being bullied', 'struggling child',
      'talk to my child', 'how to talk to my child', 'child is scared',
      'child does not want to go to school', 'school refusal', 'listening to my child',
      'child is sad', 'child is hurting', 'parenting', 'child anxiety',
    ],
  ),
  AppDestination(
    id: 'teacher-guidance',
    title: 'For teachers and mentors',
    subtitle: 'What to do when a student seems to be struggling or tells you something worrying',
    route: '/support/teachers',
    keywords: <String>[
      'teacher', 'teachers', 'for teachers', 'madrasa', 'madrassa', 'mentor',
      'mentors', 'classroom', 'a student told me', 'student is struggling',
      'safeguarding', 'child disclosed', 'imam teacher', 'quran teacher',
      'teacher guidance', 'sunday school',
    ],
  ),
  AppDestination(
    id: 'support-hub',
    title: 'Support',
    subtitle: 'When something is hard: alcohol, drugs, abuse, school and more',
    route: '/support',
    keywords: <String>[
      'support', 'help', 'addiction', 'abuse', 'domestic abuse', 'quiet war',
      'struggling', 'i need help', 'helpline',
    ],
  ),
  AppDestination(
    id: 'qibla',
    title: 'Qibla Finder',
    subtitle: 'Find the direction of the Ka‘ba',
    route: '/qibla',
    keywords: <String>['qibla', 'kaaba', 'kabah', 'kaba', 'direction of prayer'],
  ),
  AppDestination(
    id: 'prayer-times',
    title: 'Prayer Times',
    subtitle: 'Today’s five prayers, with alerts',
    route: '/prayer',
    keywords: <String>[
      'prayer times',
      'prayer time',
      'salah times',
      'when to pray',
      'fajr',
      'dhuhr',
      'zuhr',
      'asr',
      'maghrib',
      'isha',
      'adhan',
      'athan',
      'azan',
    ],
  ),
  AppDestination(
    id: 'huda',
    title: 'Huda — Worship Guides',
    subtitle: 'Step-by-step guides: prayer, wudu, fasting, hajj and more',
    route: '/huda',
    keywords: <String>[
      'how to pray',
      'how to pray salah',
      'worship guides',
      'guides',
      'step by step',
      'huda',
    ],
  ),
  AppDestination(
    id: 'tasbih',
    title: 'Dhikr Session · tasbih counter',
    subtitle: 'Count SubhanAllah, Alhamdulillah and Allahu Akbar to 33',
    route: '/academy/dhikr',
    keywords: <String>[
      'tasbih',
      'tasbih counter',
      'dhikr counter',
      'counter',
      'prayer beads',
      'subhanallah',
      'dhikr session',
    ],
  ),
  AppDestination(
    id: 'tasbeeh-counter',
    title: 'Tasbeeh Counter',
    subtitle: 'A plain tap counter with your own target',
    route: '/tasbeeh',
    keywords: <String>[
      'tasbih',
      'tasbeeh',
      'tasbih counter',
      'counter',
      'dhikr counter',
      '33',
    ],
  ),
  AppDestination(
    id: 'adhkar',
    title: 'Dhikr and Du’a',
    subtitle: 'Morning, evening, sleep, worry, travel and more — pick your moment',
    route: '/adhkar',
    keywords: <String>[
      'dhikr',
      'dua',
      'worry',
      'anxiety',
      'before sleep',
      'waking up',
      'supplication',
      'hisn al muslim',
      'morning evening',
      'remembrance',
    ],
  ),
  AppDestination(
    id: 'names99',
    title: 'The 99 Names of Allah',
    subtitle: 'Learn and play with the Beautiful Names',
    route: '/games/names99',
    keywords: <String>[
      '99 names',
      'names of allah',
      'asma ul husna',
      'asmaul husna',
      'asma al husna',
      'al asma ul husna',
      'beautiful names',
    ],
  ),
  AppDestination(
    id: 'calendar',
    title: 'Islamic Calendar',
    subtitle: 'The Hijri date and the months',
    route: '/calendar',
    keywords: <String>[
      'calendar',
      'islamic calendar',
      'hijri',
      'hijri date',
      'islamic date',
      'islamic months',
      'hijri converter',
      'date converter',
      'converter',
    ],
  ),
  AppDestination(
    id: 'masajid',
    title: 'Masajid and Halal Food',
    subtitle: 'Mosques and halal food near you (needs internet)',
    route: '/masajid',
    keywords: <String>[
      'masjid',
      'masjid near me',
      'mosque near me',
      'halal food',
      'halal restaurant',
      'halal restaurants',
    ],
  ),
  AppDestination(
    id: 'family-tree',
    title: 'The Messengers’ Family Tree',
    subtitle: 'The lineage of the Prophets',
    route: '/family-tree',
    keywords: <String>[
      'family tree',
      'lineage',
      'genealogy',
      'tree of the prophets',
      'messengers tree',
    ],
  ),
  AppDestination(
    id: 'prophets-history',
    title: 'History of the Prophets',
    subtitle: 'The prophets in order, from Adam to Muhammad \uFDFA',
    route: '/prophets/history',
    keywords: <String>[
      'history of the prophets',
      'prophets',
      'prophets timeline',
      'timeline',
      'stories of the prophets',
      'adam',
      'nuh',
      'ibrahim',
      'musa',
      'isa',
    ],
  ),
  AppDestination(
    id: 'letters',
    title: 'Letters School',
    subtitle: 'Learn the Arabic letters, lesson by lesson',
    route: '/academy/letters',
    keywords: <String>[
      'letters',
      'arabic letters',
      'alphabet',
      'arabic alphabet',
      'alif ba ta',
    ],
  ),
  AppDestination(
    id: 'arabic-language',
    title: 'Arabic Language School',
    subtitle: 'Learn Arabic',
    route: '/academy/arabic-language',
    keywords: <String>['learn arabic', 'arabic language', 'arabic'],
  ),
  AppDestination(
    id: 'trivia',
    title: 'Islamic Trivia',
    subtitle: 'A quiz of questions',
    route: '/games/trivia',
    keywords: <String>['trivia', 'quiz', 'quizzes', 'stories trivia'],
  ),
  AppDestination(
    id: 'games',
    title: 'Games',
    subtitle: 'Quizzes, Shatranj, Ludo, Names Memory and more',
    route: '/games',
    keywords: <String>[
      'games',
      'game',
      'chess',
      'shatranj',
      'ludo',
      'game history',
    ],
  ),
  AppDestination(
    id: 'qk',
    title: 'Qur\u2019an Knowledge',
    subtitle: 'Complete the ayah and learn the surahs, with sources',
    route: '/games/g/qk',
    keywords: <String>[
      'quran quiz',
      'quran knowledge',
      'complete the ayah',
      'ayah completion',
      'surah quiz',
    ],
  ),
  AppDestination(
    id: 'names-memory',
    title: 'Names Memory',
    subtitle: 'Match the Names to their spelling',
    route: '/games/memory',
    keywords: <String>['memory game', 'names memory', 'matching game'],
  ),
  AppDestination(
    id: 'hifz',
    title: 'Hifz Planner',
    subtitle: 'Plan your Qur’an memorisation',
    route: '/academy/hifz',
    keywords: <String>[
      'hifz',
      'memorize',
      'memorise',
      'memorization',
      'memorisation',
      'hafiz',
    ],
  ),
  AppDestination(
    id: 'academy-road',
    title: 'From zero to the Qur’an',
    subtitle: 'Ten steps in order: letters, writing, tajweed, reading, memorising',
    route: '/academy/road',
    keywords: <String>['road', 'roadmap', 'path', 'learn quran', 'learn arabic', 'beginner', 'from zero', 'start'],
  ),
  AppDestination(
    id: 'tajweed',
    title: 'Tajweed Rule Cards',
    subtitle: 'Recitation rules with examples (pending scholar review)',
    route: '/academy/recitation',
    keywords: <String>['tajweed', 'tajwid', 'recitation', 'recitation cards'],
  ),
  AppDestination(
    id: 'zakat',
    title: 'Zakat Calculator',
    subtitle: 'Work out the zakat you owe',
    route: '/zakat',
    keywords: <String>['zakat', 'nisab', 'charity', 'alms'],
  ),
  AppDestination(
    id: 'ramadan',
    title: 'Ramadan',
    subtitle: 'Fasting, suhoor, iftar and the nights of Ramadan',
    route: '/ramadan',
    keywords: <String>['ramadan', 'fasting', 'iftar', 'suhoor', 'sehri'],
  ),
  AppDestination(
    id: 'quran',
    title: 'The Qur’an',
    subtitle: 'All 114 surahs, Arabic and English',
    route: '/quran',
    keywords: <String>['quran', 'read quran', 'surah list', 'mushaf'],
  ),
  AppDestination(
    id: 'quran-bookmarks',
    title: 'Qur’an Bookmarks',
    subtitle: 'Verses you saved',
    route: '/quran/bookmarks',
    keywords: <String>['bookmark', 'bookmarks', 'quran bookmarks'],
  ),
  AppDestination(
    id: 'hadith',
    title: 'The Forty Hadith',
    subtitle: 'an-Nawawi’s collection, Arabic and English',
    route: '/hadith',
    keywords: <String>['hadith', 'forty hadith', '40 hadith', 'nawawi'],
  ),
  AppDestination(
    id: 'stories',
    title: 'Stories',
    subtitle: 'Prophets, companions, khutbahs and daily duas',
    route: '/stories',
    keywords: <String>['stories', 'story', 'khutbah', 'khutbahs'],
  ),
  AppDestination(
    id: 'library-books',
    title: 'Books to download',
    subtitle: 'Prophets, history, the Last Day and children\u2019s books, saved to read offline',
    route: '/library',
    keywords: <String>['books', 'book', 'library', 'download books', 'ebook', 'read', 'children books', 'gog and magog', 'day of judgment'],
  ),
  AppDestination(
    id: 'seerah',
    title: 'Seerah School',
    subtitle: 'The life of the Prophet ﷺ',
    route: '/academy/seerah',
    keywords: <String>[
      'seerah',
      'sirah',
      'life of the prophet',
      'biography of the prophet',
    ],
  ),
  AppDestination(
    id: 'nikah-guide',
    title: 'Marriage — The Nikah',
    subtitle: 'The Huda guide: consent, guardian, witnesses, mahr',
    route: '/huda/guide?id=huda-nikah',
    keywords: <String>[
      'nikah',
      'marriage',
      'getting married',
      'wedding',
      'marry',
    ],
  ),
  AppDestination(
    id: 'night-prayer',
    title: 'Tahajjud — The Night Prayer',
    subtitle: 'The Huda guide: the Qur’an and hadith on praying in the night',
    route: '/huda/guide?id=huda-tahajjud',
    keywords: <String>[
      'tahajjud',
      'tahajud',
      'tahajood',
      'night prayer',
      'qiyam al layl',
      'qiyam',
      'late night prayer',
    ],
  ),
  AppDestination(
    id: 'witr-guide',
    title: 'Witr & The Night Routine',
    subtitle: 'The Huda guide: witr, the qunut and the last words before sleep',
    route: '/huda/guide?id=huda-witr',
    keywords: <String>[
      'witr',
      'qunut',
      'night routine',
    ],
  ),
  AppDestination(
    id: 'what-is-islam',
    title: 'What Is Islam?',
    subtitle: 'The Huda guide: the word, the verses and the hadith',
    route: '/huda/guide?id=huda-what-is-islam',
    keywords: <String>[
      'what is islam',
      'meaning of islam',
      'islam meaning',
      'define islam',
      'what does islam mean',
    ],
  ),
  AppDestination(
    id: 'patience',
    title: 'Hardship & Relief',
    subtitle: 'The Huda guide for the tested: the dua of distress and more',
    route: '/huda/guide?id=huda-hardship',
    keywords: <String>[
      'patience',
      'sabr',
      'hardship',
      'trials',
      'difficulty',
      'distress',
    ],
  ),
  AppDestination(
    id: 'jumuah',
    title: 'Jumu’ah — set your mosque’s time',
    subtitle: 'On Prayer Times, with a link to find a masjid',
    route: '/prayer',
    keywords: <String>['jumuah', 'jumah', 'juma', 'friday prayer'],
  ),
  AppDestination(
    id: 'marriage',
    title: 'Family Life School',
    subtitle: 'Marriage and the home (see also the Huda guide on the Nikah)',
    route: '/academy/family-life',
    keywords: <String>['marriage', 'family life', 'husband', 'wife'],
  ),
  AppDestination(
    id: 'hajj',
    title: 'Hajj and Umrah',
    subtitle: 'The pilgrimage, step by step',
    route: '/academy/hajj-umrah-pack',
    keywords: <String>['hajj', 'umrah'],
  ),
  AppDestination(
    id: 'madhhab',
    title: 'The Four Schools — How They Differ',
    subtitle:
        'The Huda guide: what a madhhab is, with one sourced example',
    route: '/huda/guide?id=huda-madhhab-overview',
    keywords: <String>[
      'madhhab',
      'difference between schools',
      'hands in prayer',
      'school of law',
      'schools of thought',
      'difference of opinion',
      'scholars disagree',
      'hanafi',
      'shafii',
      'maliki',
      'hanbali',
    ],
  ),
  AppDestination(
    id: 'ask-hadi',
    title: 'Ask Hādi',
    subtitle: 'Ask a question and get an answer from the sources',
    route: '/hadi',
    keywords: <String>['ask hadi', 'hadi', 'ask a question'],
  ),
  AppDestination(
    id: 'sakina',
    title: 'Sakina',
    subtitle: 'A page of comfort and calm',
    route: '/sakina',
    keywords: <String>['sakina', 'comfort', 'calm', 'anxiety'],
  ),
  AppDestination(
    id: 'feelings',
    title: 'For Your Heart',
    subtitle: 'A guide for what you are feeling',
    route: '/feelings',
    keywords: <String>['feelings', 'emotions', 'for your heart'],
  ),
  AppDestination(
    id: 'new-muslim',
    title: 'New Muslim Path',
    subtitle: 'A first path for someone new to Islam',
    route: '/new-muslim',
    keywords: <String>[
      'new muslim',
      'new to islam',
      'becoming muslim',
      'revert',
      'convert',
      'shahada',
    ],
  ),
  AppDestination(
    id: 'verse-cards',
    title: 'Verse Cards',
    subtitle: 'Make a card of a verse to share',
    route: '/share',
    keywords: <String>['verse card', 'verse cards', 'share a verse'],
  ),
  AppDestination(
    id: 'my-log',
    title: 'My log',
    subtitle: 'Your own totals and a calendar of what you logged',
    route: '/my-log',
    keywords: <String>[
      'my log',
      'log',
      'progress',
      'totals',
      'history',
      'tracking',
      'track',
      'habit',
      'habits',
    ],
  ),
  AppDestination(
    id: 'invite-friend',
    title: 'Invite a friend',
    subtitle: 'Preview and share a link to the app',
    route: '/share',
    keywords: <String>['invite', 'invite a friend', 'tell a friend'],
  ),
  AppDestination(
    id: 'free-downloads',
    title: 'Free downloads',
    subtitle: 'Naats and nasheeds you can download from the source',
    route: '/player/downloads',
    keywords: <String>['download naat', 'download nasheed', 'free naat', 'free nasheed', 'free downloads', 'mp3'],
  ),
  AppDestination(
    id: 'naat-words',
    title: 'Naat Words',
    subtitle: 'Read and learn the words of naats, in your language',
    route: '/player/words',
    keywords: <String>[
      'naat words',
      'naat lyrics',
      'nasheed lyrics',
      'lyrics',
      'words of naat',
      'burda',
      'tala al badru',
      'lab pe aati hai dua',
      'learn naat', 'hindi naat', 'urdu naat', 'mustafa jaan e rahmat', 'salam', 'devanagari',
    ],
  ),
  AppDestination(
    id: 'nasheeds',
    title: 'Nasheed Player',
    subtitle: 'Nasheeds and naats',
    route: '/player',
    keywords: <String>['nasheed', 'naat', 'nasheeds'],
  ),
  AppDestination(
    id: 'notes',
    title: 'Notes',
    subtitle: 'Your notes',
    route: '/notes',
    keywords: <String>['notes', 'my notes'],
  ),
  AppDestination(
    id: 'privacy',
    title: 'Privacy Policy',
    subtitle: 'What the app keeps, and where',
    route: LegalRoutes.privacy,
    keywords: <String>['privacy', 'privacy policy', 'my data', 'data safety'],
  ),
  AppDestination(
    id: 'language',
    title: 'Language and Voice',
    subtitle: 'Choose your language',
    route: '/settings/language',
    keywords: <String>['language', 'change language', 'voice'],
  ),
  AppDestination(
    id: 'body-mind-soul',
    title: 'Body, Mind and Soul',
    subtitle: 'How worship and living by Islam relate to health: what the faith teaches, what research found, and cautions',
    route: '/body-mind-soul',
    keywords: <String>[
      'body mind and soul', 'healthy living in islam', 'islam and health',
      'faith and health', 'health benefits of wudu', 'health benefits of prayer',
      'health benefits of fasting', 'health myth check', 'healthy habits',
      'is wudu good for health', 'does fasting help health',
    ],
  ),
];

/// Destinations that answer [query], best first (an exact keyword beats a
/// keyword contained in the query, which beats a partial one), then list
/// order. Needs 3+ characters. [academyOn] false hides Academy screens.
List<AppDestination> matchDestinations(
  String query, {
  bool academyOn = true,
  int limit = 6,
  List<AppDestination> destinations = kAppDestinations,
}) {
  final String q = normalizeSearchQuery(query);
  if (q.length < 3) return const <AppDestination>[];
  final List<String> qt = searchTokens(q, dropStopwords: true);
  if (qt.isEmpty) return const <AppDestination>[];
  final Set<String> qSet = qt.toSet();

  final List<(int, int, AppDestination)> scored = <(int, int, AppDestination)>[];
  for (int i = 0; i < destinations.length; i++) {
    final AppDestination d = destinations[i];
    if (!academyOn && d.isAcademy) continue;
    int best = 0;
    for (final String phrase in <String>[...d.keywords, d.title]) {
      final List<String> kt = searchTokens(phrase, dropStopwords: true);
      if (kt.isEmpty) continue;
      int score = 0;
      if (kt.every(qSet.contains)) {
        // The whole keyword is in the query; exact when nothing else is.
        score = kt.length == qSet.length && qSet.every(kt.contains) ? 3 : 2;
      } else if (queryTokensCovered(qt, searchTokens(phrase))) {
        score = 1;
      }
      if (score > best) best = score;
    }
    if (best > 0) scored.add((best, i, d));
  }
  scored.sort(((int, int, AppDestination) a, (int, int, AppDestination) b) {
    final int byScore = b.$1.compareTo(a.$1);
    return byScore != 0 ? byScore : a.$2.compareTo(b.$2);
  });
  return <AppDestination>[
    for (final (int, int, AppDestination) s in scored.take(limit)) s.$3,
  ];
}
