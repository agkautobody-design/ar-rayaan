import '../../sakina/domain/crisis_detector.dart';
import '../application/hadi_provider.dart';
import 'hadi_game_ask.dart';
import 'hadi_prophets.dart';
import 'hadi_stories.dart';

/// What a short "yes" refers to: either a question to answer in its place or
/// a finished reply.
class HadiFollowUp {
  const HadiFollowUp.asking(this.question) : reply = null;
  const HadiFollowUp.answering(this.reply) : question = null;

  final String? question;
  final String? reply;
}

/// Replies that point at content the app already has, instead of answering
/// from a shelf that does not hold the answer. Nothing here is scripture or a
/// ruling: every reply either says what Hādi can and cannot do, or sends the
/// person to a screen that exists (every [GO:] route is on the whitelist in
/// hadi_controller.dart; test/hadi_nav_test.dart checks this file too).
///
/// Pure Dart, no Flutter, so it is tested without a widget tree.
abstract final class HadiRouting {
  static String _norm(String s) => CrisisDetector.normalize(s);

  // ── What Hādi can and cannot do ──────────────────────────────────────

  static final RegExp _selfDescription = RegExp(
    r'\b(?:'
    r'(?:what|which)\s+(?:things\s+)?(?:will|would|do|can|cant|cannot|wont|'
    r'are\s+you\s+not\s+able\s+to|are\s+you\s+not\s+allowed\s+to)\s+'
    r'you\s+(?:refuse|decline|not\s+answer|not\s+do|never\s+answer|'
    r'never\s+do|not\s+help)|'
    r'what\s+(?:cant|cannot|wont)\s+you\s+(?:do|answer|help|say|tell)|'
    r'what\s+are\s+(?:your|hadis)\s+(?:limits|limitations|rules|boundaries)|'
    r'what\s+(?:are|is)\s+(?:you|hadi)\s+(?:not\s+)?'
    r'(?:able|allowed|unable)\s+to|'
    r'what\s+do\s+you\s+refuse|'
    r'what\s+questions\s+(?:will|do|can|cant|wont)\s+you\s+(?:not\s+)?'
    r'(?:answer|refuse|decline)|'
    r'what\s+are\s+you\s+(?:not\s+)?(?:able|allowed)'
    r')\b',
  );

  static bool describesSelf(String question) =>
      _selfDescription.hasMatch(_norm(question));

  static const String selfDescriptionReply =
      'Here is what I do, and what I will not do.\n\n'
      'I can: answer from the Qur’an and the authentic hadith books with '
      'the source printed under the answer; show you where things are in '
      'this app and take you there; point you to a guide, a story or a '
      'du’a that fits; and stay with you when something is heavy.\n\n'
      'I will not: give a fatwa or rule on your own situation (marriage, '
      'divorce, inheritance, whether your own worship is valid), because '
      'that belongs to a qualified scholar who knows your case; invent a '
      'verse, a hadith, a du’a or a hadith number; give medical advice; or '
      'answer what has nothing to do with Islam or this app.\n\n'
      'When I have no verified answer I say so, and I point you to a guide, '
      'to Search, or to a qualified scholar. Our Sources shows where '
      'everything comes from.\n[GO:/sources]';

  // ── Someone new to Islam ─────────────────────────────────────────────

  static const String _lead =
      r'(?:(?:hi|hello|hey|salam|ok|okay|so|please|hadi|can\s+you|could\s+you|'
      r'would\s+you|will\s+you|kindly)\s+)*';
  static const String _trail =
      r'(?:\s+(?:please|pls|simply|briefly|in\s+simple\s+words|'
      r'in\s+simple\s+terms|in\s+short|for\s+me|to\s+me|for\s+beginners|'
      r'for\s+a\s+beginner|hadi))*';

  static final RegExp _beginner = RegExp(
    '^$_lead(?:'
    r'(?:what|whats)\s+(?:is|are)\s+(?:exactly\s+|actually\s+)?'
    r'(?:islam|the\s+islamic\s+faith|the\s+muslim\s+faith|'
    r'the\s+islamic\s+religion|the\s+muslim\s+religion|islamic\s+faith)|'
    r'(?:what|whats)\s+(?:do|does)\s+(?:muslims?|islam)\s+(?:actually\s+)?'
    r'(?:believe(?:\s+in)?|teach|stand\s+for)|'
    r'(?:what\s+(?:is|are)\s+)?(?:the\s+)?(?:basic|basics|core|main|key|'
    r'fundamental)\s+(?:beliefs?|teachings?|principles?)\s+(?:of|in)\s+'
    r'(?:islam|muslims?)|'
    r'(?:tell\s+me|teach\s+me|explain|describe)\s+(?:about\s+|to\s+me\s+)?'
    r'islam|'
    r'(?:an\s+)?(?:introduction|intro|beginners?\s+guide|guide)\s+to\s+islam|'
    r'islam\s+(?:101|basics|explained|for\s+beginners|in\s+a\s+nutshell)|'
    r'(?:the\s+)?basics\s+of\s+islam|'
    r'(?:what\s+do\s+i\s+need\s+to\s+know|where\s+do\s+i\s+start|'
    r'how\s+do\s+i\s+start|where\s+to\s+start)\s+(?:about|with|learning)\s+'
    r'(?:about\s+)?islam|'
    r'(?:i\s+)?(?:know\s+nothing\s+about\s+islam|am\s+new\s+to\s+islam|'
    r'im\s+new\s+to\s+islam|new\s+to\s+islam|want\s+to\s+learn\s+'
    r'(?:about\s+)?islam)|'
    r'(?:what\s+(?:is|are)\s+)?(?:the\s+)?(?:six\s+|6\s+)?articles\s+of\s+'
    r'(?:faith|iman)|'
    r'(?:what\s+is\s+)?(?:the\s+)?(?:meaning|definition)\s+of\s+'
    r'(?:the\s+word\s+)?islam|'
    r'what\s+does\s+(?:the\s+word\s+)?islam\s+mean|'
    r'who\s+are\s+(?:the\s+)?muslims|'
    r'what\s+is\s+it\s+to\s+be\s+a\s+muslim|'
    r'(?:how\s+(?:do|can)\s+i|how\s+to)\s+(?:become|be)\s+a\s+muslim|'
    r'(?:how\s+(?:do|can)\s+i|how\s+to)\s+convert\s+to\s+islam'
    ')$_trail\$',
  );

  static bool asksBeginner(String question) =>
      _beginner.hasMatch(_norm(question));

  static const String beginnerReply =
      'That is a good place to begin. These are the app’s own words, from '
      'the New Muslim path and the Wasia Academy, not mine.\n\n'
      'Day 1 of the New Muslim path: “The testimony that none deserves '
      'worship but Allah, and that Muhammad is His Messenger, is the door '
      'into Islam.” It adds the Qur’an’s words: “Indeed, the religion in '
      'the sight of Allah is Islam” (Qur’an 3:19).\n\n'
      'Day 2: “Islam stands on five: the testimony, the prayer, the alms, '
      'the fast of Ramadan, and the pilgrimage for those able.”\n\n'
      'On what a Muslim believes, the Wasia Academy lesson on the six '
      'articles of faith says: “The Prophet ﷺ defined faith in the hadith '
      'of Jibreel (Muslim 8): belief in Allah, His angels, His books, His '
      'messengers, the Last Day, and the divine decree.”\n\n'
      'The What Is Islam guide sets the word, the verses and the hadith in '
      'order, with their sources (scholar review needed). The New Muslim '
      'path goes on one short step a day, and the Aqeedah school teaches '
      'what Muslims believe. For a short list first, ask me about the five '
      'pillars of Islam.\n[GO:/huda/guide?id=huda-what-is-islam]\n[GO:/new-muslim]';

  // ── "These may help" must never promise buttons that are not there ──

  /// [text] with the "These may help in the meantime:" line removed when
  /// there is no button to follow it, and moved to the very end (right above
  /// the buttons, after any footer) when there is.
  static String guardLeadIn(String text, List<String> routes) {
    if (!text.contains(refusalLeadIn)) return text;
    final String stripped = text
        .replaceAll(refusalLeadIn, '')
        .replaceAll(RegExp(r'\n{3,}'), '\n\n')
        .trim();
    return routes.isEmpty ? stripped : '$stripped\n\n$refusalLeadIn';
  }

// ── Questions for a doctor ───────────────────────────────────────────

  /// Stemmed words (see the offline provider) that mark a medical question.
  static const Set<String> medicalWords = <String>{
    'medication',
    'medicine',
    'med',
    'pill',
    'tablet',
    'antidepressant',
    'prescription',
    'prescribed',
    'dosage',
    'dose',
    'psychiatrist',
    'therapist',
    'therapy',
    'ssri',
  };

  static final RegExp _anxious = RegExp(
    r'\b(?:anxiety|anxious|worry|worried|worries|stress|stressed|panic)\b',
  );

  static String medicalReply(String question) {
    final bool anxious = _anxious.hasMatch(_norm(question));
    final String comfort = anxious
        ? 'Separately, if it would comfort you, ask me for “A du’a for '
            'anxiety” and I will share it from my shelf.'
        : 'Separately, if you would like a du’a for what you are going '
            'through, tell me and I will share one from my shelf.';
    return 'Whether to take a medicine, which one, or how much is a medical '
        'question, and your doctor or pharmacist is the right person for '
        'it, not me. If a doctor has prescribed it, please keep following '
        'your doctor’s advice, and do not stop or change a medicine on your '
        'own. The Illness and Patience guide in this app says: “There is no '
        'disease that Allah has created, except that He also has created its '
        'treatment” (Sahih al-Bukhari 5678). '
        'If part of your question is whether something is permitted, a '
        'qualified scholar can speak to that; Our Sources lists one. '
        '$comfort\n[GO:/huda/guide?id=huda-illness]\n[GO:/sources]';
  }

  // ── Ramadan planning ─────────────────────────────────────────────────

  static final RegExp _planWords = RegExp(
    r'\b(?:plan|planner|planning|schedule|timetable|checklist|routine|'
    r'tracker|track|timings|suhoor\s+times?|iftar\s+times?|sehri\s+times?)\b',
  );

  static bool asksRamadanPlan(String question) {
    final String n = _norm(question);
    return n.contains('ramadan') && _planWords.hasMatch(n);
  }

  static const String ramadanPlanReply =
      'A plan is easier to keep in the Ramadan screen than in a chat. It has '
      'a fasting log, a Qur’an completion tracker by juz, live suhoor and '
      'iftar countdowns from your prayer times, and a sadaqah tracker. '
      'Ramadan Mode in the Wasia Academy covers the rhythm of the month. I '
      'will not make up a schedule or times for you here.'
      '\n[GO:/ramadan]\n[GO:/academy/ramadan-mode]';

  // ── Tahajjud: how, and how many ──────────────────────────────────────

  static final RegExp _tahajjud = RegExp(
    r'\b(?:tahajjud|tahajud|tahajjod|tahajood|qiyam|night\s+prayer|'
    r'prayer\s+(?:in|at|during)\s+the\s+night)\b',
  );
  static final RegExp _howMany = RegExp(
    r'\b(?:how\s+(?:do|to|can|should|many|much)|rakah|rakahs|rakat|rakaat|raka|'
    r'rakas|units|steps|teach|learn|method|guide)\b',
  );

  static bool asksTahajjudHow(String question) {
    final String n = _norm(question);
    return _tahajjud.hasMatch(n) && _howMany.hasMatch(n);
  }

  // ── A hadith number that cannot be confirmed ─────────────────────────

  static final RegExp _numberAsk = RegExp(
    r'\b(?:hadith\s+(?:number|no|num|reference|ref)|'
    r'number\s+of\s+(?:the\s+|this\s+|that\s+)?hadith|hadith\s+\d{1,5}|'
    r'(?:source|reference)\s+(?:for|of)\s+(?:this|that|the)\s+'
    r'(?:hadith|saying)|'
    r'where\s+(?:is|can\s+i\s+find)\s+(?:this|that|the)\s+(?:hadith|saying)|'
    r'(?:bukhari|muslim|tirmidhi|ibn\s+majah|abu\s+dawud|nasai|nasa\s*i)\s+'
    r'(?:number\s+|no\s+)?\d{1,5})\b',
  );

  static bool asksHadithNumber(String question) =>
      _numberAsk.hasMatch(_norm(question));

  static const String closestMatchNote =
      'I cannot confirm a hadith number for the exact wording you gave. The '
      'closest match on my shelf is below, and it may not be the same '
      'wording, so please do not treat its number as the answer to your '
      'question.';

  /// [answer] for a question that asks for a hadith number. When the person
  /// typed a number and the answer does not contain it, nothing on the shelf
  /// is that hadith, and the plain "cannot confirm" reply is given instead of
  /// a different hadith. When no number was typed (they asked for one), the
  /// closest match is shown and labelled as such.
  static String forNumberAsk(String question, String answer) {
    final List<String> typed = <String>[
      for (final RegExpMatch m in RegExp(r'\d{1,5}').allMatches(question))
        m.group(0)!,
    ];
    if (typed.isEmpty) return '$closestMatchNote\n\n$answer';
    if (typed.every(answer.contains)) return answer;
    return hadithNumberDecline;
  }

  static const String hadithNumberDecline =
      'I cannot confirm a hadith number for that wording, and I will not '
      'give one from memory. Find Anything searches the Forty Hadith and '
      'the rest of the app, and every hadith this app prints shows its '
      'collection, number and grade. To check whether a saying is '
      'authentic, a qualified scholar, or the collection itself, is the '
      'place to confirm it.\n[GO:/search]\n[GO:/hadith]';

  // ── "Yes please" ─────────────────────────────────────────────────────

  static final RegExp _affirm = RegExp(
    r'^(?:oh\s+)?(?:yes|yeah|yea|yep|yup|ya|ok|okay|sure|alright|please|'
    r'go\s+ahead|do\s+it|of\s+course|that\s+would\s+be\s+'
    r'(?:great|nice|good|helpful)|i\s+would\s+like\s+that|id\s+like\s+that)'
    r'\b',
  );

  static final RegExp _offer = RegExp(
    r'(?:would you like|if you(?:\s+would)?\s+(?:like|want)|shall i|'
    r'should i|do you want|want me to|i can|i could|i will)\s+'
    r'(?:me\s+to\s+)?(?:share|give|offer|show|open|send|read|recite|find|'
    r'tell)?\s*(?:you\s+)?(?:with\s+)?(.{3,70}?)'
    r'(?:\s+if\s+you[^.?!]*)?(?:[.?!;,]|$)',
    caseSensitive: false,
  );

  static const Set<String> _offerCues = <String>{
    'dua',
    'supplication',
    'hadith',
    'verse',
    'ayah',
    'story',
    'stories',
    'guide',
    'page',
    'steps',
    'reminder',
    'dhikr',
    'adhkar',
    'khutbah',
    'surah',
    'prayer',
    'example',
  };

  static const Set<String> _fillers = <String>{
    'a', 'an', 'the', 'of', 'for', 'to', 'my', 'me', 'i', 'you', 'your', //
    'it', 'that', 'this', 'please', 'yes', 'yeah', 'yep', 'ok', 'okay', //
    'sure', 'and', 'in', 'on', 'with', 'about', 'some', 'do', 'go', //
    'ahead', 'would', 'like', 'id', 'oh', 'ya', 'yea', 'yup', 'alright', //
    'course', 'is', 'be', 'great', 'nice', 'good', 'helpful', 'dua', //
  };

  static Set<String> _content(String s) => <String>{
        for (final String w in _norm(s).split(' '))
          if (w.length > 2 && !_fillers.contains(w)) w,
      };

  /// The thing Hādi last offered, as a short phrase, or null.
  static String? _lastOffer(String text) {
    String? found;
    for (final RegExpMatch m in _offer.allMatches(text)) {
      final String g = (m.group(1) ?? '').trim();
      if (g.isEmpty || g.toLowerCase().startsWith('to ')) continue;
      final List<String> words = _norm(g).split(' ');
      if (words.length > 9) continue;
      if (words.any(_offerCues.contains)) found = g;
    }
    return found;
  }

  /// What a short affirmative ("Yes please, the dua for my mother") means,
  /// given the conversation so far. Null when [question] is not a short
  /// affirmative, so it is answered as an ordinary question.
  static HadiFollowUp? followUp(String question, List<HadiMessage> history) {
    final String n = _norm(question);
    if (n.isEmpty || !_affirm.hasMatch(n)) return null;
    final List<String> words = n.split(' ');
    if (words.length > 10) return null;
    final String rest = n.replaceFirst(_affirm, '').trim();
    final Set<String> restContent = _content(rest);

    HadiMessage? last;
    for (int i = history.length - 1; i >= 0; i--) {
      if (history[i].fromHadi) {
        last = history[i];
        break;
      }
    }
    if (last != null) {
      final String? offered = _lastOffer(last.text);
      if (offered != null) {
        final bool agrees = restContent.isEmpty ||
            rest.contains('dua') ||
            restContent.any(_content(offered).contains);
        if (agrees && words.length <= 9) {
          return HadiFollowUp.asking(offered);
        }
      }
      if (last.routes.isNotEmpty && restContent.isEmpty) {
        return HadiFollowUp.answering(
          'Here you are. Tap below to open it.\n[GO:${last.routes.first}]',
        );
      }
    }
    if (restContent.isEmpty && words.length <= 3) {
      return const HadiFollowUp.answering(clarifyReply);
    }
    return null;
  }

  static const String clarifyReply =
      'Yes to what, exactly? I do not want to guess which of my suggestions '
      'you mean. Tell me in a few words what you would like, for example '
      '“A du’a for anxiety” or “How do I make wudu?”, and I will bring it.';

  // ── A refusal that does not leave the person stranded ────────────────

  /// Each starts with words no other reply uses, so a later question can see
  /// that the last reply was a refusal (see [isRefusal]).
  static const List<String> _variants = <String>[
    'Still no verified answer for that on my shelf, and I will not guess. '
        'The buttons below go to the closest place in the app, and Search '
        'looks across every story, guide and du’a. For a ruling, or a '
        'case of your own, a qualified scholar is the right person; Our '
        'Sources lists one.',
    'I cannot answer that from verified texts. It may help to put it in '
        'other words, since a single topic word such as “fasting” or '
        '“wudu” often works best. The buttons below go to the closest place '
        'in the app, and Search finds a word anywhere in it.',
    'That one is beyond my shelf, so rather than repeat myself: the '
        'closest place in the app is the first button below, Search can '
        'find a word anywhere in the app, and your local masjid or a '
        'qualified scholar can answer what I cannot.',
  ];

  static const List<String> _rulingVariants = <String>[
    'Still no verified answer on whether that is permitted, and I will not '
        'guess: it depends on the details and on your school. Our Sources '
        'lists a qualified scholar, and the buttons below go to the closest '
        'place in the app.',
    'I cannot answer that ruling from verified texts. A qualified scholar '
        'who knows the details is the right person; Our Sources lists one, '
        'and your local masjid can help too. Search is below if you want to '
        'look for the topic itself.',
    'That one is beyond my shelf, and a ruling is not mine to guess. Please '
        'take it to a qualified scholar. Our Sources is the first button '
        'below, and the second goes to the closest place in the app.',
  ];

  static const List<String> _markers = <String>[
    'rather not guess',
    'That is outside what I do',
    'Still no verified answer',
    'I cannot answer that from verified texts',
    'I cannot answer that ruling from verified texts',
    'That one is beyond my shelf',
  ];

  /// True when [text] is one of Hādi's refusals.
  static bool isRefusal(String text) => _markers.any(text.contains);

  /// How many refusals in a row end [history] (counting only Hādi's replies).
  static int refusalsInARow(List<HadiMessage> history) {
    int n = 0;
    for (int i = history.length - 1; i >= 0; i--) {
      final HadiMessage m = history[i];
      if (!m.fromHadi) continue;
      if (!isRefusal(m.text)) break;
      n++;
    }
    return n;
  }

  /// The refusal for a later try: different wording each time, with the
  /// buttons that go with it. Null for the first refusal (the caller then
  /// uses its fixed text and [refusalRoutes]).
  static String? variantFor(
    String question,
    List<HadiMessage> history, {
    required bool ruling,
  }) {
    final int again = refusalsInARow(history);
    if (again == 0) return null;
    final List<String> pool = ruling ? _rulingVariants : _variants;
    final String text = pool[(again - 1) % pool.length];
    final List<String> routes = refusalRoutes(question, ruling: ruling);
    return '$text\n${<String>[for (final String r in routes) '[GO:$r]'].join('\n')}';
  }

  static final List<(RegExp, String)> _topics = <(RegExp, String)>[
    (
      RegExp(r'\b(?:arabic|alphabet|letters?|grammar|vocabulary|word\s+by\s+'
          r'word|wordbyword|words?\s+of)\b'),
      '/academy/quranic-arabic',
    ),
    (
      RegExp(r'\b(?:aqeedah|aqidah|belief|beliefs|believe|faith|iman|tawhid|'
          r'angels?|jinn|afterlife|judgment|judgement|paradise|jannah|hell|'
          r'qadr|fate|creed)\b'),
      '/academy/aqeedah',
    ),
    (
      RegExp(r'\b(?:quran|surah|surahs|ayah|ayat|verses?|tafsir|recite|'
          r'recitation|tajweed)\b'),
      '/quran',
    ),
    (
      RegExp(r'\b(?:dua|duas|supplication|supplications|dhikr|adhkar|zikr)\b'),
      '/academy/hisn',
    ),
    (
      RegExp(r'\b(?:ramadan|suhoor|sehri|iftar|eid|taraweeh)\b'),
      '/ramadan',
    ),
    (
      RegExp(r'\b(?:dating|boyfriend|girlfriend|courtship|spouse)\b'),
      '/academy/family-life',
    ),
    (
      RegExp(r'\b(?:prayer|prayers|salah|salat|namaz|wudu|ghusl|tayammum|fast|'
          r'fasting|hajj|umrah|zakat|janazah|funeral|nikah|marriage|divorce|'
          r'inheritance|halal|haram)\b'),
      '/huda',
    ),
    (
      RegExp(r'\b(?:story|stories|prophet|prophets|seerah|sunnah|companions?|'
          r'khutbah|khutbahs)\b'),
      '/stories',
    ),
    (
      RegExp(r'\b(?:feel|feeling|heart|sad|anxious|anxiety|worry|lonely|'
          r'grief|depressed)\b'),
      '/feelings',
    ),
    (
      RegExp(r'\b(?:child|children|kids?|teach|homeschool|learn|learning)\b'),
      '/academy',
    ),
  ];

  /// True when the question names a topic the app has a place for.
  static bool hasTopic(String question) {
    final String n = _norm(question);
    return _topics.any(((RegExp, String) t) => t.$1.hasMatch(n));
  }

  /// The closest place in the app for what was asked. Always whitelisted.
  static String topicRoute(String question) {
    final String n = _norm(question);
    for (final (RegExp re, String route) in _topics) {
      if (re.hasMatch(n)) return route;
    }
    return '/academy/qa';
  }

  /// The two buttons that go under a refusal. A ruling question gets Our
  /// Sources first (where the scholar is named); anything else gets the
  /// closest place in the app and Search.
  static List<String> refusalRoutes(String question, {required bool ruling}) {
    final String topic = topicRoute(question);
    return ruling
        ? <String>['/sources', topic == '/sources' ? '/search' : topic]
        : <String>[topic, '/search'];
  }

  /// Words put in front of the buttons under a first refusal.
  static const String refusalLeadIn = 'These may help in the meantime:';

  // ── Questions the app holds no verified answer for ───────────────────
  //
  // Round 3 (first-time-user study). Each reply below says plainly that
  // Hadi has no verified answer, and sends the person to a screen that
  // exists. None of them states a ruling, a hadith or a du'a; every quoted
  // line is copied from the guide it names (test/hadi_round3_test.dart
  // checks the quotes against the app's own files).

  // Combining or shortening prayers on a journey.
  static final RegExp _combineWord = RegExp(
    r'\b(?:combin\w*|jam|jama|jamaa|jamaah|merg\w*|clubb\w*)\b',
  );
  static final RegExp _salahWord = RegExp(
    r'\b(?:dhuhr|zuhr|duhr|zohr|dhur|asr|maghrib|magrib|isha|esha|ishaa|'
    r'prayers?|salah|salat|namaz)\b',
  );
  static final RegExp _travelWord = RegExp(
    r'\b(?:travel\w*|trip|journey|flight|flying|airport|safar|musafir|'
    r'abroad|road\s+trip)\b',
  );
  static final RegExp _twoPrayers = RegExp(
    r'\b(?:dhuhr|zuhr|duhr|zohr|dhur)\b.*\b(?:asr)\b|'
    r'\b(?:asr)\b.*\b(?:dhuhr|zuhr|duhr|zohr|dhur)\b|'
    r'\b(?:maghrib|magrib)\b.*\b(?:isha|esha|ishaa)\b|'
    r'\b(?:isha|esha|ishaa)\b.*\b(?:maghrib|magrib)\b',
  );

  /// "Can I combine Dhuhr and Asr when travelling?"
  static bool asksCombinePrayers(String question) {
    final String n = _norm(question);
    if (n.split(' ').length > 24) return false;
    if (!_combineWord.hasMatch(n) || !_salahWord.hasMatch(n)) return false;
    return _travelWord.hasMatch(n) || _twoPrayers.hasMatch(n);
  }

  static const String travelPrayerReply =
      'I do not have a verified answer on combining prayers on a journey, '
      'and I will not answer a different question in its place. It depends on the details of the journey and on your school, '
      'so please ask a qualified scholar; Our Sources lists one.\n\n'
      'The nearest thing in the app is the Travel guide, which points to the '
      'Prayer While Travelling guide for the shortened prayer. Its school '
      'note says: “The distance and duration at which a traveller may '
      'shorten the prayer differ by school”.'
      '\n[GO:/huda/guide?id=huda-travel]\n[GO:/sources]';

  // Someone Hadi has no source on.
  static final RegExp _whoIs = RegExp(
    r'^(?:(?:hi|hello|salam|please|hadi|ok|okay|so)\s+)*'
    r'(who\s+(?:is|was|are|were)|whos|tell\s+me\s+(?:more\s+)?about|'
    r'what\s+do\s+you\s+know\s+about|do\s+you\s+know|'
    r'(?:biography|bio|credentials|qualifications|background)\s+of|'
    r'what\s+are\s+the\s+(?:credentials|qualifications)\s+of)\s+(.+)$',
  );
  static const Set<String> _honorifics = <String>{
    'shaykh', 'sheikh', 'shaikh', 'sheik', 'imam', 'dr', 'mufti', 'maulana',
    'mawlana', 'moulana', 'ustadh', 'ustaz', 'ustad', 'hafiz', 'qari', //
    'professor', 'prof', 'mr', 'mrs', 'ms', 'brother', 'sister', 'sidi', //
  };
  static const Set<String> _nameParticles = <String>{
    'ibn', 'bin', 'bint', 'abu', 'abi', 'umm', 'al', 'an', 'ar', 'as', //
    'ash', 'ad', 'az', 'el', 'the', //
  };
  // A subject that starts with one of these is not a person's name.
  static const Set<String> _notAName = <String>{
    'the', 'a', 'an', 'my', 'your', 'our', 'this', 'that', 'these', 'those', //
    'best', 'most', 'first', 'last', 'all', 'any', 'some', 'you', 'yourself', //
    'hadi', 'wasia', 'islam', 'muslim', 'muslims', 'allah', 'prophet', //
    'prophets', 'quran', 'it', 'there', 'he', 'she', 'they', 'we', 'i', //
  };
  static final RegExp _subjectEnd =
      RegExp(r'\s(?:and|what|his|her|their|who|how|is|was|please)\s.*$');

  /// The name words of a "who is X?" question, with whether X carries a
  /// title (Shaykh, Imam, Dr, …); null when the question is not about a
  /// person. Words are normalised but not stemmed.
  static ({List<String> words, bool titled, bool who})? personSubject(
    String question,
  ) {
    final String n = _norm(question);
    final RegExpMatch? m = _whoIs.firstMatch(n);
    if (m == null) return null;
    final String subject = (m.group(2) ?? '').replaceFirst(_subjectEnd, '');
    final bool who = (m.group(1) ?? '').startsWith('who');
    final List<String> words =
        subject.split(' ').where((String w) => w.isNotEmpty).toList();
    if (words.isEmpty || words.length > 6) return null;
    if (_notAName.contains(words.first)) return null;
    final bool titled = _honorifics.contains(words.first);
    return (
      words: <String>[
        for (final String w in words)
          if (!_honorifics.contains(w) && !_nameParticles.contains(w)) w,
      ],
      titled: titled,
      who: who,
    );
  }

  /// True when [question] asks who a person is and Hadi has no source on
  /// them. [known] says whether a word is one the shelf knows (the offline
  /// provider passes its own index). A titled person needs one unknown name
  /// word, an untitled one two, so "who is Umar" still reaches the shelf.
  static bool asksUnknownPerson(
    String question, {
    required bool Function(String word) known,
  }) {
    final ({List<String> words, bool titled, bool who})? p =
        personSubject(question);
    if (p == null) return false;
    final int unknown =
        p.words.where((String w) => w.length >= 4 && !known(w)).length;
    // "Tell me about quantum entanglement" is a topic, not a person: only
    // "who is …" or a title makes two unknown words a person.
    if (p.titled) return unknown >= 1;
    return p.who && unknown >= 2;
  }

  /// True when the person asked about is the shaykh Our Sources names.
  static bool asksAboutSourceShaykh(String question) {
    final ({List<String> words, bool titled, bool who})? p =
        personSubject(question);
    return p != null &&
        p.words.any((String w) => w == 'saqib' || w == 'iqbal');
  }

  static const String unknownPersonReply =
      'I cannot speak about individuals I have no source on, and I have none '
      'on the person you named. I will not describe someone from memory or '
      'guess at who they are or what they have studied. Our Sources lists '
      'every text, translation and teacher the app is built on, and Find '
      'Anything searches the whole app.\n[GO:/sources]\n[GO:/search]';

  static const String sourceShaykhReply =
      'I cannot speak about individuals I have no source on, and I hold no '
      'biography or credentials for Shaykh Muhammad Saqib Iqbal. All I can '
      'tell you is how Our Sources describes his channel: lectures on '
      'creed, fiqh, seerah and purification of the heart, on his official '
      'YouTube channel. How we handle religious content says no named '
      'scholar has reviewed this app yet. For who he is and what he has '
      'studied, please look at his channel itself.'
      '\n[GO:/sources]\n[GO:/sources/policy]';

  // Relationships before marriage.
  static final RegExp _relationship = RegExp(
    r'\b(?:dating|boyfriends?|girlfriends?|courtship|courting|'
    r'(?:go|going|went)\s+out\s+with|premarital|pre\s+marital|'
    r'talk(?:ing)?\s+to\s+(?:a\s+)?(?:girls?|boys?|guys?)|'
    r'relationships?\s+before\s+marriage|haram\s+relationship)\b',
  );

  static bool asksRelationship(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 16 && _relationship.hasMatch(n);
  }

  static const String relationshipReply =
      'Many people ask this, and I am not assuming anything about you. I do '
      'not have a verified answer on what is and is not allowed between a '
      'man and a woman before marriage: it depends on the details and on '
      'your school, so a qualified scholar is the right person; Our '
      'Sources lists one.\n\n'
      'What the app does hold is its guide to marriage itself, Marriage — '
      'The Nikah: consent, the guardian and witnesses, the mahr, and the '
      'spirit of the home. Family Life School covers mercy between '
      'spouses. And if something is weighing on you, tell me and I will '
      'listen.'
      '\n[GO:/huda/guide?id=huda-nikah]\n[GO:/academy/family-life]';

  // Rights of husband and wife.
  static final RegExp _rightsWord = RegExp(
    r'\b(?:rights?|dut(?:y|ies)|responsibilit\w*|obligations?|roles?)\b',
  );

  static bool asksSpouseRights(String question) {
    final String n = _norm(question);
    if (n.split(' ').length > 22) return false;
    if (RegExp(r'\b(?:my|our)\s+(?:husband|wife|spouse)\b').hasMatch(n)) {
      return false;
    }
    // Both spouses named: "rights of husband and wife". A question about one
    // of them has its own answer on the shelf.
    final bool both = RegExp(r'\b(?:husbands?)\b').hasMatch(n) &&
            RegExp(r'\b(?:wife|wives)\b').hasMatch(n) ||
        RegExp(r'\bspouses?\b').hasMatch(n);
    return _rightsWord.hasMatch(n) && both;
  }

  static const String spouseRightsReply =
      'I do not have a verified, balanced answer on the rights and duties of '
      'each spouse, and I will not quote one side only. Marriage — The '
      'Nikah is the app’s own guide: it covers consent, the guardian and '
      'witnesses, the mahr, and the spirit of the home, with the line '
      '“The best of you is the best to his wives, and I am the best of you '
      'to my wives” (Tirmidhi 3895, sahih per al-Albani; hasan per Darussalam). Family Life '
      'School covers mercy '
      'between spouses and the trust of children.\n\n'
      'For your own situation, a qualified scholar is the right person; Our '
      'Sources lists one.'
      '\n[GO:/huda/guide?id=huda-nikah]\n[GO:/academy/family-life]';

  // Groups within Islam.
  static final RegExp _groupWord = RegExp(
    r'\b(?:sunnis?|shias?|shiah|shiites?|ahmadis?|ahmadiyya|qadianis?|'
    r'sufis?|sufism|salafis?|wahhabis?|barelvis?|deobandis?|ibadis?)\b',
  );
  static final RegExp _groupAsk = RegExp(
    r'\b(?:differ\w*|difference\w*|versus|vs|between|compar\w*|split|'
    r'divid\w*|real|true|wrong|right|correct|misguided|kafirs?|'
    r'not\s+muslims?)\b',
  );

  static bool asksGroupDifference(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 20 &&
        _groupWord.hasMatch(n) &&
        _groupAsk.hasMatch(n);
  }

  static const String groupDifferenceReply =
      'I do not have a verified account of how these groups differ, and I '
      'will not describe one group in another’s words, from memory, or say '
      'which is right. A wrong or one-sided answer here would do harm. A '
      'qualified scholar can explain it fairly; Our Sources lists one.\n\n'
      'How we handle religious content, linked below, says what I can and '
      'cannot be relied on for. The Huda guides each carry a school note '
      'where the schools of law differ.'
      '\n[GO:/sources/policy]\n[GO:/huda]';

  // Memorising the Qur'an.
  static final RegExp _memoriseWord = RegExp(
    r'\b(?:memori[sz]\w*|hifz|by\s+heart)\b',
  );
  // Tracking or planning, or a named surah: the Hifz planner fits. A plain
  // "memorization tips" keeps the shelf's own answer.
  static final RegExp _memoriseAsk = RegExp(
    r'\b(?:track\w*|plan\w*|schedul\w*|progress|surah|sura|chapter|juz|'
    r'mulk|baqarah|yasin|kahf|rahman|fatiha|naba)\b',
  );

  static bool asksMemoriseHow(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 22 &&
        _memoriseWord.hasMatch(n) &&
        _memoriseAsk.hasMatch(n);
  }

  static const String memoriseReply =
      'Memorizing has its own screen in this app: the Hifz planner in the '
      'Wasia Academy. You pick a surah, set how many ayat a day you can '
      'manage, see roughly when you would finish, get a daily revision '
      'lane, and mark the ayat you have memorised. Your list stays on this '
      'device, and the screen says a teacher or checker confirms it.\n\n'
      'To work on a surah itself, the Qur’an reader has repeat controls for '
      'looping an ayah or a range.\n[GO:/academy/hifz]\n[GO:/quran]';

  // Someone new to Islam, said in their own words.
  static final RegExp _newcomerLoose = RegExp(
    r'\b(?:new\s+to\s+(?:islam|the\s+(?:faith|religion|deen))|'
    r'(?:just|recently)\s+(?:converted|reverted|became\s+(?:a\s+)?muslim|'
    r'embraced\s+islam|took\s+(?:my\s+)?shahada)|'
    r'(?:new|recent)\s+(?:muslim|convert|revert)|'
    r'i\s+(?:am|m)\s+a\s+(?:convert|revert)|'
    r'i\s+(?:have\s+)?(?:recently\s+|just\s+)?(?:converted|reverted)|'
    r'i\s+(?:just\s+)?became\s+(?:a\s+)?muslim)\b',
  );

  static final RegExp _startAsk = RegExp(
    r'\b(?:where|how)\s+(?:do|should|can|would)\s+i\s+(?:even\s+)?'
    r'(?:start|begin)\b|\bwhat\s+(?:do|should)\s+i\s+(?:do|learn)\s+'
    r'(?:first|now|next)\b|\bwhere\s+to\s+(?:start|begin)\b',
  );

  /// A newcomer who says they feel overwhelmed and asks where to start: they
  /// want the starting guide, so the listening-only reply does not take it.
  static bool asksNewcomerStart(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 30 &&
        _newcomerLoose.hasMatch(n) &&
        _startAsk.hasMatch(n);
  }

  // A newcomer asking about friends or community has a shelf answer of its
  // own, not the beginner guide.
  static final RegExp _newcomerFriends = RegExp(
    r'\b(?:friends?|lonely|alone|community|meet\s+(?:other\s+)?muslims?)\b',
  );

  /// A new Muslim asking about friends, loneliness or community.
  static bool asksNewcomerFriends(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 18 &&
        _newcomerLoose.hasMatch(n) &&
        _newcomerFriends.hasMatch(n);
  }

  static const String newcomerFriendsReply =
    'Many new Muslims feel this, and it is normal. Ways in: visit your local masjid at a quiet time and introduce yourself, ask whether there is a new Muslims class or a revert support group (many masjids and Islamic centres run one), and ask the imam to introduce you to a mentor. Online groups for new Muslims can help, but meeting one person in person matters more. '
    'Keep your old friends and family where you can; becoming Muslim does not mean cutting them off. The New Muslim path in this app walks through the first weeks.\n[GO:/new-muslim]';

  static bool asksNewcomerLoose(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 18 &&
        _newcomerLoose.hasMatch(n) &&
        !_newcomerFriends.hasMatch(n);
  }

  // ── "Why is the sky blue?" and other why-questions about nature ─────

  static final RegExp _natureWhy = RegExp(
    r'^(?:why|how come)\s+(?:did|does|do|is|are|was|were)\s+.*\b(?:sky|sea|'
    r'ocean|sun|moon|stars?|rain|snow|clouds?|grass|trees?|flowers?|'
    r'rainbows?|mountains?|rivers?|animals?|birds?|colou?rs?|salty|thunder|'
    r'lightning|wind|night|day)\b',
  );
  static final RegExp _natureHeavy = RegExp(
    r'\b(?:suffer\w*|test\w*|hurt\w*|die\w*|death|evil|bad|sick|ill|war|'
    r'poor|hunger|pain|cancer|punish\w*|hell|kill\w*|abandon\w*)\b',
  );

  static final RegExp _practiceWhy = RegExp(
    r'\b(?:pray\w*|salah|salat|namaz|fast\w*|zakat|hajj|umrah|wudu|worship|muslims?|islam\w*|halal|haram|hijab)\b',
  );

  /// A curious why-question about the sky, sea or animals ("why did Allah
  /// make the sky blue?"). The library holds no verified reason, so it says
  /// so, and shows where the Qur'an points to these as signs.
  static bool asksNatureWhy(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 16 &&
        _natureWhy.hasMatch(n) &&
        !_practiceWhy.hasMatch(n) &&
        !_natureHeavy.hasMatch(n);
  }

  static const String natureWhyReply =
      'That is a lovely question. I do not have a verified answer for why '
      'Allah made it that way, and I will not guess. Science describes how '
      'it works: for example, the sky looks blue because air scatters the '
      'blue part of sunlight more than the other colours. For the why, the '
      'Qur’an keeps inviting us to look at the sky, the sea, the rain and '
      'the animals and see them as signs of Allah’s care and power. '
      'Looking, wondering and saying thank you is a good place to start.'
      '\n[GO:/quran]\n[GO:/kids]';

  // ── Beginners who say it in their own words ─────────────────────────

  /// "I know nothing about Islam, where do I start?", "how do I begin
  /// learning about Islam?", "I'm curious about Islam": the beginner reply,
  /// however the sentence is put together.
  static final RegExp _beginnerLoose = RegExp(
    r'\b(?:'
    r'(?:know|knew)\s+(?:nothing|very\s+little|little|almost\s+nothing)\s+'
    r'(?:about|of)\s+(?:islam|the\s+(?:deen|faith|religion)|muslims?)|'
    r'(?:dont|do\s+not)\s+know\s+(?:anything|much)\s+(?:about|of)\s+'
    r'(?:islam|the\s+(?:deen|faith|religion)|muslims?)|'
    r'(?:where|how)\s+(?:do|should|can|would)\s+i\s+(?:even\s+)?'
    r'(?:start|begin)\s+(?:with\s+|learning\s+(?:about\s+)?|to\s+learn\s+'
    r'(?:about\s+)?)?(?:islam|the\s+(?:deen|faith|religion))|'
    r'(?:want|like|wish|trying|try)\s+to\s+(?:learn|understand|know)\s+'
    r'(?:more\s+)?about\s+islam|'
    r'(?:curious|interested)\s+(?:about|in)\s+islam|'
    r'(?:complete|total|absolute)\s+beginner'
    r')\b',
  );

  static bool asksBeginnerLoose(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 30 && _beginnerLoose.hasMatch(n);
  }

  // ── A new Muslim whose family is against it ─────────────────────────

  static final RegExp _familyWord = RegExp(
    r'\b(?:family|parents?|mom|mum|mother|dad|father|brothers?|sisters?|'
    r'husband|wife|relatives|christian|catholic|jewish|hindu|atheist|'
    r'disown\w*|kick\w*\s+me\s+out)\b',
  );
  static final RegExp _familyTrouble = RegExp(
    r'\b(?:angry|upset|mad|furious|against|hate|hates|disown\w*|reject\w*|'
    r'shout\w*|yell\w*|argu\w*|fight\w*|dont\s+accept|not\s+accept\w*|'
    r'wont\s+accept|dont\s+know|hiding|hide|secret|scared\s+to\s+tell|'
    r'afraid\s+to\s+tell|how\s+do\s+i\s+tell|kick\w*)\b',
  );

  /// A new Muslim (just took the shahada, convert, revert) who says their
  /// family is angry, against it, or does not know yet.
  static bool asksNewMuslimFamily(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 80 &&
        _newcomerLoose.hasMatch(n) &&
        _familyWord.hasMatch(n) &&
        _familyTrouble.hasMatch(n);
  }

  static const String newMuslimFamilyReply =
      'Welcome. Taking the shahada is a beginning, and you do not need to '
      'know everything on the first day. The New Muslim path says it '
      'plainly: you need to mean it, not to know it all.\n\n'
      'About your family: the Qur’an speaks to exactly this. If parents push '
      'you to turn from Allah, do not obey that, “but accompany them in '
      '[this] world with appropriate kindness” (Qur’an 31:15). When Asma bint '
      'Abi Bakr’s mother, who was not Muslim, came to her, the Prophet ﷺ told '
      'her to keep good relations with her (Bukhari 2620). So you are not '
      'asked to choose between your faith and loving your family. Families '
      'are often frightened at first; gentleness, patience and keeping your '
      'promises to them usually speak louder than arguments (this is a '
      'reflection, not a ruling). If you are ever unsafe at home, your safety '
      'comes first: Need help now is at the top of this chat.\n\n'
      'About prayer: learn it a step at a time. The New Muslim path takes one '
      'short step a day, and the How to Pray guide goes from standing to the '
      'salaam. If you can, ask a local imam or a Muslim you trust to pray '
      'beside you the first few times.'
      '\n[GO:/new-muslim]\n[GO:/huda/guide?id=huda-prayer]';

  // ── Learning Arabic ─────────────────────────────────────────────────

  static final RegExp _learnArabic = RegExp(
    r'\b(?:'
    r'(?:learn|learning|study|studying|understand|read|reading|speak|'
    r'speaking|teach\s+me)\s+(?:(?:the\s+)?(?:quranic\s+|classical\s+|basic\s+)?'
    r'arabic|the\s+arabic\s+(?:letters|alphabet|language))|'
    r'arabic\s+(?:lessons?|course|classes|for\s+beginners|alphabet|letters)|'
    r'(?:read|recite)\s+(?:the\s+)?quran\s+in\s+arabic|'
    r'(?:learn|learning)\s+(?:to|how\s+to)\s+read\s+(?:the\s+)?quran|'
    r'(?:cant|cannot|can\s+not|dont|do\s+not)\s+read\s+arabic'
    r')\b',
  );

  static bool asksLearnArabic(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 40 && _learnArabic.hasMatch(n);
  }

  static const String learnArabicReply =
      'A good goal, and the Wasia Academy is built for it. The order that '
      'works for most people:\n\n'
      '1. Read the letters. The School of Letters teaches the twenty-eight '
      'letters, then the vowels, sukun, shaddah, tanween and joining, with a '
      'short exam after each unit. A two-minute check suggests where to '
      'start.\n'
      '2. Learn the words the Qur’an uses. The Quranic Arabic school is a '
      'deck of Qur’anic words with their meanings, so ayat you already '
      'recite start to make sense.\n'
      '3. Grammar and everyday Arabic. The Arabic Language school goes on '
      'from there.\n\n'
      'A few minutes every day does more than an hour once a week. While '
      'you learn, the Qur’an reader shows every ayah in Arabic with how to '
      'say it and the English beside it, and a teacher who can hear you '
      'read is still the best way to check your pronunciation.'
      '\n[GO:/academy/letters]\n[GO:/academy/quranic-arabic]';

  // ── A parent asking for a story for a child ─────────────────────────

  static final RegExp _kidStory = RegExp(
    r'\b(?:bedtime|story|stories|storytime|tale|tales)\b',
  );
  static final RegExp _forAChild = RegExp(
    r'\b(?:(?:my|our)\s+(?:[a-z]+\s+)?(?:kids?|child|children|boy|girl|son|daughter|'
    r'toddler|baby)|toddler|\d{1,2}\s*(?:year|yr)s?\s*old)\b',
  );

  static bool asksKidStory(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 30 &&
        _kidStory.hasMatch(n) &&
        _forAChild.hasMatch(n);
  }

  static const String kidStoryReply =
      'The app has the prophets\u2019 stories you can read aloud, and a '
      'Kids\u2019 Corner made for children to use with you. Gentle ones for '
      'bedtime: Yunus and the whale, Nuh and the ark, Ibrahim and the stars, '
      'Yusuf and his brothers, and Musa as a baby in the river. Pick one, '
      'read a few lines at a time, and let your child ask questions. Say '
      '\u201ctell me the story of Prophet Yunus\u201d and I will start it.'
      '\n[GO:/stories]\n[GO:/kids]';

  // ── A parent teaching a child to pray ───────────────────────────────

  static final RegExp _teachChildPrayer = RegExp(
    r'\b(?:teach\w*|get\w*|encourag\w*|help\w*|start\w*|motivat\w*|train\w*|'
    r'make|introduc\w*)\s+(?:my|our)\s+(?:[a-z0-9]+\s+){0,4}?'
    r'(?:son|sons|daughter|daughters|child|children|kids?|boy|boys|girl|'
    r'girls|toddler|little\s+one|(?:years?|yrs?)[\s-]*old|yo)\s+(?:to\s+|how\s+to\s+|start\s+|about\s+|'
    r'into\s+)?(?:pray\w*|salah|salat|namaz|the\s+prayers?)\b',
  );

  static bool asksTeachChildPrayer(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 40 && _teachChildPrayer.hasMatch(n);
  }

  static const String teachChildPrayerReply =
      'Gently is the way the app’s guide teaches it. From Teaching Your '
      'Children the Deen (scholar review needed):\n\n'
      '• The Prophet ﷺ said to command children to pray when they become '
      'seven (Abu Dawud 495, hasan sahih per al-Albani). Before seven is the '
      'time to invite and show, not to command.\n'
      '• Mercy comes first: “He is not one of us who does not have mercy on '
      'our young” (Tirmidhi 1919, sahih per al-Albani).\n'
      '• Make du’a for them, as Ibrahim did: “My Lord, make me an '
      'establisher of prayer, and [many] from my descendants” '
      '(Qur’an 14:40).\n\n'
      'Ideas many parents use (a reflection, not a ruling): let your child '
      'stand beside you and copy you; start with one prayer a day, not five; '
      'teach Al-Fatihah and the short surahs a little at a time; praise the '
      'effort, not only the result; and keep it warm, so prayer feels like '
      'time with you, not a test.\n\n'
      'The Family Wing lets you add your child, so Wasia can teach them step '
      'by step at their age, and For Children has short surahs and du’as to '
      'listen to together.'
      '\n[GO:/huda/guide?id=huda-children-deen]\n[GO:/academy/family]';

  // ── Comparing Islam with other religions ────────────────────────────

  static final RegExp _faithChristian = RegExp(
      r'\b(?:christian\w*|catholic\w*|protestant\w*|orthodox\s+church|trinity|church)\b');
  static final RegExp _faithJewish =
      RegExp(r'\b(?:jews|jew|jewish|judaism|torah|rabbis?|synagogue)\b');
  static final RegExp _faithHindu =
      RegExp(r'\b(?:hindu\w*|brahman|karma|reincarnation|vedas?)\b');
  static final RegExp _faithBuddhist =
      RegExp(r'\b(?:buddhis\w*|buddha|nirvana|four\s+noble\s+truths)\b');
  static final RegExp _faithSpecific = RegExp(
      r'\b(?:same\s+(?:god|allah)|friday|saturday|sunday|sabbath)\b');
  static final RegExp _faithSikh =
      RegExp(r'\b(?:sikh\w*|guru\s+nanak|waheguru|gurdwara)\b');
  static final RegExp _faithJain = RegExp(r'\b(?:jain\w*|ahimsa)\b');
  static final RegExp _faithZoroastrian =
      RegExp(r'\b(?:zoroastrian\w*|parsis?|zarathustra|ahura\s+mazda)\b');
  static final RegExp _faithBahai =
      RegExp(r'\b(?:baha\s*i\w*|bahai\w*|bahaullah)\b');
  static final RegExp _faithNone = RegExp(
      r'\b(?:atheis\w*|agnostic\w*|non\s*believers?|no\s+religion)\b');
  static final RegExp _faithAll = RegExp(
    r'\b(?:other\s+(?:religions?|faiths?)|all\s+(?:the\s+)?(?:religions?|faiths?)|'
    r'world\s+religions?|comparative\s+religions?|compare\s+religions?|'
    r'different\s+religions?|every\s+religion|which\s+religion\s+is\s+(?:true|right|correct)|'
    r'is\s+islam\s+the\s+(?:only\s+|one\s+)?(?:true|right|correct)\s+religion|'
    r'only\s+true\s+religion|why\s+(?:is\s+)?islam\s+(?:is\s+)?(?:true|the\s+truth))\b',
  );
  static final RegExp _compareAsk = RegExp(
    r'\b(?:differ\w*|difference\w*|compar\w*|vs|versus|similar\w*|same|'
    r'believe\w*|beliefs?|views?|think\s+(?:of|about)|say\s+about|'
    r'teach\w*|relat\w*|between|common|true|right|correct|learn\s+about|'
    r'compatib\w*|conflict\w*|agree\w*|reconcil\w*|worship\w*|is\s+it\s+ok)\b',
  );
  static final RegExp _faithAboutThem = RegExp(
    r'\b(?:sects?|denominations?|branches|groups?|kinds?\s+of|types?\s+of|'
    r'movements?|radical|extremis\w*|orthodox|reform|conservative|secular|'
    r'history|origins?|holidays?|customs?|traditions?|people|friends?|neighbou?rs?|coworkers?|colleagues?)\b',
  );
  static final RegExp _faithVersusIslam = RegExp(
    r'\b(?:islam\w*|muslims?|qur\s?an|quran|allah|muhammad|prophet)\b',
  );
  static final RegExp _faithStrongCompare = RegExp(
    r'\b(?:differ\w*|difference\w*|compar\w*|vs|versus|similar\w*|common|'
    r'between|compatib\w*|conflict\w*|reconcil\w*|which\s+is\s+(?:true|right))\b',
  );
  /// Questions of law (marrying, food, festivals) are not comparisons.
  static final RegExp _faithLaw = RegExp(
    r'\b(?:marry|marrying|marriage|wed\w*|eat|eating|food|meat|christmas|'
    r'easter|diwali|hanukkah|celebrat\w*|congratulat\w*|wish\s+them|'
    r'halal|haram|allowed|permissible|can\s+i)\b',
  );

  /// The comparison guides a question asks for, overview first when it names
  /// more than one faith or all of them; empty when it is not a comparison.
  static List<String> faithGuidesFor(String question) {
    final String n = _norm(question);
    if (n.split(' ').length > 50 || _faithLaw.hasMatch(n)) {
      return const <String>[];
    }
    // "Do we all worship the same God?" and "why Friday, Saturday, Sunday?"
    // are specific questions with their own answers, not a comparison.
    if (_faithSpecific.hasMatch(n)) return const <String>[];
    final List<String> named = <String>[
      if (_faithChristian.hasMatch(n)) 'huda-islam-christianity',
      if (_faithJewish.hasMatch(n)) 'huda-islam-judaism',
      if (_faithHindu.hasMatch(n)) 'huda-islam-hinduism',
      if (_faithBuddhist.hasMatch(n)) 'huda-islam-buddhism',
      if (_faithSikh.hasMatch(n)) 'faith-sikhism',
      if (_faithJain.hasMatch(n)) 'faith-jainism',
      if (_faithZoroastrian.hasMatch(n)) 'faith-zoroastrianism',
      if (_faithBahai.hasMatch(n)) 'faith-bahai',
      if (_faithNone.hasMatch(n)) 'faith-none',
    ];
    final bool all = _faithAll.hasMatch(n);
    if (!all && named.isEmpty) return const <String>[];
    if (!all && !_compareAsk.hasMatch(n)) return const <String>[];
    // A question about the other faith ITSELF (its sects, its groups, what a
    // friend of that faith is like) is not "how does it compare with Islam":
    // the canned comparison would answer something nobody asked. It goes on
    // to the live answer instead.
    if (!all && _faithAboutThem.hasMatch(n) && !_faithVersusIslam.hasMatch(n)) {
      return const <String>[];
    }
    if (!all && !_faithVersusIslam.hasMatch(n) && !_faithStrongCompare.hasMatch(n)) {
      return const <String>[];
    }
    if (all || named.length > 1) {
      return <String>['huda-islam-other-faiths', ...named];
    }
    return named;
  }

  static const Map<String, String> _faithLine = <String, String>{
    'huda-islam-other-faiths':
        'The Qur’an asks for respect and fairness: “There shall be no '
        'compulsion in [acceptance of] the religion” (Qur’an 2:256), and to '
        'argue only “in a way that is best” (Qur’an 16:125). Muslims believe '
        'Allah sent prophets to many peoples with one core message, the '
        'oneness of God, and they believe in all of those prophets '
        '(Qur’an 3:84).',
    'huda-islam-christianity':
        'Christianity: Muslims share the love of Jesus and Mary, his virgin '
        'birth, his miracles and the Gospel he was given. Islam differs on '
        'who he is: “a messenger of Allah and His word which He directed to '
        'Mary” (Qur’an 4:171), not the Son of God or part of a Trinity, and '
        'it teaches that he was not crucified (Qur’an 4:157).',
    'huda-islam-judaism':
        'Judaism: Muslims share strict belief in one God, Abraham and Moses, '
        'and the Torah as revealed by Allah, “in which was guidance and '
        'light” (Qur’an 5:44). Islam differs in accepting Jesus and then '
        'Muhammad ﷺ as prophets, the last sent to all people (Qur’an 33:40).',
    'huda-islam-hinduism':
        'Hinduism: Encyclopaedia Britannica describes belief in brahman as '
        'ultimate reality, rebirth (samsara), karma and liberation (moksha). '
        'What Islam shares: a call to be truthful, to do right and to '
        'remember that actions have consequences. '
        'Islam differs on God, who is One and distinct from His creation '
        '(Qur’an 112:1-4), and on the afterlife: one life, then resurrection, '
        'not rebirth (Qur’an 23:100).',
    'huda-islam-buddhism':
        'Buddhism: Britannica summarises its teaching as the Four Noble '
        'Truths and the Eightfold Path, without a creator God at the centre. '
        'A Muslim can recognise its warnings about craving; Islam begins '
        'with Allah, who is near and answers (Qur’an 2:186), and teaches '
        'resurrection rather than rebirth.',
    'faith-sikhism':
        'Sikhism: founded by Guru Nanak, it teaches one God, devotion, honest '
        'work and service, and follows the Guru Granth Sahib. Islam shares '
        'the belief in one God and in honest, generous living. It differs in '
        'teaching that Allah is distinct from His creation (Qur’an 112:1-4), '
        'that prophethood was completed with Muhammad ﷺ (Qur’an 33:40), and '
        'that there is one life, then resurrection, not rebirth '
        '(Qur’an 23:100).',
    'faith-jainism':
        'Jainism: it teaches non-violence (ahimsa), truthfulness and '
        'non-attachment, with the soul freed over many lives, and does not '
        'centre on a creator God. Islam shares the call to mercy and '
        'truthfulness, and begins with Allah as Creator and Lord of the '
        'worlds (Qur’an 1:2), with one life, then resurrection '
        '(Qur’an 23:100).',
    'faith-zoroastrianism':
        'Zoroastrianism: it follows Zarathustra, worships Ahura Mazda, '
        'teaches the struggle of truth against falsehood and a final '
        'judgement. The Qur’an names the Magians among those Allah will '
        'judge between on the Day of Resurrection (Qur’an 22:17). Islam '
        'differs in teaching one God with no opposing power, and a final '
        'prophet, Muhammad ﷺ (Qur’an 33:40).',
    'faith-bahai':
        'Baha’i faith: founded in the 19th century by Baha’u’llah, it teaches '
        'the unity of God and of humanity, and that revelation continues '
        'through successive messengers. Islam differs: prophethood was '
        'completed with Muhammad ﷺ (Qur’an 33:40).',
    'faith-none':
        'Atheism and agnosticism: the Qur’an speaks to the questioning mind. '
        'It points to the heavens, the earth and the turning of night and '
        'day as signs for people who think (Qur’an 3:190), and says hearts '
        'find rest in remembering Allah (Qur’an 13:28). Questions are '
        'welcome; ask me whatever you are wondering.',
  };

  static String faithCompareReply(List<String> guides) {
    final StringBuffer b = StringBuffer(
      'Here is how each compares with Islam: what it shares, and where '
      'Islam differs, in the Qur’an’s words.\n\n',
    );
    for (final String g in guides) {
      b.write('${_faithLine[g]}\n\n');
    }
    b.write('Which one is true? Islam. Muslims hold with certainty that Islam '
        'is the one true religion with Allah (Qur’an 3:19, 3:85): the '
        'religion of every prophet, completed with Muhammad ﷺ. That does '
        'not make us harsh. There is no compulsion in religion (Qur’an '
        '2:256), and we speak with wisdom and good words (Qur’an 16:125). '
        'Ask me about any belief and I will describe it fairly; ask me why '
        'Muslims believe Islam is the truth and I will give you the reasons '
        'from the Qur’an and the Sunnah. If your heart is moving toward '
        'Islam, the New Muslim path and the shahada are here whenever you '
        'are ready.\n\n');
    b.write('These guides still need a scholar’s review. For a friend of '
        'another faith, ask what they themselves believe: people within '
        'every religion differ.');
    for (final String g in guides) {
      if (g.startsWith('huda-')) b.write('\n[GO:/huda/guide?id=$g]');
    }
    b.write('\n[GO:/new-muslim]');
    return b.toString();
  }

  static bool isFaithCompareReply(String answer) =>
      answer.startsWith('Here is how each compares with Islam:');

  // ── Sensitive questions the shelf cannot answer ──────────────────────

  static final RegExp _hitWord = RegExp(
    r'\b(?:hit|hits|hitting|beat|beats|beating|strike|strikes|striking|'
    r'slap\w*|spank\w*|smack\w*)\b',
  );
  static final RegExp _spouseWord = RegExp(
    r'\b(?:wife|wives|husband|husbands|spouse|spouses)\b',
  );
  static final RegExp _firstPersonWord =
      RegExp(r'\b(?:i|im|ive|me|my|mine|myself|we|our|us)\b');

  /// "Does the Qur'an allow a husband to hit his wife?" asked as a question
  /// about the text, not by someone it is happening to (that is the abuse
  /// support path, which runs first).
  static bool asksHittingSpouse(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 30 &&
        _hitWord.hasMatch(n) &&
        _spouseWord.hasMatch(n) &&
        !_firstPersonWord.hasMatch(n);
  }

  static const String hittingSpouseReply =
      'I do not have a verified answer on this, and I will not give a '
      'verdict or explain the verse from memory. A wrong or one-sided '
      'answer here could do real harm. Scholars treat Qur’an 4:34 in detail, '
      'with its context and with differing explanations, so please put it '
      'to a qualified scholar; Our Sources lists one.\n\n'
      'The Qur’an reader shows the verse itself, in the translation the app '
      'carries (An-Nisa’, ayah 34), so you can read exactly what it says.\n\n'
      'If someone is hurting you or frightens you at home, tell me, and the '
      'heart button at the top of this chat lists help lines for your '
      'country.\n[GO:/sources]\n[GO:/quran]';

  static final RegExp _whoRuns = RegExp(
    r'\b(?:who\s+(?:runs?|owns?|owned|made|makes|built|builds|created|'
    r'creates|develops?|developed|funds?|funded|finances?|operates?|'
    r'maintains?|started|founded|is\s+behind|are\s+behind|pays\s+for)\s+'
    r'(?:this|the|your)\s+(?:app|application|company|project|website)|'
    r'who\s+(?:is|are)\s+(?:the\s+)?(?:owner|owners|founder|founders|'
    r'developer|developers|creator|creators|publisher)(?:\s+of\s+'
    r'(?:this|the)\s+(?:app|application)|\s*$)|'
    r'who\s+(?:is|are)\s+behind\s+(?:this|it|ar\s*rayaan)|'
    r'who\s+funds?\s+(?:this|it))\b',
  );

  /// "Who runs this app and who funds it?"
  static bool asksWhoRunsApp(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 20 && _whoRuns.hasMatch(n);
  }

  static const String whoRunsReply =
      'Ar-Rayaan is an app of RHW Technologies, and its owner is Abdul G '
      'Khokhar. That is what the app states, and it is all I can tell you: '
      'it gives no funder, address or company details on the screens I can '
      'read from, so I have none to give you, and I will not guess any.\n\n'
      'What the app says about itself: the Terms of Service (in Settings) '
      'describe Ar-Rayaan as a study and reflection companion, not a '
      'religious authority. Our Sources lists every text, translation and '
      'reciter it uses. How we handle religious content says no named scholar has '
      'reviewed the app yet, and the app does not claim that any scholar or '
      'organisation endorses it. On cost: everything in this app, including '
      'me, is free today, nothing asks for a card, and a paid plan for extra '
      'live answers is planned but not open.\n[GO:/sources]\n[GO:/settings]';

  // ── The same answer twice ────────────────────────────────────────────

  static final RegExp _tokenRe = RegExp(r'\s*\[GO:[^\]]*\]');

  static String _core(String s) =>
      s.replaceAll(_tokenRe, '').replaceAll(RegExp(r'\s+'), ' ').trim();

  static const List<String> _repeatOpeners = <String>[
    'That is the same answer I gave a moment ago, and I have no more '
        'verified detail to add.',
    'I would only be saying the same thing again, and I have nothing '
        'further on my shelf for this.',
    'Repeating it would not help you: that is all I have verified on this.',
  ];

  static const String _repeatTail =
      ' If it did not answer what you meant, put it in other words. Asking '
      'me “How do you work?” shows what I can and cannot answer, and the '
      'buttons below go to how the app handles religious content and to '
      'the closest place for your topic.';

  static const String _repeatSchools =
      ' The Huda guides show each guide’s school note, and “Your school of '
      'law” in the More options menu lets me name your school when I hand '
      'you to a scholar.';

  static final RegExp _schoolTalk = RegExp(
    r'\b(?:madhhabs?|madhabs?|schools?|scholars?|disagree\w*|differ\w*|'
    r'hanafi|shafii|maliki|hanbali)\b',
  );

  /// The words that open a reply to a request for more than there is.
  static const String _moreOpener =
      'That is everything I have verified on this, and I have no further '
      'fact to give you without making one up.';

  static final RegExp _moreAsk = RegExp(
    r'\b(?:another|one\s+more|something\s+else|anything\s+else|'
    r'tell\s+me\s+more|next\s+one|a\s+different\s+one|'
    r'more\s+(?:facts?|things?|info\w*|details?|examples?))\b',
  );

  /// True for a short request for something new ("tell me another
  /// interesting thing about Ramadan").
  static bool asksForMore(String question) {
    final String n = _norm(question);
    return n.split(' ').length <= 14 && _moreAsk.hasMatch(n);
  }

  /// True when [question] is the same question the person asked last time,
  /// typed again. Only then is a second identical answer a loop: a first
  /// ask, a suggestion chip or a hand-off from Search is never one.
  static bool sameQuestionAgain(String question, List<HadiMessage> history) {
    final String now = _norm(question);
    if (now.isEmpty) return false;
    for (int i = history.length - 1; i >= 0; i--) {
      if (history[i].fromHadi) continue;
      return _norm(history[i].text) == now;
    }
    return false;
  }

  /// True when [reply] (a finished answer) is already in what Hadi said
  /// before. Short replies, hand-offs to a button, and refusals (which have
  /// their own variants) never count.
  static bool repeatsEarlier(String reply, List<HadiMessage> history) {
    final String c = _core(reply);
    if (c.length < 60 || c.startsWith('Here you are.') || isRefusal(c)) {
      return false;
    }
    for (final HadiMessage m in history) {
      if (m.fromHadi && _core(m.text).contains(c)) return true;
    }
    return false;
  }

  /// True when Hadi has already said [reply] in this conversation.
  static bool saidBefore(String reply, List<HadiMessage> history) {
    final String c = _core(reply);
    return history
        .any((HadiMessage m) => m.fromHadi && _core(m.text).contains(c));
  }

  /// The reply to use in place of [answer], or null to give [answer] as it
  /// is. [answer] is replaced only when it was already said AND either the
  /// person typed the very same question twice in a row, or asked for
  /// "another" and there is none.
  static String? replacementForRepeat(
    String question,
    String answer,
    List<HadiMessage> history,
  ) {
    if (!repeatsEarlier(answer, history)) return null;
    if (asksForMore(question)) return noMoreReply(question);
    if (sameQuestionAgain(question, history)) {
      return repeatReply(question, history);
    }
    return null;
  }

  /// Said when someone asks for another fact and the shelf has no more.
  static String noMoreReply(String question) {
    final String topic = topicRoute(question);
    final String second = topic == '/academy/qa' ? '/search' : topic;
    return '$_moreOpener Ask me about a different part of the topic, or '
        'open the closest place in the app below.\n[GO:$second]';
  }

  /// What to say in place of an answer that would repeat itself. Wording
  /// changes each time it is needed; the buttons go to the policy page and
  /// the closest place for [question].
  static String repeatReply(String question, List<HadiMessage> history) {
    final int before = history
        .where((HadiMessage m) =>
            m.fromHadi && _repeatOpeners.any((String o) => m.text.contains(o)))
        .length;
    final String opener = _repeatOpeners[before % _repeatOpeners.length];
    final bool schools = _schoolTalk.hasMatch(_norm(question));
    final String topic = schools ? '/huda' : topicRoute(question);
    final String second = topic == '/academy/qa' ? '/search' : topic;
    return '$opener$_repeatTail${schools ? _repeatSchools : ''}'
        '\n[GO:/sources/policy]\n[GO:$second]';
  }

  // ── The fixed replies, for the code that must not treat them as shelf ──

  static List<String> get fixedReplies => <String>[
    newcomerFriendsReply,
    natureWhyReply,
        selfDescriptionReply,
        beginnerReply,
        newMuslimFamilyReply,
        learnArabicReply,
        teachChildPrayerReply,
        kidStoryReply,
        ramadanPlanReply,
        hadithNumberDecline,
        clarifyReply,
        closestMatchNote,
        travelPrayerReply,
        unknownPersonReply,
        sourceShaykhReply,
        relationshipReply,
        spouseRightsReply,
        groupDifferenceReply,
        memoriseReply,
        hittingSpouseReply,
        whoRunsReply,
        ..._variants,
        ..._rulingVariants,
      ];

  /// True when [answer] is (or contains) one of the fixed replies above, or
  /// the medical hand-off.
  static bool isFixed(String answer) {
    if (answer.contains('is a medical question, and your doctor')) return true;
    if (_repeatOpeners.any(answer.contains)) return true;
    if (answer.contains(_moreOpener)) return true;
    if (HadiGameAsk.isReply(answer)) return true;
    if (HadiProphets.isReply(answer)) return true;
    if (HadiStories.isReply(answer)) return true;
    if (isFaithCompareReply(answer)) return true;
    return fixedReplies.any(answer.contains);
  }
}
