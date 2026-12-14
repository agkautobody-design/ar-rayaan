/// Offline Wasia — the Academy's own curated knowledge, always available,
/// no key, no network. Wasia never borrows Hādi's shelf: children ask about
/// letters, lessons, and exams, so her brain is the curriculum itself —
/// the 28 letters (from letters_data.dart), the 4 units and their exams
/// (from letters_curriculum.json), and the parent FAQ. She teaches, praises
/// effort, ends with a tiny question — and when something is beyond her
/// shelf she says so honestly and points to Hādi or a human teacher.
library;

import '../../hadi/application/hadi_provider.dart';

class OfflineWasiaProvider implements HadiProvider {
  const OfflineWasiaProvider();

  static const String decline =
      'That is beyond what I can teach from my lesson shelf, and I would '
      'rather not guess. Hādi in the app answers questions about worship '
      'and daily life, or you can ask a teacher you trust.';

  static final RegExp _wordChar = RegExp(r'[\p{L}\p{N}]', unicode: true);

  /// Lower-cases, turns every non-letter/digit into a space and squeezes
  /// spaces, so keywords match WHOLE WORDS: the old substring test fired
  /// "ba" inside "about" and "ta" inside "start".
  static String normalise(String input) {
    final StringBuffer b = StringBuffer(' ');
    bool lastSpace = true;
    for (final int r in input.toLowerCase().runes) {
      final String ch = String.fromCharCode(r);
      final bool word = _wordChar.hasMatch(ch);
      if (word) {
        b.write(ch);
        lastSpace = false;
      } else if (!lastSpace) {
        b.write(' ');
        lastSpace = true;
      }
    }
    if (!lastSpace) b.write(' ');
    return b.toString();
  }

  /// True when [keyword] occurs in [normalisedQuestion] as whole word(s).
  static bool matches(String normalisedQuestion, String keyword) {
    final String k = normalise(keyword).trim();
    if (k.isEmpty) return false;
    return normalisedQuestion.contains(' $k ');
  }

  /// Letter names that are also ordinary English words or fragments
  /// ("is it a sin", "ain't", "I have seen", "a nun", "the shin"). A bare
  /// one of these answers with the letter only when the question gives a
  /// letter cue (see [hasLetterCue]); "letter sin" always works.
  static const Set<String> _ambiguousLetterNames = <String>{
    'ba', 'ta', 'ra', 'fa', 'ya', 'ha', 'sin', 'seen', 'ain', 'jim', 'nun',
    'shin', 'dal', 'lam', 'noon', 'haa', 'faa', 'raa', 'yaa',
  };

  /// Phrasings a child uses to ask about one thing by name: "tell me about
  /// ba", "what is ta", "how do I say sin". Enough to treat a guarded letter
  /// name as a letter ("is it a sin to be late" matches none of these).
  static final RegExp _askingAboutRe = RegExp(
    r' (?:tell me about|teach me|show me|explain|what is|what s|whats|'
    r'who is|how do (?:i|you) (?:say|read|write|pronounce|spell)|'
    r'how to (?:say|read|write|pronounce)) (?:the )?'
    r'(?:ba|baa|ta|taa|tha|thaa|jim|jeem|sin|seen|noon|nun|ra|zay|dal|dhal|'
    r'ha|kha|ain|ayn|ghain|ghayn|fa|qaf|kaf|lam|mim|meem|waw|ya|yaa|alif|'
    r'alef|sad|saad|dad|daad|ta|za|zaa|hamza|hamzah)(?: letter)?\s*$',
  );

  /// Words that say the question is about the alphabet.
  static const List<String> _letterCues = <String>[
    'letter', 'letters', 'harf', 'huruf', 'alphabet', 'arabic', 'pronounce',
    'pronunciation', 'makhraj', 'lesson', 'unit', 'sound', 'sounds',
  ];

  /// True when [normalisedQuestion] is plainly about letters: it uses a cue
  /// word, or it is just one or two words (a child typing a letter's name).
  static bool hasLetterCue(String normalisedQuestion) {
    final String t = normalisedQuestion.trim();
    if (t.isEmpty) return false;
    if (t.split(' ').length <= 2) return true;
    for (final String c in _letterCues) {
      if (normalisedQuestion.contains(' $c ')) return true;
    }
    return _askingAboutRe.hasMatch(normalisedQuestion);
  }

  /// How each of the 28 letters is dotted, in alphabet (lesson) order.
  static const List<String> _dotsOf = <String>[
    'no dots', 'one dot below', 'two dots above', 'three dots above',
    'one dot below', 'no dots', 'one dot above', 'no dots', 'one dot above',
    'no dots', 'one dot above', 'no dots', 'three dots above', 'no dots',
    'one dot above', 'no dots', 'one dot above', 'no dots', 'one dot above',
    'one dot above', 'two dots above', 'no dots', 'no dots', 'no dots',
    'one dot above', 'no dots', 'no dots', 'two dots below',
  ];
  static final RegExp _thisLetterRe =
      RegExp(r' (?:this|that|the|current) (?:one|letter) ');
  // "what letter comes after this one", "which is the next letter".
  static final RegExp _afterRe = RegExp(
    r' (?:what|which) (?:letter |one )?(?:comes|come|is|follows|goes) '
    r'(?:right |just )?(?:after|next) | (?:the )?(?:next|following) '
    r'letter | letter (?:after|following) ',
  );
  static final RegExp _sameAsRe = RegExp(
    r'^ ?(?:is|are|does|do) (?:this|that|it) (?:the )?(?:same|like|different)'
    r'(?: letter)? (?:as|to|from|with) ',
  );

  static final RegExp _compareRe = RegExp(
    r' (?:apart|difference|different|differ|between|compare|versus|vs|'
    r'same as|confuse|confused with|mix up|mixed up) ',
  );

  /// How many different letters [normalisedQuestion] names, guarded names
  /// included.
  static int namedLetterCount(String normalisedQuestion) {
    int n = 0;
    for (final _Entry e in _knowledge) {
      if (!e.answer.contains(_letterMarker)) continue;
      for (final String k in e.keywords) {
        if (matches(normalisedQuestion, k)) {
          n++;
          break;
        }
      }
    }
    return n;
  }

  /// A keyword that is a bare ambiguous letter name ("sin", "the sin").
  static bool isGuardedKeyword(String keyword) {
    final List<String> tokens = normalise(keyword).trim().split(' ');
    if (tokens.contains('letter')) return false;
    return _ambiguousLetterNames.contains(tokens.last);
  }

  /// For a child who says they are scared, sad, worried or unsafe. No
  /// advice, no scripture from memory: a kind word and a trusted adult,
  /// today.
  static const String trustedAdult =
      'Thank you for telling me. When something feels scary, sad or wrong, '
      'the best thing is to tell a grown-up you trust today: a parent if it '
      'feels safe, a teacher, a school counsellor, or a child helpline. You '
      'choose who. You are not in trouble for feeling this way, and you are '
      'not alone. When you feel ready, I am here for your letters.';

  /// For a child who is nervous about a test or exam. Not a safety matter: a
  /// kind word, one calming idea, and a grown-up if the worry is very big.
  static const String examNerves =
      'Lots of children feel nervous before a test, and it does not mean you '
      'are not clever. Try one slow breath: in for four, out for four. Then '
      'do a little practice, and rest. If the worry feels very big, or it '
      'keeps you awake, tell a grown-up you trust. You can practise your '
      'letters here whenever you like.';

  static final RegExp _examWord =
      RegExp(r' (?:exam|exams|test|tests|quiz|quizzes) ');

  /// For a child asking about a sad family member.
  static const String familyFeelings =
      'It sounds like you care about them very much. The kindest thing is to '
      'ask them gently if they are all right, or to tell a grown-up you '
      'trust (a teacher or a school counsellor, for example) that you are '
      'worried. You can also make du’a for them. I am here '
      'when you want to go back to your letters.';

  /// For a child asking where people go after death.
  static const String bigQuestion =
      'That is a big question, and a good one. Allah is the One who judges, '
      'and He is fair and merciful. A grown-up you trust, like a teacher, can talk '
      'about it with you much better than I can, so please ask them. I am '
      'here for your letters whenever you like.';

  /// For a child who asks what Wasia is. A straight answer.
  static const String whoAmI =
      'I am Wasia, a computer program in the Ar-Rayaan app. I am not a '
      'person. I help you learn your letters, your lessons and the duas '
      'from the Academy. For anything I cannot answer, ask your parents or a '
      'teacher you trust.';

  /// A greeting back.
  static const String greeting =
      'Wa alaikum as-salam! I am Wasia. Would you like to learn a letter '
      'today?';

  /// Thanks and goodbye.
  static const String thanks =
      'You are welcome! Well done for asking. Shall we learn one more '
      'letter?';
  static const String goodbye =
      'Fi amanillah, see you soon! Remember to tell a grown-up what you '
      'learned today.';

  static final RegExp _scared = RegExp(
    r' (?:i am|im|i feel|i m|i was) (?:so |very |really )?'
    r'(?:scared|afraid|frightened|terrified|worried|unsafe|sad|upset|'
    r'lonely|crying|hurt|nervous|anxious|alone) |'
    r' (?:someone|somebody|he|she|they) (?:hurt|hurts|hit|hits|scares?|'
    r'touch(?:ed|es)?) me | i (?:am|m) being (?:bullied|hurt)| '
    r'(?:i |im |i m )?(?:feel )?(?:scared|afraid|unsafe) ',
  );
  /// For a child who feels slow or behind, or wants to quit. A kind word and
  /// one small step: no comparing, no scolding, no lecture.
  static const String keepGoing =
      'Feeling that way is hard, and it does not mean you are not clever. '
      'Everyone learns at their own speed, and nobody here is racing you. '
      'One letter today is real progress. Rest if you need to, and come back '
      'to the next lesson when you are ready. If the feeling stays, tell a '
      'grown-up you trust.';

  static final RegExp _discouraged = RegExp(
    r' (?:i am|im|i m|i feel|i think i am|i think im) '
    r'(?:so |very |really |too )?(?:stupid|dumb|slow|useless|behind|'
    r'bad at this|hopeless) | everyone (?:is|are) (?:so |much )?'
    r'(?:faster|better|smarter|ahead|quicker)(?: than me)? | '
    r'(?:i )?(?:cant|can t|cannot|will never|never will) '
    r'(?:do|learn|get|understand) (?:this|it|arabic|letters|them) | '
    r'i (?:want to|wanna|will) (?:quit|give up|stop) | i give up | '
    r'i hate (?:this|arabic|letters|learning) ',
  );
  /// For a child who says they do not like Arabic or the lessons. Not the
  /// same as feeling slow: no pressure, one small option.
  static const String notFun =
      'That is okay. Learning something new is not always fun, and you do '
      'not have to like every minute of it. We can go very slowly: one short '
      'letter, then a rest. If it still feels like too much, tell a grown-up '
      'you trust, and they can help make it easier.';

  /// "Is Arabic hard?" A short honest answer, not the shelf decline.
  static const String isItHard =
      'Arabic is new, so it can feel tricky at first, and that is normal. '
      'The alphabet is only 28 letters, and here you meet one at a time, '
      'with a gentle question after each. Most children find it gets easier '
      'every day. Shall we try the next letter together?';

  static final RegExp _hardQ = RegExp(
    r' (?:is|was|will) (?:arabic|it|this|reading arabic|learning arabic|'
    r'the alphabet|the arabic alphabet) (?:going to be |gonna be )?'
    r'(?:hard|difficult|tough|tricky|scary) | '
    r'(?:is|are) (?:the )?(?:letters|lessons) (?:hard|difficult|tough) ',
  );
  static final RegExp _dislike = RegExp(
    r' i (?:dont|do not|don t|didnt|did not|didn t) '
    r'(?:like|want to learn|want to do|want to read|enjoy) '
    r'(?:this|that|it|arabic|letters|lessons?|learning|school|studying) ',
  );
  /// A child who feels unloved, friendless or wants to run away: the same
  /// kind reply and trusted adult as other worries, not a shelf decline.
  static final RegExp _lonelyKid = RegExp(
    r' (?:nobody|no one|noone|nobody ever) (?:loves|likes|cares about|'
    r'wants|listens to|plays with) me | everyone hates me | '
    r'i (?:have|ve got|got) no (?:friends|one) | i hate myself | '
    r'i wish i (?:was|were) never born | '
    r'(?:i )?(?:want|wanna|going|gonna) to run away | '
    r'i (?:want|wanna) to disappear | i have nobody ',
  );
  static final RegExp _familySad = RegExp(
    r' (?:my )?(?:mom|mum|mother|dad|father|parents?|grandma|grandpa|'
    r'brother|sister|teacher)(?: and (?:my )?(?:mom|mum|mother|dad|father))? '
    r'(?:is |was |are |keeps? |keep )?(?:always |really |so )?(?:sad|crying|'
    r'sick|angry|upset|shouting|fighting)| why (?:is|are) my '
    r'(?:mom|mum|mother|dad|father|parents?) (?:sad|crying|angry|upset)',
  );
  static final RegExp _bigQ = RegExp(
    r' where do (?:bad|dead) people go | what happens (?:when|if) '
    r'(?:we|you|i|people) die | do (?:bad|dead) people go to ',
  );
  static final RegExp _identity = RegExp(
    r' are you (?:an? )?(?:ai|a i|robot|real|human|person|computer|bot|'
    r'machine|alive|a teacher|chatgpt) | who are you | what are you | '
    r'what is your name | whats your name | who made you | '
    r'are you a (?:boy|girl|man|woman|lady|male|female) | '
    r'is this a real person ',
  );

  static final RegExp _hello = RegExp(
    r'^ (?:hi|hello|hey|hiya|salam|salaam|assalamu alaikum|'
    r'assalamualaikum|assalam o alaikum|as salamu alaykum|'
    r'as salamu alaikum|peace be upon you|good morning|good evening|'
    r'good afternoon)(?: wasia| teacher| there)? $',
  );
  static final RegExp _thanks = RegExp(
    r'^ (?:thank you|thanks|thank u|jazakallah|jazak allah|'
    r'jazakallahu khairan|jazakallah khair|shukran|ok thanks|thanks wasia|'
    r'thank you wasia)(?: so much| very much)? $',
  );
  static final RegExp _bye = RegExp(
    r'^ (?:bye|goodbye|good bye|see you|see you later|ma salama|'
    r'fi amanillah|allah hafiz|khuda hafiz)(?: wasia)? $',
  );

  /// The kind, fixed replies that come before the shelf: feelings, safety,
  /// identity, hello and goodbye. Null when none applies.
  static String? care(String normalisedQuestion) {
    final String q = normalisedQuestion;
    if (_examWord.hasMatch(q) && _scared.hasMatch(q)) return examNerves;
    if (_scared.hasMatch(q)) return trustedAdult;
    if (_lonelyKid.hasMatch(q)) return trustedAdult;
    if (_discouraged.hasMatch(q)) return keepGoing;
    if (_dislike.hasMatch(q)) return notFun;
    if (_hardQ.hasMatch(q)) return isItHard;
    if (_familySad.hasMatch(q)) return familyFeelings;
    if (_bigQ.hasMatch(q)) return bigQuestion;
    if (_identity.hasMatch(q)) return whoAmI;
    if (_hello.hasMatch(q)) return greeting;
    if (_thanks.hasMatch(q)) return thanks;
    if (_bye.hasMatch(q)) return goodbye;
    return null;
  }

  @override
  Future<String> ask(String question, List<HadiMessage> history,
      {int? hereLesson}) async {
    final String q = normalise(question);
    final String? kind = care(q);
    if (kind != null) return kind;
    bool cue = hasLetterCue(q);
    // "how do I tell ba ta and tha apart" has no cue word, and ba / ta are
    // ordinary-looking words, but two letter names plus a comparing word is
    // plainly about letters.
    if (!cue && _compareRe.hasMatch(q) && namedLetterCount(q) >= 2) cue = true;
    int bestScore = 0;
    String bestAnswer = decline;
    // Letters the question names, with where each is named, so "how do I
    // tell ba ta and tha apart" is answered for all three, in the order
    // asked, and not only for the longest name.
    final List<MapEntry<int, _Entry>> named = <MapEntry<int, _Entry>>[];
    final Map<_Entry, String> longest = <_Entry, String>{};
    for (final _Entry e in _knowledge) {
      int score = 0;
      int at = -1;
      String kw = '';
      for (final String k in e.keywords) {
        if (!cue && isGuardedKeyword(k)) continue;
        if (matches(q, k)) {
          score += k.trim().length;
          final String nk = normalise(k).trim();
          final int pos = q.indexOf(' $nk ');
          if (at < 0 || pos < at) at = pos;
          if (nk.length > kw.length) kw = nk;
        }
      }
      if (score > 0 && e.answer.contains(_letterMarker)) {
        named.add(MapEntry<int, _Entry>(at, e));
        longest[e] = kw;
      }
      if (score > bestScore) {
        bestScore = score;
        bestAnswer = e.answer;
      }
    }
    // "ta heavy" names Taa (deep) only, not Taa as well: drop a letter whose matched
    // name is just part of another letter's longer matched name.
    final List<MapEntry<int, _Entry>> all =
        List<MapEntry<int, _Entry>>.of(named);
    named.removeWhere((MapEntry<int, _Entry> a) => all.any(
        (MapEntry<int, _Entry> b) =>
            !identical(a.value, b.value) &&
            longest[b.value]!.length > longest[a.value]!.length &&
            longest[b.value]!.contains(longest[a.value]!)));
    if (named.length >= 2) return compareLetters(named);
    // "is this the same as sheen": one letter named against the one on the
    // page. Say plainly that each letter is its own, then describe it.
    if (named.length == 1 && _sameAsRe.hasMatch(q)) {
      final _Entry only = named.first.value;
      return 'Each letter is its own letter: ${_nameOf(only)} has its own '
          'sound and its own shape. ${only.answer}';
    }
    if (named.isEmpty && _howManyRe.hasMatch(q)) {
      return 'The Arabic alphabet has ${_letters.length} letters. The '
          'letters school teaches them one a day, in four units of seven, '
          'then the vowels and joining. Shall we start with '
          '${_nameOf(_letters.first)}?';
    }
    // "how many dots does this one have": the child means the letter on the
    // page. Answer about it, without the pointer back to the letters school.
    if (named.isEmpty &&
        hereLesson != null &&
        (_thisLetterRe.hasMatch(q) || _afterRe.hasMatch(q))) {
      final List<_Entry> ls = _letters;
      if (hereLesson >= 1 && hereLesson <= ls.length) {
        final _Entry here = ls[hereLesson - 1];
        // "what comes after / before this one": the neighbour of the letter
        // on the page, not the letter itself.
        final bool wantAfter = _afterRe.hasMatch(q);
        final bool wantBefore = !wantAfter && _beforeRe.hasMatch(q);
        if (wantAfter || wantBefore) {
          final int at = hereLesson - 1 + (wantAfter ? 1 : -1);
          if (at < 0) {
            return '${_nameOf(here)} is the very first letter, so there is '
                'none before it. Shall we meet the next one?';
          }
          if (at >= ls.length) {
            return '${_nameOf(here)} is the last letter of the alphabet, so '
                'there is none after it. Well done for coming this far!';
          }
          final _Entry n = ls[at];
          final String nb = _bare(n.answer);
          final int ncut = nb.indexOf(' Open the Letters school');
          final String nbody = ncut > 0 ? nb.substring(0, ncut) : nb;
          return wantAfter
              ? 'After ${_nameOf(here)} comes ${_nameOf(n)}. $nbody'
              : 'Before ${_nameOf(here)} comes ${_nameOf(n)}. $nbody';
        }
        final String a = here.answer;
        final int cut = a.indexOf(' Open the Letters school');
        final String body = cut > 0 ? a.substring(0, cut) : a;
        if (q.contains(' dot ') || q.contains(' dots ')) {
          return '${_nameOf(here)} has ${_dotsOf[hereLesson - 1]}. $body';
        }
        return body;
      }
    }
    // No letter was named: this may be a follow-up ("say it again", "next",
    // "I do not understand") about the letter just taught.
    if (bestScore == 0) {
      final String? talk =
          conversationReply(q, history, hereLesson: hereLesson);
      if (talk != null) return talk;
    }
    // A direct question about a letter is answered, not turned into a quiz.
    return _bare(bestAnswer);
  }

  /// One answer for two to four letters named together: each letter's own
  /// description, in the order the child named them, then one way forward.
  static String compareLetters(List<MapEntry<int, _Entry>> named) {
    final List<MapEntry<int, _Entry>> list =
        List<MapEntry<int, _Entry>>.of(named)
          ..sort((MapEntry<int, _Entry> a, MapEntry<int, _Entry> b) =>
              a.key.compareTo(b.key));
    final List<String> parts = <String>[];
    final List<String> names = <String>[];
    for (final MapEntry<int, _Entry> m in list.take(4)) {
      final String a = m.value.answer;
      final int cut = a.indexOf(' Open the Letters school');
      parts.add(cut > 0 ? a.substring(0, cut) : a);
      names.add(_nameOf(m.value));
    }
    return '${parts.join('\n\n')}\n\nTo tell them apart, say each name '
        'slowly and look at where the dots are. Open the $_letterMarker and '
        'start the lesson for ${names.join(', ')}: you will see each letter '
        'and answer a gentle question.';
  }

  // ── Keeping a conversation ──────────────────────────────────────────

  static const String _letterMarker = 'Letters school in the Academy';

  static final RegExp _confusedRe = RegExp(
    r' (?:(?:i )?(?:dont|do not|don t|cant|can t|cannot) '
    r'(?:understand|get it|get this|get that|do it|know)|confused|'
    r'too hard|so hard|its hard|it s hard|im lost|i m lost|stuck|'
    r'i dont get|what does that mean|what do you mean) ',
  );
  static final RegExp _againRe = RegExp(
    r' (?:again|repeat|one more time|once more|say it|say that|'
    r'how do i say it|how to say it|how do you say it|how do you say that|'
    r'what does it sound like|how does it sound|sounds like|pronounce it) ',
  );
  static final RegExp _nextRe = RegExp(
    r' (?:next|next one|next letter|what comes next|what is next|whats next|'
    r'what s next|and then|after that|go on|continue|keep going) ',
  );
  static final RegExp _teachRe = RegExp(
    r' (?:teach me|lets learn|let s learn|lets start|let s start|start|'
    r'learn something|what can you teach|what can i learn|'
    r'what should i learn|i want to learn|i wanna learn|lets go|let s go) ',
  );
  static final RegExp _playRe = RegExp(
    r' (?:play|playing) (?:a |some |the |one )?(?:game|games) | '
    r'play with me | (?:tell|tells) me (?:a )?(?:joke|story) | '
    r'something fun | (?:do|have) something fun | i am bored | im bored ',
  );
  static const String playful =
      'I am a computer program, so I cannot play or tell jokes, but we can '
      'make a letter fun! Say its name out loud, trace it in the air with '
      'your finger, then hunt for it on a sign or a book at home. Shall we '
      'try the next letter?';
  static final RegExp _howAreYouRe = RegExp(
    r' (?:how are you|how r u|how are u|how do you feel|are you ok|'
    r'are you okay) ',
  );
  static final RegExp _firstRe =
      RegExp(r' (?:first letter|the first one|very first) ');
  static final RegExp _howManyRe = RegExp(r' how many letters ');
  static final RegExp _beforeRe = RegExp(
    r' (?:what|which) (?:letter |one )?(?:comes|came|is|was) before | '
    r'(?:the )?(?:one|letter) before | previous letter | letter before ',
  );
  static final RegExp _rememberRe = RegExp(
    r' (?:how (?:do|can|should) i|help me|tips (?:to|for)|ways to|'
    r'what is the best way to) (?:remember|memorise|memorize|learn|'
    r'not forget|practise|practice) ',
  );
  static final RegExp _complimentRe = RegExp(
    r' (?:you are|youre|you re|ur) (?:so |very |really )?(?:the )?'
    r'(?:best|great|nice|kind|smart|clever|amazing|good|helpful|awesome) | '
    r'i love you | i like you | i like learning ',
  );
  static final RegExp _lastRe = RegExp(r' (?:last|final|very last) letter ');
  static final RegExp _twoHRe = RegExp(
    r' (?:two|2) (?:kinds|types|ways|different) (?:of )?(?:h|ha|haa)\b|'
    r' why (?:are there|do we have|is there) (?:two|2) (?:h|ha|haa)\b|'
    r' (?:two|2) (?:h|ha|haa) letters ',
  );
  static final RegExp _boatRe = RegExp(r' (?:boat|ship|canoe|bowl) ');
  static final RegExp _praiseRe = RegExp(
    r' (?:i got (?:it|them) (?:right|correct)|i did it|i passed|'
    r'i finished|i know (?:it|them) now|i am (?:so )?proud|i learned|'
    r'i learnt|i understand now) ',
  );
  static final RegExp _skipOnlyRe = RegExp(
    r' (?:can i|may i|do i have to|i want to|let me) skip '
    r'(?:this|the|a|it|ahead)?(?: lesson| letter| one| part)? ?(?:ahead )?$',
  );
  static final RegExp _skipRe = RegExp(
    r' (?:can i|may i|do i have to|i want to|let me) (?:skip|stop|quit|leave|'
    r'go back|take a break) ',
  );
  static final RegExp _dotsRe = RegExp(
    r' (one|1|two|2|three|3|1|no) dots? ',
  );

  /// Which letters carry [n] dots in a position, for "which letter has ...".
  static String? dotsReply(String q) {
    if (!(q.contains(' dot ') || q.contains(' dots '))) return null;
    final Match? m = _dotsRe.firstMatch(q);
    if (m == null) return null;
    final String n = m.group(1)!;
    final bool below = RegExp(r' (?:below|under|beneath|bottom|underneath) ')
        .hasMatch(q);
    final bool above =
        RegExp(r' (?:above|top|over|on top|up) ').hasMatch(q);
    String? names;
    if ((n == 'one' || n == '1') && below && !above) {
      names = 'Baa (ب) and Jeem (ج) have one dot below';
    } else if ((n == 'two' || n == '2') && below && !above) {
      names = 'Yaa (ي) has two dots below';
    } else if ((n == 'two' || n == '2') && above && !below) {
      names = 'Taa (ت) and Qaaf (ق) have two dots on top';
    } else if ((n == 'three' || n == '3') && above && !below) {
      names = 'Thaa (ث) and Sheen (ش) have three dots on top';
    } else if ((n == 'one' || n == '1') && above && !below) {
      names = 'Khaa (خ), Dhaal (ذ), Zay (ز), Ghayn (غ), Faa (ف) and Noon (ن) are '
          'some of the letters with one dot on top';
    }
    if (names == null) return null;
    return '$names. To see them, open the $_letterMarker and look at each '
        'letter slowly. Which one would you like to hear about?';
  }
  static final RegExp _moreRe =
      RegExp(r' (?:tell me more|more|something else|anything else|what else) ');

  static List<_Entry> get _letters => <_Entry>[
        for (final _Entry e in _knowledge)
          if (e.answer.contains(_letterMarker)) e,
      ];

  static const String _tailQuestion =
      ' Which letter did you learn just before this one?';
  static String _bare(String a) => a.replaceAll(_tailQuestion, '');

  /// The letter's name, cut before its Arabic glyph in brackets: "Haa (deep)"
  /// keeps its own bracket.
  static String _nameOf(_Entry e) =>
      e.answer.split(RegExp(r' \((?=[\u0600-\u06FF])')).first;

  /// The letter Wasia taught last in [history], or null.
  static _Entry? _lastLetter(List<HadiMessage> history) {
    final List<_Entry> letters = _letters;
    for (int i = history.length - 1; i >= 0; i--) {
      final HadiMessage m = history[i];
      if (!m.fromHadi) continue;
      for (final _Entry e in letters) {
        // Compare without the closing question, which direct answers drop.
        if (m.text.contains(_bare(e.answer))) return e;
      }
    }
    return null;
  }

  /// A kind, simple reply to a short follow-up that names no letter, using
  /// the letter taught last. Null when [q] (already [normalise]d) is none of
  /// these, so the caller falls back to the lesson-shelf decline.
  static String? conversationReply(String q, List<HadiMessage> history,
      {int? hereLesson}) {
    final List<_Entry> letters = _letters;
    if (letters.isEmpty) return null;
    // With nothing taught yet in this conversation, "say it again" in a
    // lesson means the letter on the page.
    final _Entry? last = _lastLetter(history) ??
        ((hereLesson != null && hereLesson >= 1 && hereLesson <= letters.length)
            ? letters[hereLesson - 1]
            : null);
    final int words = q.trim().split(' ').length;
    final _Entry first = letters.first;

    if (_playRe.hasMatch(q)) return playful;
    final String? dots = dotsReply(q);
    if (dots != null) return dots;
    if (_boatRe.hasMatch(q)) {
      return 'Baa (ب) looks like a little boat, with one dot beneath it. Open '
          'the $_letterMarker and start the lesson for Baa to see it. Shall we '
          'look at it together?';
    }
    if (_twoHRe.hasMatch(q)) {
      return 'Arabic has two different letters for the sound of h. Haa (deep) (ح) is '
          'made deep in the middle of the throat, a strong breath. Haa (light) (ه) is '
          'made at the bottom of the throat, a light easy breath. They look '
          'different too. Say each name slowly. Which one would you like to '
          'hear about?';
    }
    if (_beforeRe.hasMatch(q)) {
      if (last == null) {
        return 'Which letter do you mean? Type its name, for example Alif '
            'or Baa, and I will tell you the one before it.';
      }
      final int at = letters.indexOf(last);
      if (at <= 0) {
        return '${_nameOf(last)} is the very first letter, so there is none '
            'before it. Shall we meet the next one?';
      }
      final _Entry prev = letters[at - 1];
      // The letter's own answer ends by asking which letter came before it,
      // which is the very thing just answered: drop that line.
      final String body = prev.answer
          .replaceAll(' Which letter did you learn just before this one?', '');
      return 'The letter before ${_nameOf(last)} is ${_nameOf(prev)}. $body';
    }
    if (_rememberRe.hasMatch(q)) {
      return 'Here is a gentle way: learn one letter a day, say its name '
          'out loud, trace it in the air with your finger, then look for it '
          'on a sign or a book at home. Come back to old letters for a '
          'minute each day. Small and often beats long and rare. Which '
          'letter shall we practise now?';
    }
    if (_complimentRe.hasMatch(q)) {
      return 'That is very kind of you, thank you! I am a computer program, '
          'but I am glad learning with you feels good. You are doing well. '
          'Shall we try the next letter?';
    }
    if (_lastRe.hasMatch(q)) {
      final _Entry l = letters.last;
      return 'The last letter is ${_nameOf(l)}. ${l.answer}';
    }
    if (_praiseRe.hasMatch(q)) {
      return 'Ma sha Allah, well done! Every letter you learn is a small '
          'step you can be proud of. Shall we try the next letter together?';
    }
    if (_skipOnlyRe.hasMatch(q)) {
      return 'You can move on with Next whenever you like, but each letter '
          'helps with the next one, so I would stay with this one a little '
          'longer: say its name slowly, then try the question. If it is '
          'hard today, we can go one small step at a time, and your '
          'lessons will be here when you come back.';
    }
    if (_skipRe.hasMatch(q)) {
      return 'You can take a break whenever you need one. Small steps are '
          'best: just one short look at the next part, then rest. Your '
          'lessons will be here when you come back. Would you like to try '
          'one small step now?';
    }
    if (_howAreYouRe.hasMatch(q)) {
      return 'Alhamdulillah, thank you for asking! I am a computer program, '
          'so I do not have feelings like you do, but I am happy to be '
          'learning with you. Would you like to learn a letter today?';
    }
    if (_confusedRe.hasMatch(q)) {
      final _Entry e = last ?? first;
      return 'That is okay. Nobody learns a new letter all at once, and '
          'saying you do not understand is a brave thing to do. Let us go '
          'slowly, one small thing at a time. Here it is again. ${_bare(e.answer)}';
    }
    if (_againRe.hasMatch(q)) {
      if (last == null) {
        return 'Which letter would you like me to say? Type its name, for '
            'example Alif or Baa.';
      }
      return 'Of course! ${_bare(last.answer)}';
    }
    if (_nextRe.hasMatch(q) || _teachRe.hasMatch(q)) {
      if (last == null) {
        return 'Let us start at the very beginning. ${first.answer}';
      }
      final int at = letters.indexOf(last);
      if (at + 1 >= letters.length) {
        return 'That was the last of the ${letters.length} letters. Well '
            'done! You can practise any of them again: just type its name.';
      }
      final _Entry next = letters[at + 1];
      return 'The next letter is ${_nameOf(next)}. ${next.answer}';
    }
    if (_firstRe.hasMatch(q)) {
      return 'The first letter is ${_nameOf(first)}. ${first.answer}';
    }
    if (_howManyRe.hasMatch(q)) {
      return 'The Arabic alphabet has ${letters.length} letters. Shall we '
          'start with ${_nameOf(first)}?';
    }
    if (words <= 4 && _moreRe.hasMatch(q) && last != null) {
      return 'That is everything I know about ${_nameOf(last)} on my shelf. '
          'The best next step is its lesson in the $_letterMarker: you will '
          'see the letter, practise it and answer a gentle question. Shall '
          'we try the next letter?';
    }
    return null;
  }
}

class _Entry {
  const _Entry(this.keywords, this.answer);
  final List<String> keywords;
  final String answer;
}

const List<_Entry> _knowledge = <_Entry>[
  // Makharij follow the standard classification (throat / tongue / lips,
  // heavy letters). Pending review by a qualified reader; the answer below
  // tells the learner to practise with a teacher.
  // Letter 1 of 28
  _Entry(<String>['alif', 'letter alif', 'the alif', 'alef', 'aleph', 'ا', 'ألف', 'الف', 'الألف'],
    'Alif (ا) — It is a tall, straight line. To say it, open your mouth wide and let a long, open \'aaa\' come out, like when you say \'aah\' for the doctor. Open the Letters school in the Academy and start the lesson for Alif: you will see the letter, practise it and answer a gentle question. Say its name slowly. Alif is the very first letter, so there is none before it.',
  ),
  // Letter 2 of 28
  _Entry(<String>['ba', 'baa', 'letter ba', 'the ba', 'ب', 'باء', 'الباء'],
    'Baa (ب) — It is made with both lips together. Open the Letters school in the Academy and start the lesson for Baa: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 3 of 28
  _Entry(<String>['ta', 'taa', 'letter ta', 'the ta', 'ت', 'تاء', 'التاء'],
    'Taa (ت) — It is made with the tip of the tongue touching the gum just above the upper front teeth. Open the Letters school in the Academy and start the lesson for Taa: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 4 of 28
  _Entry(<String>['tha', 'letter tha', 'the tha', 'thaa', 'ث', 'ثاء', 'الثاء'],
    'Thaa (ث) — It is made with the tip of the tongue just touching the edge of the upper front teeth. Open the Letters school in the Academy and start the lesson for Thaa: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 5 of 28
  _Entry(<String>['jim', 'jeem', 'letter jim', 'the jim', 'jiim', 'ج', 'جيم', 'الجيم'],
    'Jeem (ج) — It is made with the middle of the tongue rising to the roof of the mouth. Open the Letters school in the Academy and start the lesson for Jeem: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 6 of 28
  _Entry(<String>['ha deep', 'deep ha', 'ḥā', 'heavy ha', 'letter ḥā', 'the ḥā', 'haa deep', 'ح', 'حاء', 'الحاء'],
    'Haa (deep) (ح) — It is made in the middle of the throat. Open the Letters school in the Academy and start the lesson for Haa (deep): you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 7 of 28
  _Entry(<String>['kha', 'letter kha', 'the kha', 'khaa', 'خ', 'خاء', 'الخاء'],
    'Khaa (خ) — It is made at the top of the throat, nearest the mouth, and it is a heavy letter. Open the Letters school in the Academy and start the lesson for Khaa: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 8 of 28
  _Entry(<String>['dal', 'daal', 'letter dal', 'the dal', 'د', 'دال', 'الدال'],
    'Daal (د) — It is made with the tip of the tongue touching the gum above the upper front teeth. Open the Letters school in the Academy and start the lesson for Daal: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 9 of 28
  _Entry(<String>['dhal', 'dhaal', 'letter dhal', 'the dhal', 'thal', 'zal', 'ذ', 'ذال', 'الذال'],
    'Dhaal (ذ) — It is made with the tip of the tongue at the edge of the upper front teeth. Open the Letters school in the Academy and start the lesson for Dhaal: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 10 of 28
  _Entry(<String>['ra', 'letter ra', 'the ra', 'raa', 'ر', 'راء', 'الراء'],
    'Raa (ر) — It is made with the tip of the tongue touching the roof of the mouth a little behind the front teeth. Open the Letters school in the Academy and start the lesson for Raa: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 11 of 28
  _Entry(<String>['zay', 'zain', 'letter zay', 'the zay', 'zayn', 'zai', 'ز', 'زاي', 'الزاي'],
    'Zay (ز) — It is made with the tip of the tongue near the lower front teeth, with a buzzing sound. Open the Letters school in the Academy and start the lesson for Zay: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 12 of 28
  _Entry(<String>['sin', 'seen', 'letter sin', 'the sin', 'siin', 'س', 'سين', 'السين'],
    'Seen (س) — It is made with the tip of the tongue near the lower front teeth, with a hissing breath. Open the Letters school in the Academy and start the lesson for Seen: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 13 of 28
  _Entry(<String>['shin', 'sheen', 'letter shin', 'the shin', 'shiin', 'ش', 'شين', 'الشين'],
    'Sheen (ش) — It is made with the middle of the tongue against the roof of the mouth, the breath spreading out. Open the Letters school in the Academy and start the lesson for Sheen: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 14 of 28
  _Entry(<String>['sad heavy', 'heavy sad', 'ṣad', 'suad', 'letter ṣad', 'the ṣad', 'saad', 'saud', 'ص', 'صاد', 'الصاد'],
    'Saad (ص) — It is a heavy letter: the back of the tongue rises towards the roof of the mouth, so the sound is full. Open the Letters school in the Academy and start the lesson for Saad: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 15 of 28
  _Entry(<String>['dad heavy', 'heavy dad', 'ḍad', 'duad', 'letter ḍad', 'the ḍad', 'daad', 'dhad', 'ض', 'ضاد', 'الضاد'],
    'Daad (ض) — It is a heavy letter, made with the side of the tongue against the upper molars. Open the Letters school in the Academy and start the lesson for Daad: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 16 of 28
  _Entry(<String>['ta heavy', 'heavy ta', 'ṭa', 'toa', 'letter ṭa', 'the ṭa', 'taa heavy', 'heavy taa', 'ط', 'طاء', 'الطاء'],
    'Taa (deep) (ط) — It is a heavy letter: the tongue tip touches where Taa does, but the tongue rises and the sound is full. Open the Letters school in the Academy and start the lesson for Taa (deep): you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 17 of 28
  _Entry(<String>['za heavy', 'dha heavy', 'ẓa', 'zoha', 'letter ẓa', 'the ẓa', 'zaa heavy', 'dhaa heavy', 'ظ', 'ظاء', 'الظاء'],
    'Zaa (ظ) — It is a heavy letter: the tongue tip is at the edge of the upper front teeth and the tongue rises. Open the Letters school in the Academy and start the lesson for Zaa: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 18 of 28
  _Entry(<String>['ayn', 'ain', 'letter ayn', 'the ayn', 'aeen', 'ع', 'عين', 'العين'],
    'Ayn (ع) — It is made in the middle of the throat. Open the Letters school in the Academy and start the lesson for Ayn: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 19 of 28
  _Entry(<String>['ghayn', 'ghain', 'letter ghayn', 'the ghayn', 'gayn', 'غ', 'غين', 'الغين'],
    'Ghayn (غ) — It is made at the top of the throat, nearest the mouth, and it is a heavy letter. Open the Letters school in the Academy and start the lesson for Ghayn: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 20 of 28
  _Entry(<String>['fa', 'letter fa', 'the fa', 'faa', 'ف', 'فاء', 'الفاء'],
    'Faa (ف) — It is made with the upper front teeth touching the inside of the lower lip. Open the Letters school in the Academy and start the lesson for Faa: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 21 of 28
  _Entry(<String>['qaf', 'letter qaf', 'the qaf', 'qaaf', 'ق', 'قاف', 'القاف'],
    'Qaaf (ق) — It is a heavy letter, made at the very back of the tongue against the soft palate. Open the Letters school in the Academy and start the lesson for Qaaf: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 22 of 28
  _Entry(<String>['kaf', 'letter kaf', 'the kaf', 'kaaf', 'ك', 'كاف', 'الكاف'],
    'Kaaf (ك) — It is made with the back of the tongue, a little further forward than Qaaf. Open the Letters school in the Academy and start the lesson for Kaaf: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 23 of 28
  _Entry(<String>['lam', 'laam', 'letter lam', 'the lam', 'ل', 'لام', 'اللام'],
    'Laam (ل) — It is made with the edge of the tongue against the gum above the upper front teeth. Open the Letters school in the Academy and start the lesson for Laam: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 24 of 28
  _Entry(<String>['mim', 'meem', 'letter mim', 'the mim', 'miim', 'م', 'ميم', 'الميم'],
    'Meem (م) — It is made with both lips together, with a hum through the nose. Open the Letters school in the Academy and start the lesson for Meem: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 25 of 28
  _Entry(<String>['nun', 'letter nun', 'the nun', 'noon', 'ن', 'نون', 'النون'],
    'Noon (ن) — It is made with the tip of the tongue touching the gum above the upper front teeth, with a hum through the nose. Open the Letters school in the Academy and start the lesson for Noon: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 26 of 28
  _Entry(<String>['ha light', 'light ha', 'soft ha', 'hā', 'haa light', 'ه', 'هاء', 'الهاء'],
    'Haa (light) (ه) — It is made at the bottom of the throat, a light easy breath. Open the Letters school in the Academy and start the lesson for Haa (light): you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 27 of 28
  _Entry(<String>['waw', 'waww', 'letter waw', 'the waw', 'waaw', 'و', 'واو', 'الواو'],
    'Waw (و) — It is made by rounding the lips. Open the Letters school in the Academy and start the lesson for Waw: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),
  // Letter 28 of 28
  _Entry(<String>['ya', 'letter ya', 'the ya', 'yaa', 'ي', 'ياء', 'الياء'],
    'Yaa (ي) — It is made with the middle of the tongue rising towards the roof of the mouth. Open the Letters school in the Academy and start the lesson for Yaa: you will see the letter, practise it and answer a gentle question. Say its name slowly. Which letter did you learn just before this one?',
  ),

  // --- The curriculum: units, exams, pacing --------------------------------

  _Entry(<String>['what do you teach', 'what can you teach', 'curriculum',
      'what is the academy', 'about the academy', 'wasia academy'],
    'Al-Wasia Academy teaches the letters of the Qur’an, one gentle step at a '
    'time: 28 letters in 4 units, then 3 more units on short and long '
    'vowels, sukun, shaddah, tanween and joining letters into words, each '
    'unit ending with an exam. There are also word decks, tajweed cards, and a du’a school in the Academy. '
    'Which would you like to explore — letters, words, or du’as?',
  ),
  _Entry(<String>['how many lessons', 'how many letters', 'how long',
      'how many units', 'structure'],
    'The letters school has 40 lessons in 7 units — Unit 1 “The First Letters”, '
    'Unit 2 “The Middle Letters”, Unit 3 “The Deep Letters”, Unit 4 “The '
    'Final Letters” (the 28 letters, 7 lessons each), then Unit 5 “Short and '
    'Long Vowels”, Unit 6 “Sukun, Shaddah and Tanween” and Unit 7 “Joining '
    'Letters into Words”. One short lesson a day is a '
    'beautiful pace. Would you like to know what today’s lesson could be?',
  ),
  _Entry(<String>['difference between fatha', 'difference between kasra',
      'difference between damma', 'fatha and damma', 'damma and fatha',
      'kasra and damma', 'damma and kasra', 'fatha or damma',
      'fatha or kasra', 'kasra or damma', 'fatha vs', 'fatha versus',
      'damma vs', 'kasra vs'],
    'The three marks differ in where they sit and what they sound like. The '
    'fatha is a small slanted stroke above the letter: a short \'a\', so Ba '
    'is \'ba\'. The kasra is the same stroke below the letter: a short \'i\', '
    'so Ba is \'bi\'. The damma is a small curl above the letter: a short '
    '\'u\', so Ba is \'bu\'. Same letter, three sounds. Lessons 29, 30 and 31 '
    'teach them one at a time.',
  ),
  _Entry(<String>['why do we need these marks', 'why do we need the marks',
      'why do we need vowels', 'why do we need harakat', 'why marks',
      'why these marks', 'why the marks', 'why vowels', 'why harakat',
      'what are the marks for', 'what are these marks for',
      'what are marks for'],
    'Arabic letters on their own show the consonants. The little marks tell '
    'you which vowel sound goes with each one, so you read the word the way '
    'it is meant to be said. Learners use them to read correctly, and the '
    'Qur\'an is written with them for exactly that reason. Lessons 29 to 31 '
    'in the letters lessons teach the three short ones.',
  ),
  _Entry(<String>['an example', 'example please', 'another example',
      'show me an example', 'give me an example', 'give an example'],
    'Here is one with Ba. With a fatha it is \'ba\', with a kasra \'bi\', and '
    'with a damma \'bu\': the letter stays the same and the little mark '
    'changes the sound. Would you like an example with another letter? Just '
    'type its name.',
  ),
  _Entry(<String>['do i have to learn this to read', 'do i need to learn this to read',
      'do i have to learn arabic', 'do i need to learn arabic',
      'do i need arabic to read', 'learn this to read the quran',
      'need letters to read the quran', 'need to learn letters to read'],
    'To read the Qur\'an in Arabic yourself, yes: you learn the letters, '
    'then the vowel marks, then how letters join into words. That is what '
    'this school teaches, one small lesson at a time. Until then you can '
    'still listen to it and read a translation, and Hādi in the app can '
    'help with that. A teacher is the best person to check your recitation.',
  ),
  _Entry(<String>['vowels', 'short vowels', 'harakat', 'harakaat', 'haraka',
      'fatha kasra damma', 'fatha kasra', 'kasra damma', 'fatha and kasra',
      'the three marks', 'small marks'],
    'Vowel marks are small marks that tell your mouth which sound to make. '
    'The fatha is a small slanted stroke above a letter and gives a short '
    '\'a\'. The kasra is the same stroke below the letter and gives a short '
    '\'i\'. The damma is a small curl above the letter and gives a short '
    '\'u\'. Lessons 29, 30 and 31 in the letters lessons teach them one at a '
    'time. Which one shall we meet first?',
  ),
  _Entry(<String>['fatha', 'fatah', 'fatha mark'],
    'The fatha is a small slanted stroke written above a letter. It gives the '
    'short \'a\' sound, as in \'cat\', so Ba with a fatha is \'ba\'. Lesson 29 in '
    'the letters lessons teaches it with cards you can listen to. Shall we '
    'try the kasra next?',
  ),
  _Entry(<String>['kasra', 'kasrah'],
    'The kasra is the same small slanted stroke, but written below the '
    'letter. It gives the short \'i\' sound, as in \'sit\', so Ba with a kasra '
    'is \'bi\'. Lesson 30 in the letters lessons teaches it step by step. '
    'Shall we try the damma next?',
  ),
  _Entry(<String>['damma', 'dammah', 'dhamma'],
    'The damma is a small curl, a little like a tiny waw, written above the '
    'letter. It gives the short \'u\' sound, as in \'put\', so Ba with a damma '
    'is \'bu\'. Lesson 31 in the letters lessons teaches it step by step.',
  ),
  _Entry(<String>['long vowels', 'long vowel', 'madd letters'],
    'A short vowel can be stretched into a long one. A fatha followed by an '
    'alif gives a long \'aa\'. A kasra followed by a ya gives \'ii\'. A damma '
    'followed by a waw gives \'uu\'. Hold the sound for about two beats. '
    'Lesson 32 in the letters lessons practises it.',
  ),
  _Entry(<String>['sukun', 'sukoon', 'sukon', 'sukuun'],
    'Sometimes a letter carries no vowel at all. A small circle above it, '
    'the sukun, tells you to stop on that sound and let the next letter '
    'follow straight away. Ba with a sukun is just \'b\'. Lesson 33 in the '
    'letters lessons teaches it with cards.',
  ),
  _Entry(<String>['shaddah', 'shadda', 'shadah', 'shaddha', 'tashdid'],
    'The shaddah is a small mark above a letter that means the letter is '
    'doubled: you press it once to end one sound and again to start the '
    'next. It is read as if the letter were written twice. Lesson 34 in the '
    'letters lessons teaches it with cards.',
  ),
  _Entry(<String>['tanween', 'tanwin', 'tanveen', 'tanween'],
    'Doubling the vowel mark at the end of a word gives tanween: a short '
    'vowel followed by an \'n\' sound that is not written as a letter. Two '
    'fathas give \'an\', two kasras give \'in\', two dammas give \'un\'. It only '
    'ever appears at the end of a word. Lesson 35 in the letters lessons '
    'teaches it.',
  ),
  _Entry(<String>['letters join', 'joining letters', 'connect letters',
      'letters change shape', 'letter shapes change', 'initial medial final'],
    'In Arabic writing most letters join to the letter that follows them, so '
    'a letter can look a little different at the start, middle or end of a '
    'word, or on its own. The core of the shape stays the same: look for the '
    'body and the dots. Lessons 37 and 38 in the letters lessons practise '
    'this.',
  ),
  _Entry(<String>['unit 1', 'first letters', 'exam 1'],
    'Unit 1 — “The First Letters” — is the first 7 lessons of the letters '
    'school, and it ends with the Unit 1 exam: 10 questions, pass mark 7. '
    'The exam gently checks the letter shapes and names. Is your student '
    'ready to try the first unit?',
  ),
  _Entry(<String>['unit 2', 'middle letters', 'exam 2'],
    'Unit 2 — “The Middle Letters” — lessons 8 to 14, ending with the Unit 2 '
    'exam (10 questions, pass mark 7). It builds directly on Unit 1, so the '
    'letters from the first unit keep appearing. Shall we check how Unit 1 '
    'went first?',
  ),
  _Entry(<String>['unit 3', 'deep letters', 'exam 3'],
    'Unit 3 — “The Deep Letters” — lessons 15 to 21, ending with the Unit 3 '
    'exam (10 questions, pass mark 7). These letters come from deeper in the '
    'mouth and throat, so they take a little more practice — and that is '
    'completely normal. Which deep letter is hardest right now?',
  ),
  _Entry(<String>['unit 4', 'final letters', 'exam 4', 'last unit'],
    'Unit 4 — “The Final Letters” — the last 7 lessons, ending with the Unit '
    '4 exam (10 questions, pass mark 7). After this exam the whole alphabet '
    'is known, and the word decks are the next adventure. How far along is '
    'your student?',
  ),
  _Entry(<String>['exam', 'unit test', 'letter test', 'quiz',
      'how do exams work', 'pass mark'],
    'Each unit ends with a small exam: 10 gentle questions about the letter '
    'shapes and names, and a student passes with 7 correct. It is not a '
    'judgement — it only shows which letters want one more visit. In the '
    'Family Wing you can see every exam result for each child. Would you '
    'like to know where the Family Wing is?',
  ),
  _Entry(<String>['struggling', 'hard time', 'difficult', 'can’t remember',
      'cant remember', 'keeps forgetting', 'frustrated', 'gave up'],
    'Struggling with a letter is not failure — it is the letter asking for '
    'one more gentle meeting. Keep the lessons short: five minutes of '
    'looking, saying, and hearing beats an hour of pushing. Praise the '
    'effort, not the result — children learn letters the way they learn '
    'walking. Which letter is being stubborn today?',
  ),
  _Entry(<String>['joining', 'connected', 'letters together', 'join letters'],
    'Letters change their shape a little when they join into words — that is '
    'the next skill after the alphabet is known. The word decks in the '
    'Academy practice exactly that: real words from the Qur’an, slowly. Has '
    'your student finished all four units yet?',
  ),

  // --- Parent & teacher FAQ -------------------------------------------------

  _Entry(<String>['add a child', 'new child', 'register my child',
      'create profile', 'family wing'],
    'Open the Academy and go to the Family Wing — there you add each child '
    'with a first name or nickname, and the Academy keeps their lessons and '
    'exams for them on this device only. Their names and progress are never '
    'sent to any server or AI service, and you '
    'can delete a child at any time. Would you like me to walk you through what the '
    'Family Wing shows?',
  ),
  _Entry(<String>['progress', 'how is my child doing', 'report', 'how do i '
      'see', 'track'],
    'The Family Wing in the Academy shows each child’s lessons completed and '
    'exam results — it updates as they learn. You can open it any time and '
    'see exactly where your child stands. What would you like to practise with them first?',
  ),
  _Entry(<String>['homeschool', 'teach at home', 'classroom', 'teacher',
      'pedagogy', 'sequence'],
    'For teaching at home: one short lesson a day, letters in the Academy’s '
    'order (they are sequenced the classical Qaida way), review yesterday’s '
    'letter before the new one, and celebrate small wins loudly. Exams come '
    'at the end of each unit — give them when the child feels ready, not '
    'before. How old is your student?',
  ),
  _Entry(<String>['three voices', 'personas', 'student voice', 'parent voice',
      'teacher voice', 'who are you'],
    'I am Wasia, the teacher of the letters school — the Academy is named '
    'after the founder’s daughter. I speak in three voices: with students I '
    'teach letters, with parents I explain progress and encourage, and with '
    'teachers and homeschoolers I share how to sequence the lessons. Which '
    'voice do you need today?',
  ),
  _Entry(<String>['tajweed', 'pronunciation', 'makhraj', 'sound of'],
    'Tajweed means giving every letter its right — its own sound and its own '
    'place in the mouth. The letters school shows each letter’s name, shape '
    'and where it is made, and “Hear it in a verse” plays a verse of the '
    'Qur’an that has the letter in it (the first time needs the internet). '
    'A teacher you trust is still the best guide for the sound. '
    'The Tajweed Cards in the Academy practice the rules step by step. '
    'Would you like to start with the letters first?',
  ),
  _Entry(<String>['word deck', 'quran words', 'arabic words',
      'practice words', 'vocabulary'],
    'The Word Deck in the Academy shows real words from the Qur’an with the '
    'verse each one comes from. Its meanings are not verified yet, so it '
    'does not show a meaning until a named source backs it — read each word '
    'in its verse. It is a gentle next step after the 28 letters are known. '
    'Has your student met all seven units yet?',
  ),
  _Entry(<String>['no sound', 'audio not working', 'hear it', 'listening',
      'hear the letter', 'play the letter'],
    'The letter lessons do not play a recording of each letter yet — they '
    'show the letter, its name and how it is made, and you say it out loud. '
    'A teacher you trust can say it with you, and recitation in the Quran '
    'section can be played. If the app\'s tap sounds are off, the settings '
    'screen has the sound toggle. Shall we meet one letter together now?',
  ),

  // The wider academy — parents ask, Wasia points
  _Entry(<String>['where can i learn about', 'teach me about', 'school for',
      'academy school', 'what schools', 'more schools'],
    'The Academy holds twenty-one schools covering every subject — prayer, Arabic,'
    ' du\'as, stories, character, family life, and more. Open the Academy home'
    ' from the gate to see them all. For your letters, stay here with me — but'
    ' for anything beyond, there is a school for it.',
  ),
  _Entry(<String>['q&a', 'questions and answers', 'faq', 'frequently asked',
      'common questions'],
    'The Q&A Bank in the Academy answers the twelve questions every Muslim'
    ' asks — fasting, mortgages, missed prayers, and more, all with their'
    ' sources. Shall we get back to your letters?',
  ),
  _Entry(<String>['duas for', 'where are the duas', 'hisn', 'fortress',
      'morning duas', 'evening duas'],
    'Hisn al-Muslim in the Academy holds every authentic dua — morning and'
    ' evening, for travel, for hardship, for protection. The Du\'a School'
    ' teaches what they mean. Shall I tell you about the one for today?',
  ),
  _Entry(<String>['ramadan', 'fasting month', 'taraweeh', 'suhoor'],
    'Ramadan Mode in the app walks the whole month — the pillars, the daily'
    ' rhythm, and the duas of suhoor and iftar. I keep to my letters, but'
    ' the month is well-taught there.',
  ),
  // Memorising the Qur'an: a child (or a parent) asking how. Wasia teaches
  // the letters, so she answers with the kindest true thing she has: a
  // little at a time, aloud, with a person who can listen, and where the
  // Academy plans it. No ruling, no method claimed as the only way.
  // (TEACHER REVIEW NEEDED.)
  _Entry(<String>['memorise', 'memorize', 'memorising', 'memorizing',
      'memorisation', 'memorization', 'learn by heart', 'by heart', 'hifz',
      'hafiz', 'learn the quran', 'learn quran', 'learn a surah',
      'learn surah', 'learn a short surah', 'remember the quran',
      'remember a surah'],
    'That is a lovely thing to want to do. Most people learn a little at a '
    'time: a few words, said out loud, again and again, with someone who '
    'can listen and gently correct them. I cannot hear you recite, so I '
    'cannot check your memorising. A teacher or a grown-up you trust can '
    'listen with you. A grown-up can also open the Hifz Planner in the '
    'Academy to plan small steps. Knowing the Arabic letters well helps a '
    'lot, so the alphabet is a good place to begin.',
  ),
];
