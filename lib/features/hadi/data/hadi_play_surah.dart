/// "Play surah Baqarah with English translation": Hadi understands a request
/// to hear a surah, even with typos ("Playbsirah bakarah"), and takes the
/// person to the reader, which starts the recitation and shows the
/// translation under each ayah. Pure, so it is tested without a screen.
library;

abstract final class HadiPlaySurah {
  static const List<String> _display = <String>[
  'Al-Fatihah',
  'Al-Baqarah',
  'Ali \'Imran',
  'An-Nisa',
  'Al-Ma\'idah',
  'Al-An\'am',
  'Al-A\'raf',
  'Al-Anfal',
  'At-Tawbah',
  'Yunus',
  'Hud',
  'Yusuf',
  'Ar-Ra\'d',
  'Ibrahim',
  'Al-Hijr',
  'An-Nahl',
  'Al-Isra',
  'Al-Kahf',
  'Maryam',
  'Ta-Ha',
  'Al-Anbiya',
  'Al-Hajj',
  'Al-Mu\'minun',
  'An-Nur',
  'Al-Furqan',
  'Ash-Shu\'ara',
  'An-Naml',
  'Al-Qasas',
  'Al-Ankabut',
  'Ar-Rum',
  'Luqman',
  'As-Sajdah',
  'Al-Ahzab',
  'Saba',
  'Fatir',
  'Ya-Sin',
  'As-Saffat',
  'Sad',
  'Az-Zumar',
  'Ghafir',
  'Fussilat',
  'Ash-Shura',
  'Az-Zukhruf',
  'Ad-Dukhan',
  'Al-Jathiyah',
  'Al-Ahqaf',
  'Muhammad',
  'Al-Fath',
  'Al-Hujurat',
  'Qaf',
  'Adh-Dhariyat',
  'At-Tur',
  'An-Najm',
  'Al-Qamar',
  'Ar-Rahman',
  'Al-Waqi\'ah',
  'Al-Hadid',
  'Al-Mujadila',
  'Al-Hashr',
  'Al-Mumtahanah',
  'As-Saff',
  'Al-Jumu\'ah',
  'Al-Munafiqun',
  'At-Taghabun',
  'At-Talaq',
  'At-Tahrim',
  'Al-Mulk',
  'Al-Qalam',
  'Al-Haqqah',
  'Al-Ma\'arij',
  'Nuh',
  'Al-Jinn',
  'Al-Muzzammil',
  'Al-Muddaththir',
  'Al-Qiyamah',
  'Al-Insan',
  'Al-Mursalat',
  'An-Naba',
  'An-Nazi\'at',
  '\'Abasa',
  'At-Takwir',
  'Al-Infitar',
  'Al-Mutaffifin',
  'Al-Inshiqaq',
  'Al-Buruj',
  'At-Tariq',
  'Al-A\'la',
  'Al-Ghashiyah',
  'Al-Fajr',
  'Al-Balad',
  'Ash-Shams',
  'Al-Layl',
  'Ad-Duha',
  'Ash-Sharh',
  'At-Tin',
  'Al-\'Alaq',
  'Al-Qadr',
  'Al-Bayyinah',
  'Az-Zalzalah',
  'Al-\'Adiyat',
  'Al-Qari\'ah',
  'At-Takathur',
  'Al-\'Asr',
  'Al-Humazah',
  'Al-Fil',
  'Quraysh',
  'Al-Ma\'un',
  'Al-Kawthar',
  'Al-Kafirun',
  'An-Nasr',
  'Al-Masad',
  'Al-Ikhlas',
  'Al-Falaq',
  'An-Nas'
  ];

  static const List<List<String>> _names = <List<String>>[
  <String>['fatiha', 'fatihah', 'fateha', 'fatehah', 'opening'],
  <String>['baqarah', 'bakarah', 'baqara', 'bakara'],
  <String>['imran', 'aliimran', 'ali imran'],
  <String>['nisa', 'nisaa'],
  <String>['maidah', 'maida', 'maaidah'],
  <String>['anam', 'anaam'],
  <String>['araf', 'aaraf'],
  <String>['anfal'],
  <String>['tawbah', 'tauba', 'tawba', 'taubah', 'baraah'],
  <String>['yunus', 'yunis', 'younus'],
  <String>['hud', 'hood'],
  <String>['yusuf', 'yousuf', 'yousef', 'yusif'],
  <String>['rad', 'raad'],
  <String>['ibrahim', 'ibraheem'],
  <String>['hijr'],
  <String>['nahl'],
  <String>['isra', 'israa', 'bani israil'],
  <String>['kahf', 'kahaf'],
  <String>['maryam', 'mariam', 'maryum'],
  <String>['taha', 'ta ha'],
  <String>['anbiya', 'ambiya', 'anbiyaa'],
  <String>['hajj'],
  <String>['muminun', 'muminoon', 'mominoon'],
  <String>['nur', 'noor'],
  <String>['furqan', 'furkan'],
  <String>['shuara', 'shuaraa'],
  <String>['naml'],
  <String>['qasas'],
  <String>['ankabut', 'ankaboot'],
  <String>['rum', 'room'],
  <String>['luqman', 'lukman'],
  <String>['sajdah', 'sajda'],
  <String>['ahzab'],
  <String>['saba'],
  <String>['fatir'],
  <String>['yasin', 'yaseen', 'yaaseen', 'ya sin'],
  <String>['saffat'],
  <String>['sad'],
  <String>['zumar'],
  <String>['ghafir', 'mumin'],
  <String>['fussilat'],
  <String>['shura'],
  <String>['zukhruf'],
  <String>['dukhan'],
  <String>['jathiyah', 'jasiyah'],
  <String>['ahqaf'],
  <String>['muhammad'],
  <String>['fath'],
  <String>['hujurat'],
  <String>['qaf'],
  <String>['dhariyat', 'zariyat'],
  <String>['tur'],
  <String>['najm'],
  <String>['qamar'],
  <String>['rahman', 'rehman'],
  <String>['waqiah', 'waqia', 'waqiya', 'waqiyah'],
  <String>['hadid'],
  <String>['mujadila', 'mujadilah'],
  <String>['hashr'],
  <String>['mumtahanah', 'mumtahana'],
  <String>['saff'],
  <String>['jumuah', 'jumah', 'jumua'],
  <String>['munafiqun', 'munafiqoon'],
  <String>['taghabun'],
  <String>['talaq'],
  <String>['tahrim'],
  <String>['mulk'],
  <String>['qalam'],
  <String>['haqqah', 'haaqqah'],
  <String>['maarij'],
  <String>['nuh'],
  <String>['jinn'],
  <String>['muzzammil', 'muzammil'],
  <String>['muddaththir', 'muddathir', 'mudassir'],
  <String>['qiyamah', 'qiyama'],
  <String>['insan', 'dahr'],
  <String>['mursalat'],
  <String>['naba'],
  <String>['naziat'],
  <String>['abasa'],
  <String>['takwir'],
  <String>['infitar'],
  <String>['mutaffifin'],
  <String>['inshiqaq'],
  <String>['buruj'],
  <String>['tariq'],
  <String>['ala', 'aala'],
  <String>['ghashiyah', 'ghashiya'],
  <String>['fajr'],
  <String>['balad'],
  <String>['shams'],
  <String>['layl', 'lail'],
  <String>['duha', 'dhuha'],
  <String>['sharh', 'inshirah', 'alam nashrah'],
  <String>['tin'],
  <String>['alaq'],
  <String>['qadr'],
  <String>['bayyinah', 'bayyina'],
  <String>['zalzalah', 'zilzal', 'zilzaal'],
  <String>['adiyat'],
  <String>['qariah', 'qaria'],
  <String>['takathur'],
  <String>['asr'],
  <String>['humazah'],
  <String>['fil'],
  <String>['quraysh', 'quraish'],
  <String>['maun'],
  <String>['kawthar', 'kausar', 'kawsar'],
  <String>['kafirun', 'kafiroon'],
  <String>['nasr'],
  <String>['masad', 'lahab'],
  <String>['ikhlas', 'ikhlaas'],
  <String>['falaq'],
  <String>['nas', 'naas']
  ];

  /// Display name of surah [number] (1-114), or null.
  static String? nameOf(int number) =>
      number >= 1 && number <= 114 ? _display[number - 1] : null;

  /// Surahs named after a person: "play Yusuf" may mean a singer, so these
  /// need the word "surah".
  static const Set<int> _needsWord = <int>{10, 11, 12, 14, 19, 31, 47, 71};

  static final RegExp _surahWord = RegExp(r'^b?s(?:u|oo|i|o)rr?(?:a|ah|aa|aah|at)$');
  static const Set<String> _notSurahWord = <String>{'sure', 'sore'};

  static const Set<String> _verbs = <String>{
    'play', 'plya', 'paly', 'pley', 'plai', 'recite', 'recitate', 'listen',
    'hear', 'stream', 'start',
  };

  /// Words that are not a surah name: fillers, and the things a person asks
  /// for when they mean something else than a surah.
  static const Set<String> _filler = <String>{
    'the', 'a', 'an', 'of', 'to', 'me', 'my', 'please',
    'pls', 'can', 'you', 'could', 'would', 'i', 'want', 'like',
    'with', 'in', 'and', 'on', 'english', 'translation', 'urdu', 'arabic',
    'audio', 'full', 'whole', 'slowly', 'now', 'for', 'it', 'this',
    'that', 'some', 'hadi', 'al', 'ar', 'as', 'at', 'az',
    'ash', 'ad', 'adh', 'chapter', 'from', 'by', 'mishary', 'alafasy',
    'sudais', 'reciter', 'recitation', 'quran', 'koran', 'holy', 'read', 'out',
    'loud', 'up', 'put', 'pause', 'stop',
  };

  /// Things that mean the person wants something other than a surah, unless
  /// they also say "surah".
  static final RegExp _otherAudio = RegExp(
    r'\b(?:dua|duas|dhikr|adhkar|adhan|azan|athan|nasheed|nasheeds|naat|'
    r'song|songs|music|game|games|prayer|prayers|salah|time|times|rakat|'
    r'rakah|video|movie|story|stories|quiz)\b',
  );

  static final RegExp _question = RegExp(
    r'^\s*(?:what|whats|why|how|is|are|must|should|does|do|when|who|which|where)\b|\?',
  );

  static String _fold(String input) {
    String s = input.toLowerCase().replaceAll(RegExp(r'[^a-z]'), '');
    s = s
        .replaceAll('q', 'k')
        .replaceAll('ee', 'i')
        .replaceAll('oo', 'u')
        .replaceAll('ou', 'u')
        .replaceAll('aa', 'a')
        .replaceAll('ii', 'i')
        .replaceAll('uu', 'u');
    s = s.replaceAll(RegExp(r'h$'), '');
    return s.replaceAllMapped(RegExp(r'(.)\1+'), (Match m) => m.group(1)!);
  }

  static int _distance(String a, String b) {
    if (a == b) return 0;
    if (a.isEmpty) return b.length;
    if (b.isEmpty) return a.length;
    List<int> prev = List<int>.generate(b.length + 1, (int i) => i);
    for (int i = 1; i <= a.length; i++) {
      final List<int> cur = List<int>.filled(b.length + 1, 0);
      cur[0] = i;
      for (int j = 1; j <= b.length; j++) {
        final int cost = a[i - 1] == b[j - 1] ? 0 : 1;
        int best = prev[j] + 1;
        if (cur[j - 1] + 1 < best) best = cur[j - 1] + 1;
        if (prev[j - 1] + cost < best) best = prev[j - 1] + cost;
        cur[j] = best;
      }
      prev = cur;
    }
    return prev[b.length];
  }

  static final Map<String, int> _exact = _buildExact();

  static Map<String, int> _buildExact() {
    final Map<String, int> m = <String, int>{};
    for (int i = 0; i < _names.length; i++) {
      for (final String n in _names[i]) {
        m.putIfAbsent(_fold(n), () => i + 1);
      }
    }
    return m;
  }

  /// The surah a single (folded) word names, or null. Short names must match
  /// exactly; longer words may be one or two letters off.
  static int? _lookup(String word, {required bool strict}) {
    final String f = _fold(word);
    if (f.length < 2) return null;
    final int? exact = _exact[f];
    if (exact != null) {
      if (strict && f.length < 4) return null;
      return exact;
    }
    if (f.length < 5) return null;
    final int allowed = f.length >= 8 ? 2 : 1;
    int best = allowed + 1;
    int? found;
    bool tie = false;
    _exact.forEach((String k, int n) {
      if (k.length < 5) return;
      final int d = _distance(f, k);
      if (d < best) {
        best = d;
        found = n;
        tie = false;
      } else if (d == best && found != n) {
        tie = true;
      }
    });
    return (best <= allowed && !tie) ? found : null;
  }

  /// The surah number the question asks to hear, or null when it is not a
  /// request to play a surah.
  static int? surahFor(String question) {
    final String q = question.toLowerCase();
    final List<String> raw = RegExp(r"[a-z0-9]+").allMatches(q).map((Match m) => m.group(0)!).toList();
    if (raw.isEmpty || raw.length > 14) return null;

    // "Playbsirah" is "play" stuck to the next word.
    final List<String> tokens = <String>[];
    for (final String t in raw) {
      if (t.length > 4 &&
          t.startsWith('play') &&
          !const <String>{'played', 'player', 'plays', 'playing'}.contains(t)) {
        tokens..add('play')..add(t.substring(4));
      } else {
        tokens.add(t);
      }
    }

    final bool verb = tokens.any((String t) =>
        _verbs.contains(t) || t.startsWith('recit') || t.startsWith('listen'));
    if (!verb) return null;

    final bool surahWord = tokens.any(
        (String t) => _surahWord.hasMatch(t) && !_notSurahWord.contains(t));
    if (!surahWord && _otherAudio.hasMatch(q)) return null;
    // Without the word "surah" a question is a question, not a request.
    if (!surahWord && _question.hasMatch(q)) return null;

    final List<String> words = <String>[
      for (final String t in tokens)
        if (!_filler.contains(t) &&
            !_verbs.contains(t) &&
            !t.startsWith('recit') &&
            !t.startsWith('listen') &&
            !t.startsWith('trans') &&
            !(_surahWord.hasMatch(t) && !_notSurahWord.contains(t)))
          t,
    ];
    if (words.isEmpty) return null;

    // "surah 67"
    for (final String w in words) {
      final int? n = int.tryParse(w);
      if (n != null) return surahWord && n >= 1 && n <= 114 ? n : null;
    }

    // Candidates: each word, each joined pair and triple ("ali imran").
    final List<String> cands = <String>[
      ...words,
      for (int i = 0; i + 1 < words.length; i++) words[i] + words[i + 1],
      for (int i = 0; i + 2 < words.length; i++)
        words[i] + words[i + 1] + words[i + 2],
    ];
    final bool strict = !surahWord;
    int? hit(int? n) => (n != null && strict && _needsWord.contains(n)) ? null : n;
    for (final String c in cands) {
      final int? n = hit(_lookup(c, strict: strict));
      if (n != null) return n;
      if (c.length > 4 && (c.startsWith('al') || c.startsWith('an'))) {
        final int? m = hit(_lookup(c.substring(2), strict: strict));
        if (m != null) return m;
      }
    }
    return null;
  }

  static final RegExp _wantsTranslation = RegExp(r'\btrans\w*|\benglish\b');

  /// The reply for a request to play a surah, or null.
  static String? reply(String question) {
    final int? n = surahFor(question);
    if (n == null) return null;
    final String name = nameOf(n)!;
    final bool tr = _wantsTranslation.hasMatch(question.toLowerCase());
    return 'Playing Surah $name. '
        '${tr ? 'After each ayah I read the English translation aloud, and it shows on screen too. ' : 'The translation shows under each ayah. '}'
        'Use the bar at the bottom to pause, choose a reciter, set a sleep '
        'timer, or pick where to start.\n[GO:/quran/$n?play=${tr ? 2 : 1}]';
  }
}
