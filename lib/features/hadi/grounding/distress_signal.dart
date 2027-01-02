/// Tells a HEAVY HEART from a QUESTION.
///
/// "What is the dua for anxiety?" is a question, and the library answers it.
/// "I feel anxious and heavy most days and I am tired of carrying it alone"
/// is a person, and the answer to a person is listening first. This reads a
/// message on the device, with plain word and phrase lists, and says which
/// support pack should answer: grief, shame and despair, or the general
/// being-heard pack for sadness, anxiety, loneliness, overwhelm, comparison
/// and feeling far from Allah.
///
/// It runs only after the crisis layer, the safe-reply layer and
/// [SupportSignal] have all said "not mine", and it stays quiet for anything
/// that is really a question (a ruling, a diagnosis, a fact, or anything
/// asked with a "?"). It never stores anything and never calls a service: it
/// only decides where the message goes.
///
/// CLINICIAN REVIEW NEEDED: the lists are English, written for coverage. A
/// clinician and a native speaker of each language must read them
/// (docs/SCHOLAR_REVIEW_REGISTER.md).
library;

import '../../sakina/domain/crisis_detector.dart';
import '../../support/data/pack_repository.dart';
import '../../support/domain/emotion_intent.dart';

abstract final class DistressSignal {
  /// The speaker, first person only: the message must be about the person
  /// themselves, not a general topic. "i", "me", "feel", "cant" and a few
  /// Roman Urdu words, matching the house lists in [SupportSignal]. "feels"
  /// is left out on purpose: "my friend feels lonely" is about someone else.
  static const Set<String> _firstPerson = <String>{
    'i', 'im', 'ive', 'me', 'myself', 'am', 'feel', 'feeling', 'felt',
    'cant', 'cannot', 'main', 'mujhe', 'we',
  };

  /// "my" counts as the speaker too, unless it only belongs to a relation
  /// ("my husband is…" is about him; "my chest feels tight" is about me).
  static const Set<String> _possessive = <String>{'my', 'mera', 'meri'};

  static const Set<String> _relation = <String>{
    'husband', 'wife', 'son', 'daughter', 'brother', 'sister', 'father',
    'dad', 'mum', 'mom', 'mother', 'friend', 'cousin', 'uncle', 'parents',
    'partner', 'fiance',
  };

  /// A death: grief is answered by the grief pack, never the general one.
  static const List<String> _griefPhrases = <String>[
    'died', 'death of', 'passed away', 'passed on', 'funeral', 'janaza',
    'janazah', 'buried', 'burial', 'grave', 'widowed', 'miscarriage',
    'miscarried', 'stillborn', 'lost the baby', 'lost our baby',
    'lost someone', 'lost a baby', 'lost my baby', 'inna lillah',
    'martyred', 'posthumous',
  ];

  /// "lost my mother" is grief; "lost my job" is not. A relation word makes
  /// the difference.
  static const Set<String> _lostRelation = <String>{
    'mother', 'father', 'mum', 'mom', 'dad', 'husband', 'wife', 'son',
    'daughter', 'brother', 'sister', 'grandmother', 'grandfather', 'grandma',
    'grandpa', 'uncle', 'aunt', 'aunty', 'friend', 'baby', 'child',
    'parents', 'cousin', 'nephew', 'niece', 'nan', 'nana', 'dada', 'dadi',
    'nani', 'abu', 'abba', 'ammi', 'appa', 'baba', 'bhai', 'behen',
  };

  /// Sadness and heaviness.
  static const List<String> _sadness = <String>[
    'sad', 'sadness', 'unhappy', 'miserable', 'depressed', 'depressing',
    'depression', 'feel low', 'feeling low', 'feeling down', 'felt down',
    'empty', 'emptiness', 'numb', 'crying', 'cried', 'tears', 'weeping',
    'heartbroken', 'broken heart', 'heavy heart', 'heart is heavy',
    'heart hurts', 'hurting me', 'it hurts', 'hurt inside', 'cry myself',
    'want to cry', 'feel like crying', 'gloomy', 'down bad', 'not okay',
    'not ok', 'broken inside', 'so heavy', 'feels heavy', 'feel heavy',
    'feeling heavy', 'very heavy',
  ];

  /// A marriage in trouble: loops of arguments, coldness, feeling unloved,
  /// in-law pressure, thinking about divorce. Ruling questions ("is my
  /// divorce valid?") never reach here — they are skipped as questions.
  static const List<String> _marriage = <String>[
    'my marriage', 'unhappy marriage', 'loveless marriage',
    'marriage is falling', 'marriage is over', 'marriage is hurting',
    'marriage problems', 'unhappy in my marriage', 'falling out of love',
    'my husband doesnt', 'my husband does not', 'my husband never',
    'my husband ignores', 'my husband wont', 'husband is cold',
    'my wife doesnt', 'my wife does not', 'my wife never',
    'my wife ignores', 'my wife wont', 'wife is cold',
    'my spouse', 'we argue all the time', 'arguing all the time',
    'we keep arguing', 'constant arguments', 'we fight all the time',
    'we keep fighting', 'we fight every',
    'thinking about divorce', 'want a divorce', 'want divorce',
    'considering divorce', 'asked for divorce', 'asked for talaq',
    'asked for khula', 'feel unloved', 'feels unloved', 'feeling unloved',
    'no affection', 'mother in law', 'my in laws',
  ];

  /// Money pressure: debt, job loss, rent and bills, providing.
  static const List<String> _money = <String>[
    'lost my job', 'lost my home', 'lost everything', 'lost my business',
    'cant pay', 'cannot pay', 'cant afford', 'cannot afford', 'no money',
    'debt', 'debts', 'in debt', 'drowning in debt', 'rent is due',
    'behind on rent', 'behind on bills', 'evicted', 'eviction',
    'fired', 'laid off', 'made redundant', 'redundant', 'bankrupt',
    'bankruptcy', 'money problems', 'money worries', 'money is tight',
    'financially', 'bills are', 'bills and', 'cant feed', 'cannot feed',
    'im broke', 'i am broke', 'paycheck', 'pay cheque', 'salary is gone',
  ];

  /// Illness and pain in the speaker's own body. "Do I have depression?"
  /// and friends' illnesses never reach here — questions are skipped and
  /// the gate keeps this first-person.
  static const List<String> _illness = <String>[
    'been sick', 'fell ill', 'fallen ill', 'am ill', 'im ill', 'being ill',
    'sick and scared', 'sick and in pain', 'sick and tired of being sick',
    'my illness', 'my condition', 'diagnosed', 'my diagnosis',
    'been diagnosed', 'got diagnosed', 'cancer', 'tumour', 'tumor',
    'hospital', 'chemo', 'chemotherapy', 'my surgery', 'my operation',
    'chronic pain', 'constant pain', 'in pain', 'chronically',
    'my disability', 'am disabled', 'terminally ill', 'terminal illness',
    'my health is', 'health is failing', 'body is failing', 'cant walk',
    'cannot walk', 'my treatment',
  ];

  /// Family strain: parents who do not understand, being cut off or
  /// rejected, children drifting, conflict with parents. Hurt at home that
  /// is abuse is read by the crisis layer first and never reaches here.
  static const List<String> _familyStrain = <String>[
    'my parents dont understand', 'my parents do not understand',
    'parents dont understand', 'parents do not understand',
    'my parents never', 'my family doesnt', 'my family does not',
    'my family never', 'family doesnt accept', 'family does not accept',
    'family wont accept', 'family will not accept',
    'disowned', 'kicked me out', 'thrown me out', 'threw me out',
    'cut me off', 'cut ties with me', 'not speaking to me',
    'dont speak to me', 'do not speak to me', 'stopped speaking to me',
    'rejected me', 'family rejected', 'since i converted',
    'since i became muslim', 'since i reverted',
    'arguing with my parents', 'fighting with my parents',
    'fight with my parents', 'my parents fight',
    'my son is drifting', 'my daughter is drifting', 'son is drifting',
    'daughter is drifting', 'my son wont listen', 'my daughter wont listen',
    'my children dont listen', 'my children do not listen',
  ];

  /// Anxiety, stress, overwhelm.
  static const List<String> _anxiety = <String>[
    'anxious', 'anxiety', 'panic', 'panicking', 'overwhelmed',
    'overwhelming', 'stressed', 'stressful', 'on edge', 'cant breathe',
    'cannot breathe', 'racing thoughts', 'mind is racing', 'mind keeps',
    'overthinking', 'overthink', 'restless', 'tense', 'worried sick',
    'worrying', 'constant worry', 'cant switch off', 'cant relax',
    'cannot relax', 'too much pressure',
  ];

  /// Loneliness and being unseen.
  // Narrow, specific phrases that earn a dedicated everyday pack. Anything
  // vaguer ("anxious and heavy most days") stays with being_heard.
  static const List<String> _panic = <String>[
    'panic attack', 'panic attacks', 'panicking', 'racing heart',
    'heart racing', 'heart is racing', 'cant breathe', 'cannot breathe',
  ];
  static const List<String> _waswas = <String>[
    'waswas', 'wasawis', 'intrusive thought', 'intrusive thoughts', 'ocd',
    'redo my wudu', 'repeat my prayer', 'keep washing', 'keep checking',
    'doubts about my wudu', 'whispers and doubts',
  ];
  static const List<String> _anger = <String>[
    'angry', 'anger', 'temper', 'rage', 'snap at', 'lose my temper',
    'get angry',
  ];
  static const List<String> _lowMood = <String>[
    'no motivation', 'cant get out of bed', 'cannot get out of bed',
    'lost interest', 'nothing feels enjoyable', 'depressed', 'depression',
    'low and empty',
  ];

  static const List<String> _work = <String>[
    'burnout', 'burned out', 'burnt out', 'lost my job', 'got fired',
    'laid off', 'unemployed', 'my boss', 'overworked', 'work is killing',
  ];
  static const List<String> _divorce = <String>[
    'divorce', 'divorced', 'separated', 'separation', 'khula', 'talaq',
    'custody',
  ];
  static const List<String> _pregLoss = <String>[
    'miscarriage', 'miscarried', 'stillbirth', 'infertility', 'infertile',
    'cant conceive', 'cannot conceive', 'ivf', 'lost the baby', 'lost my baby',
  ];
  static const List<String> _discrim = <String>[
    'islamophobia', 'islamophobic', 'racist', 'racism', 'discriminated',
    'discrimination', 'harassed for my hijab', 'called me a terrorist',
  ];
  static const List<String> _doubts = <String>[
    'doubting my faith', 'doubts about islam', 'doubt in allah',
    'questioning my faith', 'questioning islam', 'losing my faith',
    'doubts about my faith', 'dont believe anymore',
  ];

  static const List<String> _firstStep = <String>[
    'cant tell anyone', 'cannot tell anyone', 'dont want to talk to anyone',
    'dont want to talk to a person', 'scared to talk to', 'afraid to tell',
    'too embarrassed', 'too ashamed to tell', 'no one to tell',
    'dont know who to tell', 'dont want anyone to know',
  ];

  static const List<String> _sleep = <String>[
    'insomnia', 'trouble sleeping', 'cant sleep at night', 'cant fall asleep',
    'cannot fall asleep', 'not sleeping', 'wake up at 3am', 'barely sleep',
  ];
  static const List<String> _social = <String>[
    'social anxiety', 'anxious around people', 'scared of people',
    'afraid of speaking', 'cant talk to people', 'awkward around people',
    'dread gatherings',
  ];
  static const List<String> _homesick = <String>[
    'homesick', 'homesickness', 'miss home', 'miss my country',
    'new country', 'moved abroad', 'dont fit in here',
  ];
  static const List<String> _friend = <String>[
    'betrayed me', 'betrayal', 'my friend lied', 'friend stabbed',
    'lost my best friend', 'friendship ended', 'friend dropped me',
  ];
  static const List<String> _carer = <String>[
    'looking after my mother', 'looking after my father',
    'caring for my mother', 'caring for my father', 'caring for my wife',
    'caring for my husband', 'caregiver', 'carer', 'look after my parents',
  ];
  static const List<String> _selfWorth = <String>[
    'im a failure', 'i am a failure', 'never enough', 'im not enough',
    'i am not enough',
  ];

  /// A dedicated pack when it is loaded, otherwise the general one.
  static String _or(String name) =>
      SupportPackRepository.byName(name) != null ? name : 'being_heard';

  static const List<String> _lonely = <String>[
    'lonely', 'loneliness', 'all alone', 'no friends', 'nobody cares',
    'no one cares', 'no one to talk to', 'nobody to talk to', 'no one to turn to',
    'invisible', 'left out', 'isolated', 'no one understands',
    'nobody understands', 'no one listens', 'nobody listens', 'no one asks',
    'by myself', 'on my own with',
  ];

  /// Feeling far from Allah, or numb in worship.
  static const List<String> _farFromAllah = <String>[
    'far from allah', 'far from god', 'distant from allah',
    'disconnected from allah', 'away from allah', 'far from my faith',
    'far from islam', 'far from the deen', 'left the deen',
    'lost my iman', 'iman is low', 'low iman', 'no iman', 'iman feels',
    'stopped praying', 'left my prayers', 'cant pray', 'cannot pray',
    'missed my prayers', 'keep missing prayers', 'feel nothing when i pray',
    'empty in salah', 'empty in prayer', 'no khushu', 'khushu',
    'ashamed to come back', 'ashamed to return', 'do not feel close to allah',
    'dont feel close to allah', 'feel far from', 'drifting from allah',
    'losing my faith', 'lose my faith', 'losing faith', 'lost my faith',
    'losing my iman', 'lost my iman', 'doubting my faith', 'doubting islam',
    'doubts about my faith', 'doubts about islam', 'losing my belief',
  ];

  /// Exhaustion and burnout.
  static const List<String> _exhaustion = <String>[
    'exhausted', 'exhaustion', 'burnt out', 'burned out', 'burnout',
    'worn out', 'drained', 'no energy', 'cant cope', 'cannot cope',
    'falling apart', 'tired of everything', 'tired of it all',
    'tired of carrying', 'cant do this anymore', 'cannot do this anymore',
    'at my limit', 'breaking point', 'running on empty', 'running on fumes',
    'too much for me', 'so tired of',
  ];

  /// Comparison, social-media pressure, feeling behind.
  static const List<String> _comparison = <String>[
    'everyone else is', 'everyone is better', 'everyone else has',
    'comparing myself', 'compare myself', 'behind in life', 'behind everyone',
    'not good enough', 'never good enough', 'social media makes me',
    'instagram makes me', 'tiktok makes me', 'feel like a failure',
    'feel like a loser', 'worthless', 'useless', 'nobody would miss me',
    'feel invisible',
  ];

  /// Wanting to be heard, not fixed.
  static const List<String> _heard = <String>[
    'just need to be heard', 'need someone to listen', 'need to vent',
    'want to vent', 'just listen', 'hear me out', 'someone to hear me',
    'need to talk', 'get this off my chest', 'say it out loud',
    'no advice', 'dont want advice', 'do not want advice',
    'not looking for advice', 'will not judge', 'without judging',
    'wont judge', 'just hear me', 'hear how i feel',
    'listen to me', 'need someone to hear',
  ];

  /// Hurt at home that is not an abuse disclosure (the crisis layer reads
  /// those first and this never runs).
  static const List<String> _home = <String>[
    'things at home', 'problems at home', 'family problems', 'family issues',
    'my family is', 'home is hard', 'hard at home', 'fighting at home',
    'my parents fight', 'my marriage is hurting', 'marriage problems',
  ];

  /// True when the message asks for a piece of content (a dua, a verse, a
  /// hadith) rather than a listening ear. The checked shelf answers those.
  /// A knowledge request ("tell me about prayer", "explain wudu") — even
  /// mid-conversation this is for the library, not another listening turn.
  static bool asksToLearn(String text) {
    final String n = CrisisDetector.normalize(text);
    return n.startsWith('tell me ') ||
        n.startsWith('tell us ') ||
        n.startsWith('teach me ') ||
        n.startsWith('explain ') ||
        asksFreshQuestion(n);
  }

  static final RegExp _questionFrame = RegExp(
    r'^(?:can|could|may|is|are|does|do|did|how|what|why|when|where|who|which|should|will) ',
  );
  static final RegExp _aboutTheReligion = RegExp(
    r'\b(?:what|how|why|can|is|does|do|are) (?:do |does |is |are |can |did )?(?:we|muslims|islam|the quran|the prophet|allah)\b',
  );
  static final RegExp _aboutTheirFeelings = RegExp(
    r'\b(?:i|me|my|myself)\b.*\b(?:feel|feeling|felt|cope|coping|stop|deal|handle|get through|get over|cry|crying|sad|hurt|hurts|lost|alone|tired|scared|afraid|anxious|ashamed|angry|guilty|worthless|hopeless|empty|numb|miss|missing)\b|^(?:what|how) (?:can|do|should) i do\b|^why (?:do|am|did) i\b|^(?:will|does) it (?:get|ever)\b',
  );

  /// A fresh factual question in the middle of a listening conversation
  /// ("can I fast with diabetes", "what do we share with Christians"): the
  /// checked shelf answers it, it is not another listening turn. A question
  /// about the person's own feelings ("how do I cope", "why do I feel
  /// empty") stays in the conversation.
  static bool asksFreshQuestion(String normalized) {
    final List<String> words = normalized.split(' ');
    if (words.length < 4) return false;
    if (_aboutTheirFeelings.hasMatch(normalized)) return false;
    return _questionFrame.hasMatch(normalized) ||
        _aboutTheReligion.hasMatch(normalized);
  }

  /// True when the message states a feeling in words, not only a loose
  /// word like "alone". Used to tell a feeling from a plain question.
  static bool _statesFeeling(String padded, EmotionIntent ei,
      {bool situations = true}) {
    if (ei.emotions.any((String e) => const <String>{
          'shame', 'despair', 'guilt', 'grief', 'exhaustion',
        }.contains(e))) {
      return true;
    }
    for (final List<String> l in <List<String>>[
      _griefPhrases, _sadness, _anxiety, _panic, _waswas, _anger, _lowMood,
      _lonely, _farFromAllah, _exhaustion, _comparison, _heard, _selfWorth,
      _doubts,
      // A situation word ("hospital", "debt") names a circumstance, not a
      // feeling. In a plain question it is a topic for the library.
      if (situations) ...<List<String>>[
        _home, _marriage, _money, _illness, _familyStrain,
      ],
    ]) {
      if (_has(padded, l)) return true;
    }
    return _ownPain.hasMatch(padded.trim());
  }

  /// True when [text] carries a feeling in words. A longer message that
  /// does not is a question for the library, even right after a heavy turn.
  static bool carriesFeeling(String text) {
    final String n = CrisisDetector.normalize(text);
    return _statesFeeling(' $n ', EmotionIntentDetector.detect(text));
  }

  static final RegExp _verdictMid = RegExp(
    r'\b(?:is|are|does|do|can|should|will|did) (?:it|my|that|this|the|i|we|he|she|they)\b',
  );

  /// True when [text] is shaped like a question even without a question
  /// mark ("i forgot bismillah before eating is my meal ruined").
  static bool asksVerdict(String text) {
    final String n = CrisisDetector.normalize(text);
    if (n.split(' ').length < 4) return false;
    return asksFreshQuestion(n) || _verdictMid.hasMatch(n);
  }

  static bool asksForContent(String text) {
    final String padded = ' ${CrisisDetector.normalize(text)} ';
    for (final String w in const <String>[
      ' dua ', ' duas ', ' verse ', ' verses ', ' ayah ', ' ayat ',
      ' surah ', ' hadith ',
    ]) {
      if (padded.contains(w)) return true;
    }
    return false;
  }

  /// The pain the message carries, in words the reply can reflect back:
  /// 'sadness', 'anxiety', 'loneliness', 'far' (far from Allah),
  /// 'exhaustion', 'comparison', 'home', 'shame', 'despair', 'grief',
  /// 'heard' — or null when nothing specific is said. Used so that no
  /// reply, even the fixed fallback, is generic: it names what the person
  /// actually said.
  static String? themeFor(String text) {
    final String n = CrisisDetector.normalize(text);
    if (n.isEmpty) return null;
    final String padded = ' $n ';
    final Set<String> words = n.split(' ').toSet();
    final EmotionIntent ei = EmotionIntentDetector.detect(text);
    if (_has(padded, _griefPhrases) ||
        (padded.contains('lost my') && words.any(_lostRelation.contains)) ||
        (padded.contains('lost our') && words.any(_lostRelation.contains))) {
      return 'grief';
    }
    if (ei.emotions.contains('shame')) return 'shame';
    if (ei.emotions.contains('despair')) return 'despair';
    if (_has(padded, _marriage)) return 'marriage';
    if (_has(padded, _money)) return 'money';
    if (_has(padded, _illness)) return 'illness';
    if (_has(padded, _familyStrain)) return 'family';
    if (_has(padded, _farFromAllah)) return 'far';
    if (_has(padded, _anxiety) || ei.emotions.contains('fear')) {
      return 'anxiety';
    }
    if (_has(padded, _lonely) || ei.emotions.contains('isolation')) {
      return 'loneliness';
    }
    if (_has(padded, _comparison)) return 'comparison';
    if (_has(padded, _exhaustion) || ei.emotions.contains('exhaustion')) {
      return 'exhaustion';
    }
    if (_has(padded, _home)) return 'home';
    if (_has(padded, _sadness)) return 'sadness';
    return null;
  }

  static bool _has(String padded, List<String> phrases) {
    for (final String k in phrases) {
      if (k.contains(' ')) {
        if (padded.contains(k)) return true;
      } else if (padded.contains(' $k ')) {
        return true;
      }
    }
    return false;
  }

  static final RegExp _otherPractice = RegExp(
    r'\b(?:husband|wife|spouse|son|daughter|brother|sister|friend|father|mother|dad|mom|mum|parents?|cousin)\b'
    r'.*\b(?:pray|prays|praying|prayer|fast|fasts|fasting|hijab|practi[sc]\w*|religio\w*|leaving islam|left islam)\b',
  );
  static final RegExp _ownPain = RegExp(
    r'\b(?:i )?(?:cry|crying|cried|depressed|hopeless|hate myself|worthless|suicid\w*|kill myself|cant cope|cannot cope|breaking down|broken)\b',
  );

  static final RegExp _fearOfDeath = RegExp(
    r'\b(?:scared|afraid|terrified|frightened|fearful|anxious|worried|fear|fears|fearing)\b (?:of |about )?(?:dying|death|my death|passing away)\b',
  );

  // Reading the whole message, not one word of it. A word like "funeral",
  // "anger" or "debt" names a topic; what decides whether the person needs
  // listening or an answer is the sentence around it.
  static final RegExp _ritualTopic = RegExp(
    r'\b(?:funeral|janaza|janazah|burial|buried|grave|ghusl|kafan|shroud)\b',
  );
  static final RegExp _personalLoss = RegExp(
    r'\b(?:my|our)\b.*\b(?:died|dead|death|passed|lost|gone|loss|miss|missing)\b'
    r'|\b(?:died|passed away|death of|miscarriage|miscarried|stillborn|widowed)\b'
    r'|\blost (?:my|our|the|a) \w+',
  );
  static final RegExp _angerHowTo = RegExp(
    r'^(?:how|what) (?:do|can|should|to)(?: i| we| you| one| muslims)? '
    r'(?:deal with|control|handle|manage|overcome|stop|calm|reduce|get rid of|cure)\b'
    r'(?: my| the| your)? (?:anger|temper|rage|being angry|getting angry)\b',
  );
  static final RegExp _firstPersonWord = RegExp(r'\b(?:i|me|my|we|our)\b');
  static final RegExp _embeddedAsk = RegExp(
    r'\b(?:can|could|may|should|must|do|does|is|are|will) (?:i|we|it|my|a|the) \w+',
  );
  static final RegExp _asksWhatToDo = RegExp(
    r'\bwhat (?:should|can|do|could) (?:i|we) do\b|\bhelp me\b',
  );

  /// "How do I perform the funeral prayer" asks how a rite is done. It is not
  /// a death in the person's life, unless the same message also says so.
  static bool _isRitualQuestion(String n, EmotionIntent ei) {
    if (!_ritualTopic.hasMatch(n) || !_questionFrame.hasMatch(n)) return false;
    if (_personalLoss.hasMatch(n)) return false;
    final String rest = n.replaceAll(_ritualTopic, ' ');
    return !_statesFeeling(' $rest ', EmotionIntentDetector.detect(rest),
        situations: false);
  }

  /// "How do I deal with anger" with nothing about the person in it is a
  /// request for guidance, which the library answers.
  static bool _isGeneralAngerHowTo(String n) {
    final RegExpMatch? m = _angerHowTo.firstMatch(n);
    if (m == null) return false;
    return !_firstPersonWord.hasMatch(n.substring(m.end));
  }

  /// A circumstance ("i am in debt") followed by a question about a rule
  /// ("can i still pay zakat") is the question, with its background.
  static bool _asksInsideTheMessage(String n) {
    if (n.split(' ').length < 6) return false;
    if (_asksWhatToDo.hasMatch(n)) return false;
    return _embeddedAsk.hasMatch(n);
  }

  static final RegExp _lateToLearn = RegExp(
    r'\b(?:too late|too old|at my age|i am \d{2}|im \d{2})\b',
  );
  static final RegExp _learningTopic = RegExp(
    r'\b(?:arabic|quran|qur an|koran|tajweed|hifz|memori[sz]e|read arabic)\b',
  );

  /// The pack that should answer [text], or null when this is not a person
  /// carrying something heavy. `grief_loss` for a death, `shame_despair`
  /// when the words carry shame or despair, otherwise `being_heard`.
  static String? packFor(String text) {
    final String n = CrisisDetector.normalize(text);
    if (n.isEmpty) return null;
    final EmotionIntent ei = EmotionIntentDetector.detect(text);

    // A question stays a question: rulings go to the scholar hand-off,
    // medical questions to the medical hand-off, facts to the library, and
    // "are you human" to the about-Hadi reply. A first message that asks
    // what to do ("I missed my prayers for years, what do I do?") keeps its
    // ruling hand-off too; inside a conversation, asking for a step is the
    // engine's plan-step turn, handled by the continuation, not here.
    const Set<SupportIntent> skip = <SupportIntent>{
      SupportIntent.askInfo,
      SupportIntent.askRuling,
      SupportIntent.askMedical,
      SupportIntent.onlyFriend,
      SupportIntent.askAboutAi,
      SupportIntent.wantsStep,
    };
    // "I am 55 and cannot read Arabic, is it too late" asks about learning,
    // and the library answers it. "Too late" is not despair here.
    if (_lateToLearn.hasMatch(n) &&
        _learningTopic.hasMatch(n) &&
        !_ownPain.hasMatch(n)) {
      return null;
    }
    // A death in the person's own life, asked about as coping ("how do i
    // cope now that my father died"), is a person carrying grief, whatever
    // the question word says.
    final bool ownLoss =
        _personalLoss.hasMatch(n) && _aboutTheirFeelings.hasMatch(n);
    if (!ownLoss && skip.contains(ei.intent)) return null;
    // A direct ask for content ("a dua for my mother") is for the checked
    // shelf, which can give the actual words; a listening pack cannot.
    if (asksForContent(text)) return null;
    // Worry about someone else's religious practice ("my husband does not
    // pray", "my friend is leaving Islam") is a question for the library's
    // advice, not a listening turn, unless the person's own pain is named.
    if (_otherPractice.hasMatch(n) && !_ownPain.hasMatch(n)) return null;
    // Fear of death is a normal human fear with its own checked answer in the
    // library, not a reason for a listening turn with crisis lines. Any
    // wish to die is caught by the crisis layer before this runs.
    if (_fearOfDeath.hasMatch(n) && !_ownPain.hasMatch(n)) return null;

    final List<String> tokens = n.split(' ');
    final Set<String> words = tokens.toSet();
    final String padded = ' $n ';

    // A plain factual question ("can a woman travel alone for work") is for
    // the library. One word such as "alone" is not a feeling; only a stated
    // feeling keeps it here.
    if (asksFreshQuestion(n) &&
        !_personalLoss.hasMatch(n) &&
        !_statesFeeling(padded, ei, situations: false)) {
      return null;
    }

    // The whole message decides, not a single word in it.
    if (_isRitualQuestion(n, ei)) return null;
    if (_isGeneralAngerHowTo(n)) return null;
    if (_asksInsideTheMessage(n) &&
        !_personalLoss.hasMatch(n) &&
        !_aboutTheirFeelings.hasMatch(n) &&
        !_statesFeeling(padded, ei, situations: false)) {
      return null;
    }

    // The message must be about the speaker, or carry one of the feelings
    // that are almost always first-person ("i hate myself", "hopeless",
    // "died" beside "my mother"). Marriage-strain phrases are themselves
    // first-person ("my marriage", "my in laws", "we argue"), so they pass
    // the gate even beside a relation word ("my husband says nothing").
    final bool self = words.any(_firstPerson.contains) ||
        (words.any(_possessive.contains) && !words.any(_relation.contains)) ||
        ei.emotions.any((String e) => const <String>{
              'shame', 'despair', 'guilt', 'isolation', 'grief', 'exhaustion',
            }.contains(e)) ||
        _has(padded, _marriage);
    if (!self) return null;

    // Grief first: a death is answered by the grief pack.
    if (_has(padded, _griefPhrases) ||
        (padded.contains('lost my') && words.any(_lostRelation.contains)) ||
        (padded.contains('lost our') && words.any(_lostRelation.contains))) {
      return 'grief_loss';
    }

    // Shame and despair already have a pack; the words alone carry them.
    if (ei.emotions.contains('shame') || ei.emotions.contains('despair')) {
      return 'shame_despair';
    }

    // The named situations: each has its own pack, its own knowledge and
    // its own small steps, so the reply can fit the actual life.
    if (_has(padded, _marriage)) return 'marriage_strain';
    if (_has(padded, _money)) return 'money_hardship';
    if (_has(padded, _illness)) return 'illness_pain';
    if (_has(padded, _familyStrain)) return 'family_strain';

    if (_has(padded, _sleep)) return _or('sleep_trouble');
    if (_has(padded, _carer)) return _or('caregiver_strain');
    if (_has(padded, _friend)) return _or('friendship_betrayal');
    if (_has(padded, _homesick)) return _or('homesickness');
    if (_has(padded, _social)) return _or('social_anxiety');
    if (_has(padded, _selfWorth)) return _or('self_worth');
    if (_has(padded, _firstStep)) return _or('first_step');
    if (_has(padded, _pregLoss)) return _or('pregnancy_loss_infertility');
    if (_has(padded, _divorce)) return _or('divorce_separation');
    if (_has(padded, _discrim)) return _or('discrimination');
    if (_has(padded, _work)) return _or('work_burnout');
    if (_has(padded, _doubts) && !_has(padded, <String>['losing my faith'])) {
      return _or('faith_doubts');
    }
    if (_has(padded, _waswas)) return _or('waswas_ocd');
    if (_has(padded, _panic)) return _or('anxiety_panic');
    if (_has(padded, _anger)) return _or('anger');
    if (_has(padded, _lowMood)) return _or('low_mood');
    if (_has(padded, _lonely) && !_has(padded, _sadness)) {
      return _or('loneliness');
    }

    if (_has(padded, _sadness) ||
        _has(padded, _anxiety) ||
        _has(padded, _lonely) ||
        _has(padded, _farFromAllah) ||
        _has(padded, _exhaustion) ||
        _has(padded, _comparison) ||
        _has(padded, _heard) ||
        _has(padded, _home) ||
        ei.emotions.contains('fear') ||
        ei.emotions.contains('isolation')) {
      return 'being_heard';
    }
    return null;
  }
}
