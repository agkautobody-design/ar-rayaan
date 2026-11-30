/// The "Check yourself" quizzes for the static school pages.
///
/// Every question comes ONLY from text already on its page. [source] is the
/// title of the lesson or chapter it comes from and [evidence] is a phrase
/// copied from that lesson; `test/school_quiz_test.dart` checks both against
/// the page's own data, so a question cannot drift from its page.
///
/// Nothing here is scored, timed or saved. Each quiz carries the page's own
/// Scholar review register key, so it shows "Scholar review needed" until a
/// named scholar signs the page off.
library;

import 'school_quiz.dart';

const SchoolQuiz kSeerahQuiz = SchoolQuiz(
  reviewKey: 'school.seerah',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'What is the first word of the revelation in the Cave of Hira?',
      options: <String>[
        'Amin',
        'Iqra',
        'Ahad',
        'Hijrah',
      ],
      answer: 1,
      source: 'The Cave of Hira',
      evidence: 'the first word is Iqra',
    ),
    SchoolQuizQuestion(
      question: 'Who protected the weak in the first Hijrah, to Abyssinia?',
      options: <String>[
        'The chiefs of Quraysh',
        'A desert tribe',
        'A just king',
        'The people of Yathrib',
      ],
      answer: 2,
      source: 'The First Hijrah',
      evidence: 'a just king protected the weak',
    ),
    SchoolQuizQuestion(
      question: 'Whose idea was the trench?',
      options: <String>[
        'Umar',
        'Bilal',
        'Musab',
        'Salman',
      ],
      answer: 3,
      source: 'The Trench',
      evidence: "Salman's idea",
    ),
    SchoolQuizQuestion(
      question: 'What did the sura name the treaty of Hudaybiyyah?',
      options: <String>[
        'A pledge',
        'A clear conquest',
        'A defeat',
        'A boycott',
      ],
      answer: 1,
      source: 'Hudaybiyyah',
      evidence: 'a sura that named a clear conquest (48:1)',
    ),
  ],
);

const SchoolQuiz kHistoryQuiz = SchoolQuiz(
  reviewKey: 'school.history',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'Which caliph ordered the one mushaf?',
      options: <String>[
        'Uthman',
        'Abu Bakr',
        'Umar',
        'Ali',
      ],
      answer: 0,
      source: 'Uthman — The Gatherer of the Quran',
      evidence: 'he ordered the one mushaf',
    ),
    SchoolQuizQuestion(
      question: 'Which caliph patrolled Medina at night?',
      options: <String>[
        'Ali',
        'Umar',
        'Uthman',
        'Abu Bakr',
      ],
      answer: 1,
      source: 'Umar — Justice on Horseback',
      evidence: 'patrolled Medina at night',
    ),
    SchoolQuizQuestion(
      question: 'For how he treated whom did the Prophet praise Uwais al-Qarni?',
      options: <String>[
        'His teacher',
        'His servant',
        'His mother',
        'His neighbour',
      ],
      answer: 2,
      source: 'Uwais al-Qarni — Who Honored a Mother',
      evidence: 'for how he treated his mother',
    ),
    SchoolQuizQuestion(
      question: 'Which scholar of Baghdad does the page link to algebra?',
      options: <String>[
        'Ibn al-Haytham',
        'Ibn Taymiyyah',
        'Imam Ghazali',
        'al-Khwarizmi',
      ],
      answer: 3,
      source: 'Baghdad’s House of Wisdom',
      evidence: 'algebra (al-Khwarizmi)',
    ),
  ],
);

const SchoolQuiz kStoriesQuiz = SchoolQuiz(
  reviewKey: 'school.stories-school',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'After his brothers betrayed him, what does the page say Yusuf did, by name?',
      options: <String>[
        'He stopped speaking to them',
        'He blamed them',
        'He forgave them',
        'He sent them away',
      ],
      answer: 2,
      source: 'Yusuf — From Well to Throne',
      evidence: 'he forgave them by name',
    ),
    SchoolQuizQuestion(
      question: 'How does the page describe the end of Ayyub’s trial?',
      options: <String>[
        'A sacrifice',
        'One dua at the end',
        'A long speech',
        'A journey',
      ],
      answer: 1,
      source: 'Ayyub — The Patient One',
      evidence: 'one dua at the end',
    ),
    SchoolQuizQuestion(
      question: 'To whom did Ya’qub say he complains of his suffering and grief?',
      options: <String>[
        'His sons',
        'The people',
        'No one',
        'Allah',
      ],
      answer: 3,
      source: 'Ya’qub — The Beautiful Patience',
      evidence: 'my suffering and my grief to Allah',
    ),
    SchoolQuizQuestion(
      question: 'For how many years did Nuh call his people?',
      options: <String>[
        '950',
        '95',
        '40',
        '1,000,000',
      ],
      answer: 0,
      source: 'Nuh — The Long Building',
      evidence: 'called his people for 950 years',
    ),
  ],
);

const SchoolQuiz kCharacterQuiz = SchoolQuiz(
  reviewKey: 'school.character',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'The Sincerity lesson quotes: actions are only by what?',
      options: <String>[
        'Appearances',
        'Intentions',
        'Results',
        'Numbers',
      ],
      answer: 1,
      source: 'Sincerity — Cleaning the Why',
      evidence: 'Actions are only by intentions',
    ),
    SchoolQuizQuestion(
      question: 'Standing and angry: what does the Anger lesson say to do?',
      options: <String>[
        'Raise your voice',
        'Say nothing and stay standing',
        'Sit down',
        'Walk faster',
      ],
      answer: 2,
      source: 'Anger — The Ember',
      evidence: 'if standing, sit',
    ),
    SchoolQuizQuestion(
      question: 'What cure for envy does the lesson give?',
      options: <String>[
        'Pretending the blessing is not real',
        'Avoiding that person',
        'Counting what they have',
        'Praying for the one who has the blessing',
      ],
      answer: 3,
      source: 'Envy — The Second Look',
      evidence: 'it is praying for the one who has it',
    ),
    SchoolQuizQuestion(
      question: 'What did Aisha say the Prophet did at home?',
      options: <String>[
        'He rested',
        'He traveled',
        'He was in the service of his family',
        'He stayed in the masjid',
      ],
      answer: 2,
      source: 'Kindness — The Missing Dates',
      evidence: 'he was in the service of his family',
    ),
  ],
);

const SchoolQuiz kFamilyQuiz = SchoolQuiz(
  reviewKey: 'school.family-life',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'What does the page say the house runs on?',
      options: <String>[
        'Money',
        'Silence',
        'Rules',
        'Mercy',
      ],
      answer: 3,
      source: 'Why Marriage at All',
      evidence: 'The house runs on mercy',
    ),
    SchoolQuizQuestion(
      question: 'At what age does the hadith say to command children to pray?',
      options: <String>[
        'Seven',
        'Three',
        'Ten',
        'Fifteen',
      ],
      answer: 0,
      source: 'Teaching the Prayer',
      evidence: 'Command your children to pray at seven',
    ),
    SchoolQuizQuestion(
      question:
          'Who was named three times as most deserving of good company?',
      options: <String>[
        'Your friend',
        'Your mother',
        'Your father',
        'Your teacher',
      ],
      answer: 1,
      source: 'The First Teacher',
      evidence: 'your mother, three times, then your father',
    ),
    SchoolQuizQuestion(
      question: 'What does the page say to forgive before the day ends?',
      options: <String>[
        'Nothing in particular',
        'The harsh word',
        'Every old debt',
        'A stranger',
      ],
      answer: 1,
      source: 'Forgiveness in the House',
      evidence: 'forgive the harsh word before the day ends',
    ),
  ],
);

const SchoolQuiz kYouthQuiz = SchoolQuiz(
  reviewKey: 'school.youth',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'Which verse does the page give for Allah honoring the children of Adam?',
      options: <String>[
        '24:30',
        '39:53',
        '17:70',
        '2:30',
      ],
      answer: 2,
      source: 'The Honor You Were Born With',
      evidence: 'He honored the children of Adam (17:70)',
    ),
    SchoolQuizQuestion(
      question: 'What does Allah look at, according to the hadith on this page?',
      options: <String>[
        'Your appearance',
        'Your wealth',
        'Your hearts and deeds',
        'Your likes',
      ],
      answer: 2,
      source: 'The Feed Is Not Real',
      evidence: 'at your hearts and deeds',
    ),
    SchoolQuizQuestion(
      question: 'What does 24:30 tell believing men to do?',
      options: <String>[
        'Give charity in secret',
        'Pray at night',
        'Avoid the phone',
        'Lower their gaze and guard their chastity',
      ],
      answer: 3,
      source: 'Guarding the Gaze',
      evidence: 'lower their gaze and guard their chastity (24:30)',
    ),
    SchoolQuizQuestion(
      question: 'Who is named among the seven whom Allah will shade?',
      options: <String>[
        'A traveler',
        'A rich merchant',
        'A famous speaker',
        'A youth who grew up in the worship of Allah',
      ],
      answer: 3,
      source: 'Seven Under the Shade',
      evidence: 'a youth who grew up in the worship of Allah',
    ),
  ],
);

const SchoolQuiz kWomensQuiz = SchoolQuiz(
  reviewKey: 'school.womens',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question:
          'What did Khadijah say when the Prophet came down from Hira trembling?',
      options: <String>[
        'Wait for the morning',
        'Allah will never disgrace you',
        'Go back to the cave',
        'Tell no one',
      ],
      answer: 1,
      source: 'Khadijah — The First Believer',
      evidence: 'Allah will never disgrace you',
    ),
    SchoolQuizQuestion(
      question: 'Which surah is named after a woman, Maryam?',
      options: <String>[
        '19',
        '2',
        '58',
        '66',
      ],
      answer: 0,
      source: 'Maryam — The Palm Tree',
      evidence: 'surah 19, Maryam',
    ),
    SchoolQuizQuestion(
      question: 'Which walk does every pilgrim still walk because of Hagar?',
      options: <String>[
        'To Arafat',
        'To Mina',
        'Between Safa and Marwah',
        'Around the Kabah',
      ],
      answer: 2,
      source: 'Hagar — She Ran Seven Times',
      evidence: 'the walk between Safa and Marwah',
    ),
    SchoolQuizQuestion(
      question: 'Who kept the first written Qur’an after the Prophet’s passing?',
      options: <String>[
        'Fatima',
        'Hafsa',
        'Aisha',
        'Khadijah',
      ],
      answer: 1,
      source: 'Hafsa — The Keeper of the Book',
      evidence: 'the first written Qur\'an was kept with Hafsa',
    ),
  ],
);

const SchoolQuiz kTransactionsQuiz = SchoolQuiz(
  reviewKey: 'school.transactions',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'Which verse does the first lesson use to test an income source?',
      options: <String>[
        '9:60',
        '83:1',
        '2:188',
        '2:275',
      ],
      answer: 2,
      source: 'Do Not Consume Unjustly',
      evidence: 'does it pass the 2:188 test',
    ),
    SchoolQuizQuestion(
      question: 'How do the birds go out in the morning and return?',
      options: <String>[
        'Full, and return hungry',
        'With stored food',
        'In large flocks',
        'Hungry, and return full',
      ],
      answer: 3,
      source: 'The Birds Leave Hungry',
      evidence: 'they leave hungry in the morning and return full',
    ),
    SchoolQuizQuestion(
      question: 'What did the Prophet find when he put his hand in the heap of food?',
      options: <String>[
        'It was empty',
        'It was spoiled',
        'It was frozen',
        'It was wet underneath',
      ],
      answer: 3,
      source: 'The Honest Measure',
      evidence: 'found it wet underneath',
    ),
    SchoolQuizQuestion(
      question: 'What does 2:275 say Allah has forbidden?',
      options: <String>[
        'Riba',
        'Trade',
        'Charity',
        'Saving',
      ],
      answer: 0,
      source: 'What Riba Actually Is',
      evidence: 'Allah permitted trade and forbidden riba (2:275)',
    ),
  ],
);

const SchoolQuiz kEndOfLifeQuiz = SchoolQuiz(
  reviewKey: 'school.end-of-life',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question:
          'The hadith says not to sleep how many nights without a written will?',
      options: <String>[
        'None',
        'Two',
        'Seven',
        'Forty',
      ],
      answer: 1,
      source: 'The Will — Writing It Is a Sunna',
      evidence: 'sleep two nights without having his will written',
    ),
    SchoolQuizQuestion(
      question: 'How many takbirs does the page give for the janazah prayer?',
      options: <String>[
        'Five',
        'Seven',
        'Four',
        'Two',
      ],
      answer: 2,
      source: 'The Prayer Over the Dead',
      evidence: 'Four takbirs',
    ),
    SchoolQuizQuestion(
      question: 'Which of these is one of the three that continue after death?',
      options: <String>[
        'A famous name',
        'Ongoing charity',
        'A large estate',
        'A long life',
      ],
      answer: 1,
      source: 'Plant What Outlives You',
      evidence: 'ongoing charity, knowledge that benefits',
    ),
    SchoolQuizQuestion(
      question: 'What did the Prophet do at the death of his son Ibrahim?',
      options: <String>[
        'He hid his grief',
        'He left Madinah',
        'He stayed silent',
        'He wept',
      ],
      answer: 3,
      source: 'Grieving Is Allowed',
      evidence: 'wept at the death of his son Ibrahim',
    ),
  ],
);

const SchoolQuiz kDawahQuiz = SchoolQuiz(
  reviewKey: 'school.dawah',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'What did the Prophet send with Mus’ab to Madinah?',
      options: <String>[
        'An army',
        'A letter of debates',
        'The shahada',
        'A list of rulings',
      ],
      answer: 2,
      source: 'Invite to the Oneness First',
      evidence: 'he sent the shahada',
    ),
    SchoolQuizQuestion(
      question: 'What did the Prophet hope for from those who rejected him at Taif?',
      options: <String>[
        'That the mountains would fall',
        'That they would be punished',
        'That they would leave',
        'Children who would worship Allah alone',
      ],
      answer: 3,
      source: 'The Taif Standard',
      evidence: 'children who would worship Allah alone',
    ),
    SchoolQuizQuestion(
      question: 'How was Musa told to speak to Pharaoh?',
      options: <String>[
        'Mildly',
        'Sharply',
        'In silence',
        'Only in writing',
      ],
      answer: 0,
      source: 'Gentleness Does Not Water Down the Truth',
      evidence: 'speak to him mildly (20:44)',
    ),
    SchoolQuizQuestion(
      question: 'What is the caller’s job, according to this page?',
      options: <String>[
        'To control the result',
        'To deliver the message clearly, kindly and honestly',
        'To win every argument',
        'To make sure everyone accepts',
      ],
      answer: 1,
      source: 'Release the Result',
      evidence: 'deliver the message clearly, kindly, and honestly',
    ),
  ],
);

const SchoolQuiz kHealthQuiz = SchoolQuiz(
  reviewKey: 'school.health',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'How does the hadith divide the stomach?',
      options: <String>[
        'All food',
        'A third food, a third drink, a third breath',
        'Half food, half drink',
        'Two thirds food, one third drink',
      ],
      answer: 1,
      source: 'The Third of the Stomach',
      evidence: 'a third for food, a third for drink, a third for breath',
    ),
    SchoolQuizQuestion(
      question: 'After saying bismillah three times, how many times is the dua said?',
      options: <String>[
        'Ten',
        'Once',
        'Seven',
        'Three',
      ],
      answer: 2,
      source: 'The Prophet’s Own Ruqyah',
      evidence: 'then say seven times',
    ),
    SchoolQuizQuestion(
      question: 'What does the page say is recited over the afflicted for the evil eye?',
      options: <String>[
        'Only Surah al-Fatiha',
        'Nothing is recited',
        'The mu’awwidhat (the last three surahs)',
        'The first three surahs',
      ],
      answer: 2,
      source: 'The Evil Eye Is Real — and Curable',
      evidence: 'the mu\'awwidhat (the last three surahs)',
    ),
    SchoolQuizQuestion(
      question: 'If you or someone you love is ill, what does the page say to do?',
      options: <String>[
        'Only recite the ruqyah',
        'Only see the doctor',
        'Wait and do nothing',
        'Book the appointment and recite the ruqyah',
      ],
      answer: 3,
      source: 'When Medicine and Faith Meet',
      evidence: 'book the appointment AND recite the ruqyah',
    ),
  ],
);

const SchoolQuiz kUnderstandingQuiz = SchoolQuiz(
  reviewKey: 'school.understanding',
  questions: <SchoolQuizQuestion>[
    SchoolQuizQuestion(
      question: 'What was the first word of the first revelation?',
      options: <String>[
        'Bismillah',
        'Alhamdulillah',
        'Qul',
        'Iqra',
      ],
      answer: 3,
      source: 'A Revelation, Not a Book First',
      evidence: 'the first word of the first revelation was Iqra',
    ),
    SchoolQuizQuestion(
      question: 'Over how many years did Jibril bring the Qur’an to the Prophet?',
      options: <String>[
        'Twenty-three',
        'Three',
        'Forty',
        'One',
      ],
      answer: 0,
      source: 'A Revelation, Not a Book First',
      evidence: 'over twenty-three years',
    ),
    SchoolQuizQuestion(
      question: 'What does the lesson say every translation is?',
      options: <String>[
        'A commentary by the Prophet',
        'An interpretation',
        'The exact words of the Qur’an',
        'A replacement for the Arabic',
      ],
      answer: 1,
      source: 'Translation Is a Bridge, Not the Land',
      evidence: 'Every translation is an interpretation',
    ),
    SchoolQuizQuestion(
      question: 'How many pages does a standard mushaf have, per the page?',
      options: <String>[
        '30',
        '6,236',
        '604',
        '114',
      ],
      answer: 2,
      source: 'A Fixed Portion, However Small',
      evidence: 'A standard mushaf has 604 pages',
    ),
  ],
);
