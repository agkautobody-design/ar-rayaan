E('child-love-prayer',
  m=[r'\b(?:child|children|kid|kids|son|daughter|toddler|\d+ ?(?:year|yr)s? ?old)\b.*\b(?:love|like|enjoy|hate|refuses?|refusing|wont|will not|resists?|bored|interested)\b.*\b(?:prayer|salah|salat|pray\w*)\b',
     r'\b(?:make|help|get|encourage|inspire)\b.*\b(?:child|children|kid|kids|son|daughter|toddler|\d+ ?(?:year|yr)s? ?old)\b.*\b(?:love|like|enjoy|want)\b.*\b(?:prayer|salah|salat|pray\w*)\b'],
  topic='helping a child love prayer',
  text="""
Love comes before rules. A child who feels that prayer is warm and theirs will ask for it; a child who is nagged and scolded learns to hide.

- Let them see you pray, and let them stand beside you long before they are expected to do it properly. Children copy what they watch.
- Start small: one prayer they like, such as Maghrib when the family is already together. A few calm minutes are better than a long fight.
- Give them something of their own: a small prayer mat, a prayer-time alarm they get to press, a favourite short surah they can recite.
- Praise the effort, not the result. "I saw you try" builds more than "that was wrong".
- Many scholars say to encourage children gently from about seven, and to be firmer but still kind as they approach ten and then puberty, when prayer becomes an obligation. The younger they are, the more it should feel like a game and a hug.
- Make the room and the moment pleasant. Tell them why we pray in words they understand: we are talking to Allah, who loves them.

The Academy has short lessons for children. This is general parenting information, not a fatwa.
""",
  go=['/kids'],
  review='General parenting advice; age-seven/ten is the widely stated scholarly position, stated without citing; scholar should check.')

E('prayer-forgot-rakats-doubt',
  m=[r'\b(?:forg(?:ot|et)|lost count|not sure|unsure|doubt\w*|cant remember|dont remember|confused)\b.*\b(?:rak ?ahs?|rak ?ats?|rakaat|rak ?aat|units?)\b',
     r'\blost count\b.*\b(?:prayer|salah|rak\w*)\b',
     r'\bhow many (?:rak ?ahs?|rak ?ats?|rakaat)\b.*\b(?:i|have i|did i)\b.*\b(?:prayed|done|completed|made|offered)\b'],
  topic='doubt about the number of rak\'ahs',
  text="""
This happens to nearly everyone. The usual teaching is simple:

- If you are in the middle of the prayer and cannot tell whether you have prayed, say, two or three, take the smaller number, the one you are sure of, and build on it. Then finish the prayer.
- Before the final salam, make two prostrations of forgetfulness (sujud as-sahw), then give the salam. The Hanafi, Shafi'i and Hanbali schools place it in slightly different spots, so follow your school. Many scholars also say that if you lean clearly to one number, you may act on that.
- If the doubt only comes after you have finished, most scholars say to ignore it as a passing doubt unless you are certain you prayed less.
- If you are certain you left out a whole rak'ah, you pray it, then make the prostrations.
- If this happens all the time, or turns into constant worry, take it to someone who knows you: a scholar or imam. Being anxious about prayer is common and can be helped.

This is general information, not a fatwa.
""",
  review='Standard doubt-in-prayer ruling (build on the lesser certain number, sujud as-sahw); no hadith numbers cited; scholar should check.')

E('period-quran-phone-app',
  m=[r'\b(?:period|menstruat\w*|haid|my cycle|postnatal|nifas|bleeding)\b.*\b(?:quran|qur an|koran|mushaf)\b.*\b(?:app|phone|screen|tablet|device|touch|read|reading|recite|reciting|listen\w*)\b',
     r'\b(?:quran|qur an|koran)\b.*\b(?:app|phone|screen)\b.*\b(?:period|menstruat\w*|haid|without wudu|no wudu|unclean|janabah)\b'],
  topic='Qur\'an on a phone while on a period',
  text="""
Scholars differ here, so here is the range.

- Listening to the Qur'an, and reading a translation or commentary, is fine for everyone, in every school.
- Touching the printed Arabic mushaf without purity: the majority of scholars say no. Some scholars who disagree say the ban is not firmly proved.
- A phone or tablet screen: many contemporary scholars say a screen showing the Qur'an is not a mushaf in the strict sense, so it is allowed to touch it and scroll. Others prefer caution. Many people listen, or use a translation view, or tap the screen with a clean cloth or the back of a finger.
- Reciting from memory while on a period: the majority of the schools say to refrain from reciting. The Maliki school and a number of contemporary scholars allow it, especially for students, teachers, and a woman who fears losing what she memorised. Dhikr, dua, and saying bismillah are always fine.

Please ask a scholar you trust for your own situation and school. This is general information, not a fatwa.
""",
  go=['/academy/womens'],
  review='Summarises the scholarly range (mushaf vs screen; recitation in menses); no single fatwa given; scholar should check.')

E('memorize-named-surah',
  m=[r'\b(?:memori[sz]\w*|learn\w*|hifz|by heart|learning)\b.*\b(?:surah?|chapter)\b.*\b(?:yasin|yaseen|ya sin|mulk|kahf|baqarah|rahman|waqiah|sajdah|naba|ikhlas|fatiha|fatihah|kausar|kawthar|asr|falaq|inshirah|duha|qadr|humazah|tariq|buruj|burooj|ghashiyah|fajr|balad|shams|layl|nas|kafirun|nasr|masad|lahab|quraysh|fil|maun)\b',
     r'\b(?:surah?|chapter)\b.*\b(?:yasin|yaseen|ya sin|mulk|kahf|baqarah|rahman|waqiah|sajdah|naba|ikhlas|fatiha|fatihah|kausar|kawthar|asr|falaq|inshirah|duha|qadr|humazah|tariq|buruj|burooj|ghashiyah|fajr|balad|shams|layl|nas|kafirun|nasr|masad|lahab|quraysh|fil|maun)\b.*\b(?:memori[sz]\w*|learn\w*|by heart|hifz)\b'],
  x=[r'\b(?:meaning|virtue|virtues|reward|benefits?|tafsir|story|revealed|why)\b'],
  topic='how to memorise a particular surah',
  text="""
The method is the same for any surah, and it works best slowly.

1. Listen to one reciter, a few times, before you try to say anything.
2. Break the surah into small pieces, one to three ayat. Read each piece with the meaning beside it, then say it aloud until it flows.
3. Learn a little new each day: about three ayat is a fair start. A surah of thirty ayat, such as Al-Mulk, takes about ten days plus review. Yasin (83 ayat) and Al-Kahf (110 ayat) take weeks, and that is normal.
4. Review every day before you add new lines. Review is what keeps it. Say it in your prayers, which is the best test.
5. If you can, recite it to a teacher who can correct your sounds.

The Hifz Planner in Wasia Academy lets you pick a surah and a daily pace, and keeps track of what you have memorised. This is general information, not a fatwa.
""",
  go=['/academy/hifz'],
  review='Generic memorisation method; ayah counts (Mulk 30, Yasin 83, Kahf 110) are standard; scholar should check.')

E('feel-far-from-allah',
  m=[r'\b(?:feel|feeling|am|im|been)\b.*\bfar (?:from|away from) (?:allah|god|faith|islam|the deen|deen)\b',
     r'\b(?:cant|cannot|struggl\w*|trouble|hard|difficult|unable)\b.*\b(?:focus|concentrat\w*|khushu|khushoo)\b.*\b(?:prayer|salah|salat|pray\w*)\b',
     r'\b(?:my )?(?:prayer|salah|salat)\b.*\b(?:feels? (?:empty|dry|cold|hollow|like a chore|mechanical)|has no (?:feeling|meaning|khushu))\b'],
  x=[r'\b(?:die|dying|kill\w*|suicid\w*|end it|end my life|hurt myself|harm myself|no point|hopeless|worthless|give up on life|dont want to live)\b'],
  topic='feeling far from Allah and losing focus in prayer',
  text="""
Many people feel this, including people who pray every day. Feeling distant is not the same as being distant, and the fact that it bothers you is a sign that your heart still cares.

Allah says He is near to those who call on Him ({QR 2:186}). He does not ask you to feel something first. Come as you are.

Small things that help:
- Keep the prayers, even when they feel empty. Keep them short and on time if that is all you can do. Showing up is the act.
- Slow down. Take one breath in standing, in bowing, and in prostration. Most of the focus we lose is lost in the rush.
- Learn what you say. Pick one surah, such as Al-Fatiha, and read its meaning. It is much easier to be present when you know what you are saying.
- In sujud, say anything in your own language. It is the closest place to Allah.
- Sit with a dua or two each day, and a few ayat. Quiet, steady things work better than big resolutions.
- Look at what takes your heart: sleep, screens, a habit, a grudge. Fix one thing.
- Tell someone you trust. Feeling alone in it makes it heavier.

If you are also feeling low or hopeless beyond this, tell me, and I will listen. This is general information, not a fatwa.
""",
  go=['/academy/hisn'],
  review='Spiritual-dryness advice; only Qur\'an 2:186 referenced (no quote); scholar should check.')

E('lost-job-worry',
  m=[r'\b(?:lost|lose|losing|laid off|got fired|fired|let go|no)\b.*\b(?:job|work|income|paycheck)\b.*\b(?:scared|afraid|worried|anxious|stress\w*|panic\w*|rent|bills|mortgage|provide|feed)\b',
     r'\b(?:scared|afraid|worried|anxious|stress\w*)\b.*\b(?:rent|bills|mortgage|money|debt)\b.*\b(?:job|work|income)\b'],
  x=[r'\b(?:die|dying|kill\w*|suicid\w*|end it|end my life|hurt myself|harm myself|no point|hopeless|worthless|give up on life|dont want to live)\b'],
  topic='losing a job and worrying about rent',
  text="""
I am sorry. Losing work shakes a person in every way: money, routine, and the feeling of being useful. Feeling scared is a normal response to a real problem.

The Qur'an says that whoever keeps their duty to Allah will be given a way out, and provision from where they do not expect ({QR 65:2}, {QR 65:3}). That is not a reason to sit and wait; it is a reason you are allowed to breathe while you do the practical things.

A plan for this week:
1. Tell your landlord early, in writing, before the rent is late. Most will work something out with someone who has been honest.
2. Find out what help is owed to you: employment insurance or unemployment benefits, a severance or final pay, and any emergency aid. In Canada and the US you can dial 211 for community services and food banks.
3. Write your monthly must-pay list: rent, food, utilities, phone. Everything else can wait.
4. Tell one trusted person. Isolation makes this heavier. If a relative or the mosque community can help, let them. Zakat funds can help a person in need.
5. Send out job applications daily, even small ones, for a fixed time each day. A routine keeps you steady.

Keep your prayers, and ask Allah for ease in plain words. If it starts to feel like too much to carry, tell me, and we will talk about how you are doing. This is general information, not financial or legal advice.
""",
  review='Practical support and Qur\'an 65:2-3 reference; general advice; scholar/financial adviser should check.')

E('teen-bored-islam',
  m=[r'\b(?:teen\w*|my (?:son|daughter|kid|child)s?|youth|young people|my \d+ year old)\b.*\b(?:bored|boring|hates?|doesnt (?:care|want|like)|lost interest|leaving|left|abandon\w*|not interested|thinks? islam)\b.*\b(?:islam|religion|deen|prayer|mosque|quran|masjid)\b',
     r'\b(?:islam|religion|deen|mosque|masjid)\b.*\bis (?:boring|pointless|outdated)\b'],
  topic='a teenager who finds Islam boring',
  text="""
This is very common, and it is better to have the conversation than to not have it. A teenager who says it out loud is still talking to you.

- Listen first. Ask what is boring: the Arabic they cannot follow, the lectures, the rules, or the feeling that nobody answers their questions. You cannot fix what you have not heard.
- Do not argue them into belief. Tone matters more than the point you win. A calm "that is a fair question, let us find out" works better than a lecture.
- Give meaning before rules. Teens respond to why: purpose, justice, mercy, and stories of the Prophet ﷺ and the Companions, who were young people too.
- Let them ask hard questions, and say "I do not know, let us look it up" when you do not. That builds trust.
- Show what you believe in the way you live. They read you more than they read your words.
- Give them belonging: a good friend group, a youth circle, or a mentor they like. Many teens stay because of a person, not an argument.
- Do not turn every disagreement into a fight about faith. Keep the door open.

There is a youth section in the app with topics made for their age. This is general parenting information, not a fatwa.
""",
  go=['/academy/youth'],
  review='General parenting guidance; no scholarly rulings; scholar should check.')

E('arabic-hard-letters',
  m=[r'\b(?:pronounc\w*|say|sound|sounds|difference between|tell apart|confus\w*|different from|versus|vs)\b.*\b(?:daad|dhaad|dhad|ayn|ghayn|ghain|khaa|qaaf|qaf|taa|thaa|saad|seen|zaa|thaal|dhaal|haa)\b',
     r'\b(?:letter|letters)\b.*\b(?:daad|dhaad|dhad|ayn|ghayn|ghain|khaa|qaaf|qaf|thaa|saad|thaal|dhaal)\b'],
  x=[r'\balif\b', r'\bhamz\w*\b'],
  topic='pronouncing the harder Arabic letters',
  text="""
A few Arabic sounds do not exist in English, so here are the ones that trip people up. A teacher who can hear you is still the best fix.

- ث (thaa): like "th" in think. ذ (thaal): like "th" in this. ظ (dhaa): a heavy version of ذ, with the mouth rounded.
- س (seen): a plain "s". ص (saad): a heavy "s", with the back of the tongue raised and the lips rounded.
- ت (taa): a plain "t". ط (taa, heavy): a heavy "t", deeper and fuller.
- د (daal): a plain "d". ض (daad): a heavy "d" made with the side of the tongue pressing the upper side teeth; it is the letter Arabic is named for.
- ح (haa): a breathy "h" from the middle of the throat, like fogging a mirror. خ (khaa): a rough "h", like the "ch" in Scottish loch.
- ع (ayn): a squeeze in the throat with a voiced sound; there is no English letter for it. غ (ghayn): like gargling softly, a bit like the French "r".
- ق (qaaf): a "k" made further back in the throat. ك (kaaf): the ordinary "k".

The "heavy" letters (ص ض ط ظ ق خ غ) make the vowels next to them deeper. In the School of Letters, each letter has its sound, and the lessons let you hear it again.
""",
  go=['/academy/letters'],
  review='Plain-English description of Arabic letter sounds; approximate by nature; a qualified teacher should check.')

E('arabic-everyday-phrases',
  m=[r'\bhow (?:do|can|would) (?:i|you|we) say\b.*\b(?:in arabic)\b',
     r'\b(?:thank you|thanks|hello|goodbye|welcome|sorry|please|good morning|good night|how are you|excuse me|congratulations)\b.*\b(?:in arabic|arabic word|arabic phrase)\b',
     r'\barabic (?:word|words|phrase|phrases) for\b'],
  x=[r'\b(?:dua|prayer|salah|shahada\w*|adhan|iqama|quran|surah|ayah|bismillah|allahu akbar)\b'],
  topic='everyday Arabic phrases',
  text="""
A few everyday Arabic words. The accent and the phrases change a little from country to country.

- Peace be upon you: as-salamu alaykum. The reply: wa alaykum as-salam.
- Hello: marhaba. Welcome: ahlan wa sahlan.
- Thank you: shukran. A fuller thanks, between Muslims: jazak Allahu khayran (may Allah reward you with good).
- You are welcome: afwan.
- Please: min fadlak (to a man), min fadlik (to a woman).
- Sorry: ana asif (man), ana asifa (woman).
- How are you: kayfa haluk (to a man), kayfa haluki (to a woman). Reply: alhamdulillah, bikhayr.
- Good morning: sabah al-khayr. Reply: sabah an-nur.
- Goodbye: ma'a as-salama.
- If Allah wills: insha Allah. What Allah has willed: masha Allah.

The Arabic Language school in Wasia Academy builds more phrases, a few words at a time.
""",
  go=['/academy/arabic-language'],
  review='Common standard Arabic phrases; dialect varies; a qualified teacher should check.')

E('quran-read-faster',
  m=[r'\b(?:read\w*|recit\w*)\b.*\b(?:quran|qur an|koran|arabic)\b.*\b(?:slow\w*|faster|fluen\w*|fluent|speed\w*|improve|smoother)\b',
     r'\b(?:slow\w*|faster|fluen\w*)\b.*\b(?:read\w*|recit\w*)\b.*\b(?:quran|qur an|koran|arabic)\b',
     r'\b(?:improve|better)\b.*\b(?:my )?(?:quran )?(?:reading|recitation)\b'],
  topic='reading the Qur\'an faster and more smoothly',
  text="""
Speed comes from steady repetition, not from trying to go fast. Here is what works:

- Read a little every day. Ten to fifteen minutes each day beats an hour once a week.
- Repeat the same page for a few days. Your eye and mouth learn the patterns, and the second and third reading feel much smoother.
- Listen, then read along. Follow the same reciter, ayah by ayah, at a steady pace, then try without the audio.
- Accuracy first, then speed. Fast reading that is wrong sets wrong habits. Slow down on the letters you mix up.
- Know the patterns. Once you learn the short and long vowels, the joining rules, and the madd, most words stop being new.
- Use your finger or a line guide to keep your place.
- Learn the common words of the Qur'an. You will recognise them quickly, which speeds up reading.
- Recite to a teacher now and then, who will spot what you cannot hear yourself.

The Recitation course in the Academy explains the tajweed rules in short cards. This is general information, not a fatwa.
""",
  go=['/academy/recitation'],
  review='General reading-fluency advice; no rulings; a qualified teacher should check.')

E('recitation-check-correct',
  m=[r'\b(?:how|can)\b.*\b(?:know|check|sure|tell|confirm)\b.*\b(?:my )?(?:recitation|reading|tajweed|pronunciation)\b.*\b(?:correct|right|proper|good|mistake\w*|wrong)\b',
     r'\b(?:is|are)\b.*\bmy (?:recitation|reading|tajweed|pronunciation)\b.*\b(?:correct|right|good|proper)\b',
     r'\b(?:correct|check|fix)\b.*\bmy (?:recitation|tajweed|pronunciation)\b'],
  topic='checking whether your recitation is correct',
  text="""
The honest answer is that an app cannot hear you, and a screen cannot tell you. The best check is a person:

- Recite to a qualified teacher, in person or online. This is how the Qur'an has been passed on for centuries, and a teacher hears things you cannot.
- If you cannot find a teacher right away, record yourself and play it next to a good reciter reading the same ayah. Compare the length of the vowels, the heavy and light letters, and the places where you stop.
- Learn the tajweed rules one by one, and check each rule in what you read.
- Common slips to listen for: a light letter made heavy, a short vowel made long, a letter swallowed at the end of a word.
- Stay patient. Learning to recite is not a test you pass once.

The Academy has short tajweed cards. Ask your local mosque for a teacher if you can. This is general information, not a fatwa.
""",
  go=['/academy/recitation'],
  review='Advice to recite to a teacher; no rulings; a qualified teacher should check.')

E('app-blind-read-aloud',
  m=[r'\b(?:blind|visually impaired|low vision|vision (?:problems?|impairment|loss)|screen reader|talkback|voiceover)\b',
     r'\b(?:app|hadi|wasia)\b.*\bread\w* (?:it )?(?:aloud|out loud|to me)\b',
     r'\bcan(?:t| not)? (?:you|it|the app) read\b.*\bto me\b'],
  topic='using the app without reading the screen',
  text="""
Yes, a lot of it can be heard. Here is what the app can do today:

- Hadi's answers have a listen button.
- Wasia reads her lessons aloud, and the letter lessons play each sound.
- The Qur'an screen plays recitation audio for each ayah, and you can download a reciter to listen without a connection.
- Some screens, such as the Ramadan fasting log, also describe what is on them in words for a screen reader.

I cannot promise that every screen works well with a screen reader yet. If one does not, please tell us with the Report button, so it can be fixed. Text size is in Settings too.
""",
  go=['/settings'],
  review='States current accessibility features plainly and flags the limits; no religious claims.')

E('app-text-size',
  m=[r'\b(?:text|font|writing|print)\b.*\b(?:too small|tiny|smaller than|bigger|larger|hard to read|cant read|increase|enlarge)\b',
     r'\b(?:make|increase|enlarge)\b.*\b(?:text|font|writing)\b.*\b(?:bigger|larger|size)\b',
     r'\b(?:cant|hard to|difficult to) (?:see|read)\b.*\b(?:text|screen|words|small)\b'],
  topic='making the text bigger',
  text="""
You can make the text bigger in Settings: open Language and Voice, and use the text-size option. It applies across the app.

If the screen still feels too busy, there is also an Elder home, which is a simpler layout. You can switch to it from Settings.
""",
  go=['/settings'],
  review='App help; no religious claims.')

E('quran-nonmuslims-read',
  m=[r'\b(?:non muslims?|nonmuslims?|non believers?|someone who is not (?:a )?muslim|christian|jewish|atheist|my (?:non muslim )?(?:friend|colleague|neighbou?r))\b.*\b(?:read|touch|hold|recit\w*|listen|study|learn)\b.*\b(?:quran|qur an|koran)\b',
     r'\b(?:can|may|allowed|should)\b.*\bnon muslims?\b.*\b(?:quran|qur an|koran)\b'],
  topic='non-Muslims reading the Qur\'an',
  text="""
Yes. The Qur'an calls itself guidance for all people ({QR 2:185}), and Muslims have shared it with anyone who wants to understand it.

- Reading a translation, listening to recitation, and studying the Qur'an are welcome.
- Scholars differ on a non-Muslim touching the printed Arabic mushaf. Many ask that it be handled with respect, and some prefer that it be given as a translation. The respect matters more than the wording.
- If you are sharing it with a friend, a translation with a good introduction is a gentler start than the Arabic alone.

The Qur'an reader in this app shows each ayah with an English translation, so anyone can begin there. This is general information, not a fatwa.
""",
  go=['/quran'],
  review='Qur\'an 2:185 reference (no quote); touching the mushaf is a difference of scholarly opinion, stated as such; scholar should check.')

E('prayer-delay-habit',
  m=[r'\b(?:keep|always|often|constantly|usually)\b.*\b(?:delay\w*|postpon\w*|putting off|put off|miss\w*|late)\b.*\b(?:prayers?|salah|salat|fajr)\b',
     r'\bprocrastinat\w*\b.*\b(?:prayer|salah|salat)\b',
     r'\bcant (?:pray|keep up) (?:on time|consistently|regularly)\b',
     r'\b(?:struggl\w*|hard)\b.*\bpray\w* on time\b'],
  topic='praying on time after a habit of delaying',
  text="""
This is one of the most common struggles, and the fix is usually a small system, not more guilt.

- Start with one prayer, not five. Pick the one that is easiest, and pray it at the start of its time for two weeks before you add another.
- Tie it to something that already happens. Pray right after you wake, before lunch, or when you get home.
- Do wudu the moment the adhan sounds. Once you are in wudu, the prayer is half done.
- Use the prayer-times alerts, and set them a few minutes before the time ends, not only at the start.
- Keep the prayer short and simple on hard days. A short prayer on time is better than a perfect one that never happens.
- Find a prayer partner, a friend or family member you text when you have prayed.
- If you miss one, pray it as soon as you remember, then carry on. Do not let one miss turn into a week.

Allah is kind to the person who keeps trying, and the door to begin again is always open. This is general information, not a fatwa.
""",
  review='Habit advice; missed prayers are made up when remembered (standard); scholar should check.')

E('wasia-first-steps',
  m=[r'\b(?:what|where)\b.*\b(?:do|start|begin|go)\b.*\b(?:first|begin)\b.*\b(?:wasia|academy)\b',
     r'\bwasia academy\b.*\b(?:start|begin|first|where to|how to use)\b',
     r'\b(?:new|first time)\b.*\b(?:wasia|academy)\b'],
  topic='where to start in Wasia Academy',
  text="""
Here is a gentle order, which works for children and adults.

1. The School of Letters: start with Lesson 1, Alif, and go a few minutes at a time. Wasia says each sound, and the Trace it page lets you write the letter.
2. The From zero to the Qur'an road shows every step, from letters to reading, to short surahs, to the whole Qur'an, and marks where you are.
3. Short surahs: the Hifz Planner and the Juz Amma track help you learn the last part of the Qur'an a little each day.
4. Tajweed: the Recitation course explains how to make each sound properly.
5. Meaning: the Quranic Arabic word deck and the Arabic Language school help you understand what you recite.

Go slowly, a few minutes daily. A parent or a teacher beside you makes it better.
""",
  go=['/academy/road'],
  review='App orientation; no religious claims.')

E('arabic-grammar-start',
  m=[r'\b(?:learn\w*|study\w*|start\w*|begin\w*)\b.*\barabic\b.*\bgrammar\b',
     r'\b(?:learn\w*|study\w*|start\w*)\b.*\bgrammar\b.*\barabic\b',
     r'\b(?:nahw|sarf|nahu|sarfs?)\b'],
  topic='starting Arabic grammar',
  text="""
Grammar is easier when you already read and know some words, so the order helps:

1. Read the letters and vowels comfortably first (the School of Letters).
2. Learn the most common words of the Qur'an. A small set of words appears again and again, and knowing them makes sentences start to make sense. The Quranic Arabic deck in the Academy is built for this.
3. Then begin grammar in small steps: the noun and the verb, the simple sentence, what the endings tell you, and how words join.
4. Read and listen to short, familiar passages, and notice each rule in real text.
5. If you can, follow a course with a teacher. Grammar is where a guide saves the most time.

The Arabic Language school in the Academy has short lessons to begin with. This is general learning advice.
""",
  go=['/academy/arabic-language'],
  review='Learning-path advice; no rulings; a qualified teacher should check.')

E('teach-toddler-allah',
  m=[r'\b(?:teach\w*|tell\w*|explain\w*|show\w*)\b.*\b(?:toddler|[2-5] ?(?:year|yr)s? ?old|young child|small child|preschool\w*|little one)\b.*\b(?:allah|god|islam|quran|dua|faith)\b',
     r'\b(?:toddler|[2-5] ?(?:year|yr)s? ?old)\b.*\b(?:allah|god)\b'],
  topic='teaching a very young child about Allah',
  text="""
At two to five, a child learns Allah through warmth, words and habits, not through explanations. Keep it simple and loving.

- Say "Allah made..." about what they see: the tree, the rain, the animals, their own hands.
- Let them hear that Allah loves them and is always with them.
- Make a few short words part of daily life: bismillah before eating, alhamdulillah after, and "thank you, Allah" at bedtime.
- Teach one very short dua at a time, and let them copy you.
- Play them the Qur'an softly, and short surahs, even before they can say them.
- Tell stories of the prophets and kind animals, in a few sentences, with a happy ending.
- Let them stand next to you in prayer.
- Skip hard topics like the Hereafter's fears for now. Their heart should feel safe first.

The Kids section has short stories, songs, and lessons for this age. This is general parenting advice.
""",
  go=['/kids'],
  review='Age-appropriate parenting advice; no rulings; scholar should check.')

E('dua-for-deceased-parent',
  m=[r'\b(?:dua|make dua|supplicat\w*|what (?:can|should|do) i (?:say|recite|read|ask))\b.*\b(?:for|to)\b.*\b(?:my|the)\b.*\b(?:mother|mom|mum|father|dad|parents?|deceased|dead|late|passed|grandm\w*|grandf\w*|husband|wife|brother|sister)\b',
     r'\b(?:passed away|passed on|died|dead|deceased|late)\b.*\b(?:dua|supplicat\w*|pray for|recite for)\b'],
  x=[r'\b(?:funeral|janazah|janaza|burial|wash\w*|shroud)\b'],
  topic='a dua for someone who has died',
  text="""
I am sorry for your loss. May Allah have mercy on her and on you.

You can make dua for the one who has died at any time, in any words. Ask Allah to forgive them, to have mercy on them, to make their grave wide and full of light, and to give them the highest place in Jannah. The Prophet ﷺ taught this kind of dua in the funeral prayer.

For your parents, the Qur'an teaches a dua: {QR 17:24}. It is for the living and the dead.

Other ways to help them:
- Sadaqah on their behalf, such as feeding someone, giving to a well or a school. Many scholars say the reward reaches them.
- Continue any good they left: a charity they supported, a child you raise well, knowledge you share.
- Recite and give the reward to them if you wish. Scholars differ on whether the reward for recitation reaches them, and many allow it.
- Keep their friends and relatives close.

And let yourself grieve. If you want to talk about her, I am here to listen. This is general information, not a fatwa.
""",
  go=['/academy/hisn'],
  review='Standard duas for the deceased and parents; the reward of recitation is a difference of opinion, stated as such; scholar should check.')

E('noorani-qaida-what',
  m=[r'\b(?:noorani|nurani|nooraniyah|noorani|nuraniyah|madani|yassarnal|iqra)\b.*\b(?:qaida|qaidah|qaeda|qa ida|book|primer|method)\b', r'\bwhat (?:is|are) (?:the )?(?:noorani|nurani|qaida|qaidah)\b', r'\b(?:qaida|qaidah|qaeda)\b'],
  topic='Noorani Qaida',
  text="""
The Noorani Qaida is a short primer that many Muslims use to learn to read the Qur'an from zero. It goes in a fixed order: the Arabic letters and their sounds, the short vowels, the long vowels, sukun (no vowel), shaddah (a doubled letter), tanween, and how letters join into words. After it, a learner reads the Qur'an itself.

The School of Letters in Wasia Academy follows the same order, in short lessons with the sound of each letter, an exam at the end of each unit, and a "Trace it" page for writing. The From zero to the Qur'an road shows where each step sits. A teacher who can hear you is still the best check on your sounds. This is general information, not a fatwa.
""",
  go=['/academy/letters'],
  review='Describes the usual order of the Qaida primers in general terms; no source claims; scholar should check.')

E('learn-arabic-too-late',
  m=[r'\b(?:too (?:late|old)|am i (?:too )?old|at my age|late (?:to|in life to))\b.*\b(?:learn\w*|read\w*|start\w*|begin\w*|memori[sz]\w*)\b.*\b(?:arabic|quran|qur an|koran|hifz|tajweed)\b', r'\b(?:i am|im|i m) \d{2}\b.*\b(?:cant|can t|cannot|dont|do not|never)\b.*\b(?:read|learn|write)\b.*\b(?:arabic|quran)\b', r'\b(?:arabic|quran|qur an)\b.*\b(?:too late|too old)\b'],
  topic='learning Arabic and the Qur\'an as an adult',
  text="""
It is not too late. Many people begin to read Arabic as adults, in their fifties, sixties and beyond, and they do it the same way a child does: a few minutes a day, letter by letter, then the vowels, then words.

The Prophet (peace be upon him) gave good news to the one who finds it hard. {H bukhari:4937|The one who recites the Qur'an skilfully will be with the noble angels, and the one who recites it with difficulty, stumbling over it, will have a double reward}

Start with the School of Letters. The lessons are short and there is no test you have to pass to begin. Go slowly and repeat. If you can, read aloud to someone who reads well. This is general information, not a fatwa.
""",
  go=['/academy/letters'],
  review='Bukhari 4937 on the one who recites with difficulty; encouragement only; scholar should check.')

E('arabic-vowels-harakat',
  m=[r'\b(?:fatha|fathah|kasra|kasrah|damma|dammah|harakat|harakah|tashkeel|tashkil)\b', r'\b(?:arabic|quran)\b.*\b(?:vowels?|short vowels?|diacritics?|marks? above (?:or|and) below)\b', r'\b(?:what are|explain|teach me)\b.*\b(?:sukun|sukoon|shaddah|shadda|tanween|tanwin)\b'],
  topic='Arabic vowels and marks',
  text="""
Arabic letters are mostly consonants. Small marks tell you how to say them:

- Fatha, a small slanted line above a letter: the short "a" sound.
- Kasra, a small slanted line below: the short "i" sound.
- Damma, a small curl above: the short "u" sound.
- Sukun, a small circle above: no vowel, the letter stops.
- Shaddah, a small "w" shape above: the letter is doubled.
- Tanween, a doubled mark at the end of a word: an "n" sound added to the vowel.

Three long vowels stretch a sound: alif after a fatha, yaa after a kasra, and waw after a damma.

The School of Letters teaches each one in its own short lesson, with examples taken from the Qur'an. This is general information, not a fatwa.
""",
  go=['/academy/letters'],
  review='Standard Arabic reading rules, no source claims; scholar should check.')

E('how-long-finish-quran',
  m=[r'\b(?:how (?:long|many (?:days|months|weeks))|how (?:fast|quickly)|time)\b.*\b(?:finish\w*|complet\w*|khatm\w*|read\w*)\b.*\b(?:whole |entire |full )?(?:quran|qur an|koran)\b', r'\b(?:finish\w*|complet\w*|khatm\w*)\b.*\b(?:quran|qur an|koran)\b.*\b(?:in (?:a|one) (?:month|year|week)|how long|how many (?:pages|days)|per day|a day)\b', r'\bhow many pages (?:a|per) day\b.*\b(?:quran|khatm\w*|finish\w*)\b'],
  topic='how long it takes to finish reading the Qur\'an',
  text="""
The Qur'an in the usual printed copy is about 604 pages in 30 parts (juz). How long it takes is your choice:

- 20 pages a day (one juz): about 30 days. Many people do this in Ramadan, for example 4 pages after each of the five prayers.
- 10 pages a day: about 2 months.
- 2 pages a day: about 10 months.
- 1 page a day: about 20 months.

A small amount every day is better than a large amount now and then. If you are still learning to read, do the letters first; reading with the wrong sounds does not help you. The Qur'an reader in the app keeps your place. This is general information, not a fatwa.
""",
  go=['/quran'],
  review='Arithmetic from a 604-page copy; no hadith cited; scholar should check.')

E('teach-child-quran-start',
  m=[r'\b(?:teach\w*|start\w*|begin\w*|introduc\w*)\b.*\b(?:my |our )?(?:child|kid|son|daughter|toddler|little one|\d+ ?(?:year|yr)s? old)\b.*\b(?:quran|qur an|koran|arabic|letters)\b', r'\b(?:child|kid|son|daughter)\b.*\b(?:start|begin|first steps?)\b.*\b(?:quran|qur an|arabic|reading)\b', r'\bhow (?:do|can|should) i (?:teach|help) my (?:child|kid|son|daughter)\w* (?:to )?(?:read|learn|memori[sz]e)\b.*\b(?:quran|qur an|koran|arabic|surahs?|letters)\b'],
  topic='starting a child on the Qur\'an',
  text="""
A gentle order that works for most children:

1. Let them hear it first. Play a short surah in a clear voice while they play, and say it with them.
2. Teach the letters as a game: the shape, the name, the sound, one or two a week.
3. Add the short vowels, then read short words.
4. Learn the last short surahs by heart, a line at a time, starting with Al-Fatihah.
5. Find a teacher who is kind and patient, and keep lessons short. Praise the effort.

The School of Letters is built for this, with short lessons, and you can choose which child is learning. The Child track in the Academy has the short surahs. This is general information, not a fatwa.
""",
  go=['/academy/letters'],
  review='General teaching order; no hadith cited; scholar should check.')

E('alif-hamza-difference',
  m=[r'\b(?:difference|different|diff)\b.*\b(?:alif|alef|aleph)\b.*\b(?:hamza|hamzah)\b', r'\b(?:alif|alef)\b.*\b(?:and|or|vs|versus)\b.*\b(?:hamza|hamzah)\b', r'\bwhat is (?:a |the )?(?:hamza|hamzah)\b'],
  topic='alif and hamza',
  text="""
Alif is a letter. It is the first letter of the alphabet and usually stands for a long "aa" sound.

Hamza is a stop in the throat, like the pause in "uh-oh". It is written with a small sign that looks like a tiny "ع". It can sit on an alif, on a waw, on a yaa, or on its own on the line, and its seat depends on the vowels around it.

So you can think of alif as a letter of sound, and hamza as the catch in the throat that often sits on it. The School of Letters has a lesson on alif and the long vowels. This is general information, not a fatwa.
""",
  go=['/academy/letters'],
  review='Standard Arabic orthography; no source claims; scholar should check.')

E('surahs-to-memorize-first',
  m=[r'\b(?:which|what)\b.*\b(?:surahs?|suras?|chapters?|verses?)\b.*\b(?:first|start|begin|beginner|easiest|short)\b.*\b(?:memori[sz]\w*|learn\w*|hifz)\b', r'\b(?:which|what)\b.*\b(?:surahs?|suras?|chapters?)\b.*\b(?:memori[sz]\w*|learn\w*|hifz)\b.*\b(?:first|start|begin|beginner|easiest)\b', r'\b(?:memori[sz]\w*|hifz|learn\w*)\b.*\b(?:which|what)\b.*\b(?:surahs?|suras?)\b.*\b(?:first|start|begin|easiest)\b', r'\b(?:where|how)\b.*\b(?:start|begin)\b.*\b(?:memori[sz]\w*|hifz)\b'],
  topic='which surahs to memorise first',
  text="""
A common order is to begin with what you already say in prayer and then the short surahs at the end of the Qur'an (Juz Amma):

- Al-Fatihah first, because it is in every unit of prayer.
- Then Al-Ikhlas, Al-Falaq and An-Nas, which are short.
- Then Al-Kawthar, Al-Asr, Al-Kafirun, An-Nasr and Quraysh.
- Then keep going backwards through Juz Amma, from the short ones to the longer.

Go a line at a time, say it aloud, and review yesterday's before adding a new line. The Hifz Planner in the Academy builds a small daily plan with review built in. Having a teacher hear you is the surest way to keep the sounds right. This is general information, not a fatwa.
""",
  go=['/academy/hifz'],
  review='Common memorisation order; no source claims; scholar should check.')

E('how-learn-write-arabic',
  m=[r'\b(?:learn\w*|teach\w*|practi[sc]\w*|how)\b.*\b(?:write|writing|handwriting|calligraphy|trace|tracing)\b.*\b(?:arabic|letters?|alphabet|quran)\b', r'\b(?:arabic|letters?)\b.*\b(?:handwriting|writing practice|trace|tracing)\b', r'\bwhere\b.*\b(?:write|writing)\b.*\barabic\b'],
  topic='learning to write Arabic',
  text="""
Open any letter lesson in the School of Letters and tap "Trace it". You can trace the letter alone, at the start of a word, in the middle and at the end, because Arabic letters change shape inside a word. When you are ready, tap "Write from memory" to hide the guide and write it yourself. Nothing is scored or saved.

A good way to practise: say the letter's name as you write, then write it in each position, then write a short word made of letters you know. Writing by hand with a pen on paper helps it stay in your memory. This is general information, not a fatwa.
""",
  go=['/academy/letters/lesson/letters-02'],
  review='Describes app features and a general practice method; scholar should check.')

E('dua-before-eating',
  m=[r'\b(?:dua|du a|supplication|what (?:do|should) i say)\b.*\b(?:before|when|while|after)\b.*\b(?:eat\w*|meal|food|drink\w*)\b', r'\b(?:before|when|while) (?:i )?(?:eat\w*|start\w* (?:to )?eat|having (?:a )?meal)\b.*\b(?:say|dua|bismillah)\b', r'\bbismillah\b.*\b(?:eat\w*|food|meal)\b'],
  x=[r'\bafter (?:i )?(?:eat|eating|finish)'],
  topic='dua before eating',
  text="""
Before you eat, say Bismillah ("In the name of Allah"). If you forget at the start, say Bismillah fi awwalihi wa akhirihi ("In the name of Allah at its beginning and its end") when you remember.

The Prophet (peace be upon him) taught a young boy the manners of eating: mention the name of Allah, eat with your right hand, and eat from what is in front of you ({H bukhari:5376|The Prophet told a boy to mention Allah's name, eat with his right hand and eat from what is nearest to him}).

After eating it is a sunnah to praise Allah, for example by saying Alhamdulillah. The Dhikr and Du'a section of the app has the wording for eating, drinking and other everyday moments. This is general information, not a fatwa.
""",
  go=['/adhkar'],
  review='Bismillah before eating; Abu Dawud wording for forgetting not cited; scholar should check.')

E('sunnah-sleep',
  m=[r'\b(?:sunnah|sunna|islamic|prophets?|prophet muhammad)\b.*\b(?:way|manners?|etiquette|routine|adab)\b.*\b(?:sleep\w*|bed|night)\b', r'\b(?:sleep\w*|bedtime|going to bed)\b.*\b(?:sunnah|sunna|etiquette|adab|what (?:do|should) i (?:say|do)|dua)\b', r'\b(?:dua|supplication|what to say)\b.*\b(?:before|when)\b.*\b(?:sleep\w*|bed)\b'],
  topic='sunnah manners of sleeping',
  text="""
The Prophet (peace be upon him) taught a simple routine for going to bed:

- Make wudu as you would for prayer, then lie on your right side, and say the dua of submission to Allah that he taught ({H bukhari:247|The Prophet told Al-Bara to make wudu as for prayer, lie on his right side and say a dua handing his affairs over to Allah}).
- The short words many Muslims say are "Bismika Allahumma amutu wa ahya" (In Your name, O Allah, I die and I live), and on waking "Alhamdu lillahi alladhi ahyana ba'da ma amatana wa ilayhin-nushur" (Praise be to Allah who gave us life after causing us to die, and to Him is the resurrection).
- Recite Ayat al-Kursi and the last verses of Surah al-Baqarah, and Surahs al-Ikhlas, al-Falaq and an-Nas, as many Muslims do, from the well-known reports.
- Keep your last words a remembrance of Allah.

You can find the wording, Arabic and meaning of the before-sleep dua in Dhikr and Du'a. This is general information, not a fatwa.
""",
  go=['/academy/hisn'],
  review='Wudu, right side and dua from Bukhari 247; other sleep adhkar are noted as well-known reports; scholar should check.')

E('how-funeral-prayer',
  m=[r'\b(?:how|steps?|way)\b.*\b(?:perform|pray|do|offer|make|read)\b.*\b(?:funeral|janazah|janaza|janazeh|jenazah)\b.*\b(?:prayer|salah|salat)?\b', r'\b(?:funeral|janazah|janaza|jenazah)\b.*\b(?:prayer|salah|salat)\b.*\b(?:how|steps?|perform|pray|do)\b', r'\bhow (?:do|to|can i|should i) (?:pray|perform|offer|do) (?:the |a )?(?:funeral|janazah|janaza)\b'],
  x=[r'\b(?:janazah|janaza|janazeh|jenazah|child|baby)\b'],
  topic='how to pray the funeral prayer',
  text="""
The funeral prayer (salat al-janazah) is a prayer for the one who has died. It is prayed standing, with no bowing or prostration, and usually in congregation after the Dhuhr or other prayer.

The usual way, with four takbirs:
1. Make the intention, and say the first takbir (Allahu akbar). Many recite Surah al-Fatihah.
2. Second takbir, then send blessings on the Prophet (the salawat, as in the tashahhud).
3. Third takbir, then make dua for the deceased and for all the Muslims.
4. Fourth takbir, wait a moment, then give the salam to the right (and the left in many schools).

The Prophet (peace be upon him) prayed for An-Najashi when he died, and said four takbirs ({H bukhari:1245|The Prophet informed people of the death of An-Najashi, lined them up and said four takbirs}).

Schools differ on small points, such as reciting al-Fatihah aloud or quietly and the exact dua. The Funeral Prayer guide in the app has the steps and the words, and a scholar can advise on your school. This is general information, not a fatwa.
""",
  go=['/huda/guide?id=huda-janazah-prayer'],
  review='Four takbirs from Bukhari 1245; details differ by school; scholar should check.')

E('how-deal-anger',
  m=[r'\bhow (?:do|can|should|to) (?:i )?(?:deal with|control|stop|handle|manage|overcome|calm|get over)\b.*\b(?:anger|angry|temper|rage)\b', r'\b(?:anger|temper)\b.*\b(?:islam\w*|sunnah|advice|tips|control|controlling)\b', r'\bi (?:get|am|always get|become|keep getting) (?:so |too |very )?(?:angry|mad|furious)\b.*\b(?:what|how)\b'],
  topic='dealing with anger',
  text="""
Anger is a human feeling, and Islam teaches ways to handle it without harm.

- The Prophet (peace be upon him) said the strong person is not the one who beats others, but the one who controls himself in anger ({H bukhari:6114|The Prophet said the strong one is the person who controls himself while angry}).
- Say "A'udhu billahi minash-shaytanir-rajim" (I seek refuge in Allah from the accursed devil), as he taught.
- Stay silent or walk away when you feel you may say something you will regret. Many scholars add: if you are standing, sit; if sitting, lie down; and make wudu, since water cools the heat of anger.
- Remember that Allah praises those who swallow their anger and forgive people ({QR 3:134}).
- Later, when you are calm, talk about what made you angry, and say sorry to anyone you hurt.

If anger is often out of control or leads to hurting someone, speak to a counsellor as well as a trusted elder; that is a sign of strength. This is general information, not a fatwa.
""",
  review='Bukhari 6114; sit/lie down and wudu are from weaker reports, so stated as what many scholars add; scholar should check.')

E('khushu-focus-prayer',
  m=[r'\b(?:concentrat\w*|focus\w*|distract\w*|mind wander\w*|khushu|khushoo|attention)\b.*\b(?:prayer|salah|salat|namaz)\b', r'\b(?:prayer|salah|salat|namaz)\b.*\b(?:concentrat\w*|focus\w*|distract\w*|mind wander\w*|khushu|khushoo)\b', r'\bhow (?:do|can|to) i (?:focus|concentrate|be present)\b.*\b(?:prayer|salah|salat)\b'],
  x=[r'\b(?:anxiety|panic|panic attacks?|doubt\w*)\b'],
  topic='focus and khushu in prayer',
  text="""
A wandering mind in prayer happens to nearly everyone. Allah praises the believers who are humble in their prayer ({QR 23:1-2}), and you can train toward it step by step:

- Prepare: make wudu calmly, go early, put your phone away, and pray somewhere quiet and clean. Do not pray while you badly need the toilet or when food is ready and you are hungry.
- Know what you are saying: learn the meaning of al-Fatihah and the short surahs you recite, and say them slowly.
- Pray as if it is your last prayer, and remember you are standing before Allah.
- Vary the surahs you recite so the words stay fresh.
- When your mind drifts, gently bring it back without anger; the effort itself is rewarded.
- Keep a short dua after the prayer, and slow down the movements.

Praying well is a lifetime skill. If the worries are heavy or constant, it can also help to talk to someone you trust. This is general information, not a fatwa.
""",
  review='Tips for khushu, Qur\'an 23:1-2; scholar should check.')

E('woman-pray-no-hijab-home',
  m=[r'\b(?:woman|women|girl|female|she|i)\b.*\b(?:pray\w*|prayer|salah|salat)\b.*\b(?:without|no|not wearing|take off|remove)\b.*\b(?:hijab|scarf|headscarf|head cover\w*|khimar|covering)\b.*\b(?:home|alone|inside|house|room|private)\b', r'\b(?:pray\w*|prayer|salah)\b.*\b(?:home|alone|house|room)\b.*\b(?:without|no)\b.*\b(?:hijab|scarf|headscarf|khimar|covering)\b', r'\bdo i (?:need|have) to (?:wear|cover|put on)\b.*\b(?:hijab|scarf|headscarf|khimar)\b.*\b(?:pray\w*|prayer|salah|salat)\b'],
  topic='praying without a headscarf at home',
  text="""
This is about the covering needed in prayer itself, which is different from the hijab worn in front of men outside the family.

- Most scholars say a woman's covering in prayer applies even when she is alone at home, because it is a condition of the prayer, between her and Allah. Covering her hair and body (everything except her face and hands, and in the Hanafi view also her feet) is required for the prayer to be valid.
- Some scholars are more lenient about small uncovered parts, such as a little hair by accident or the feet, and a few allow a woman to pray without a scarf if nothing else is available, but the majority position is to cover.
- If you find you prayed with your hair uncovered, ask a scholar about whether to repeat it; many say to repeat if you knew and the time is still there, and do not worry if you did not know.

Hijab outside prayer is a separate question. Ask a scholar you trust about your school's position. This is general information, not a fatwa.
""",
  review='Covering in prayer; schools differ; scholar should check.')

E('makeup-and-prayer',
  m=[r'\b(?:makeup|make-up|cosmetics?|foundation|lipstick|mascara|eyeliner|kohl|lip ?gloss)\b.*\b(?:wudu|prayer|pray\w*|salah|salat|ablution)\b', r'\b(?:wudu|prayer|pray\w*|salah|salat|ablution)\b.*\b(?:makeup|make-up|cosmetics?|foundation|lipstick|mascara)\b'],
  topic='makeup and nail polish with wudu and prayer',
  text="""
Makeup does not break your prayer, but it can affect your wudu.

- Wudu needs water to reach the skin of the face, hands and arms. Anything that forms a waterproof layer on the skin, such as thick foundation, waterproof makeup or nail polish, stops the water and makes the wudu invalid, so remove it or avoid it when you want to pray.
- Makeup that lets water through (most powder, and products that wash off with water) does not block wudu. If you are not sure, wipe the area with a wet cloth and check that the water reaches the skin.
- Lipstick and lip balm: rinse the mouth, and if a thick layer sits on the lips many scholars advise removing it.
- Some women make wudu first and then put makeup on, as long as they keep their wudu. Others choose to pray first and apply makeup after.
- Nail polish is the most discussed example: most scholars say it must be removed for wudu to be valid, while breathable "halal" nail products are sold for this reason. Some scholars treat the issue differently for women during their period.

A scholar can help with your exact products. This is general information, not a fatwa.
""",
  review='Barrier rule for wudu; schools differ on details; scholar should check.')

E('plastic-surgery-ruling',
  m=[r'\b(?:plastic surgery|cosmetic surgery|nose job|rhinoplasty|botox|fillers?|lip fillers?|breast (?:implant|augmentation|reduction)|face ?lift|liposuction|tummy tuck|cosmetic procedure)\b'],
  topic='plastic and cosmetic surgery',
  text="""
Scholars divide this into two kinds of surgery.

- Corrective and medical surgery is allowed: repairing an injury, a burn, a birth defect or something that causes real harm or pain, restoring normal function, or removing something that is a genuine deformity. The Prophet (peace be upon him) encouraged treatment, and said Allah has made a cure for every disease ({H bukhari:5678|The Prophet said Allah has created a treatment for every disease He created}).
- Purely cosmetic surgery to change your natural looks is where scholars differ. Many say it is not allowed when it only chases beauty standards, because it changes what Allah created ({QR 4:119}) and carries surgical risk; they point to the warning against altering the body for beauty, such as the tattooing and the spacing of teeth mentioned in the reports ({H bukhari:5931|Allah cursed women who tattoo, who remove their face hair, and who create a gap between their teeth to look beautiful}). Some scholars allow light procedures with a real psychological need and a safe doctor.
- Risk matters: you are trusted with your body, so unnecessary risk is a problem in itself.

Because the answer depends on the procedure and your reason, ask a trusted scholar and a doctor. This is general information, not a fatwa.
""",
  review='Corrective vs cosmetic; scholars differ; Bukhari 5678 and 5931; scholar should check.')

E('how-to-thank-allah',
  m=[r'\bhow (?:do|can|should|to) (?:i )?(?:thank|show gratitude|be grateful|show thanks|express gratitude)\b.*\b(?:allah|god|lord)\b', r'\bhow (?:do|can) (?:i|we) (?:be|become|show) (?:more )?(?:grateful|thankful)\b', r'\b(?:ways?|ways to|how to)\b.*\b(?:shukr|gratitude|thankful|thanking allah)\b'],
  topic='how to thank Allah',
  text="""
Thankfulness (shukr) to Allah has three parts: the heart, the tongue and the body.

- The heart: recognise that every blessing, big or small, is from Allah.
- The tongue: say Alhamdulillah, and speak of Allah's favours with humility. The Prophet (peace be upon him) used to say Alhamdulillah in good times and bad.
- The body: use your blessings in ways Allah loves, such as prayer, helping others, giving charity, and staying away from what He forbids.

Allah promises that He will increase those who are grateful ({QR 14:7}), and tells us to remember Him and be grateful to Him ({QR 2:152}).

A practical habit: at the end of each day name three blessings you had. A sujud of thanks (sujud ash-shukr) on hearing good news is also a sunnah, according to many scholars. This is general information, not a fatwa.
""",
  review='Gratitude; Qur\'an 14:7 and 2:152; scholar should check.')

E('islam-mental-health',
  m=[r'\b(?:islam\w*|muslims?|quran|qur an|religion)\b.*\b(?:say|view|think|teach\w*|position|stance|stand)\b.*\b(?:mental health|depression|anxiety|therapy|psycholog\w*|mental illness|counsell?ing)\b', r'\b(?:mental health|mental illness|depression|therapy)\b.*\b(?:islam\w*|muslim|quran|qur an)\b', r'\b(?:is|are)\b.*\b(?:depression|anxiety|mental illness)\b.*\b(?:lack of faith|weak faith|a sin|punishment)\b'],
  x=[r'\b(?:medicat\w*|meds?|pills?|tablets?|antidepress\w*)\b'],
  topic='Islam and mental health',
  text="""
Islam takes the mind and heart seriously, and it does not treat mental illness as a lack of faith or as a sin.

- The Prophet (peace be upon him) said Allah created a treatment for every disease ({H bukhari:5678|The Prophet said Allah has created a treatment for every disease He created}). Seeing a doctor, a therapist or a counsellor, and taking treatment, is allowed and encouraged.
- Remembrance of Allah brings calm to hearts ({QR 13:28}), and Allah does not burden a soul beyond what it can bear ({QR 2:286}). Prayer, dua and trust in Allah are a support beside treatment, not a replacement for it.
- The Prophet and the prophets felt grief, and Allah comforted them. Feeling sad, anxious or low is not a weakness of faith.
- Look after the basics: sleep, food, movement, time with people who care, and asking for help early.

If you or someone you love is struggling, speak to a doctor or a counsellor. If you ever feel you might hurt yourself, contact a crisis line or emergency services right away. This is general information, not a fatwa.
""",
  review='Mental-health treatment is permitted; Bukhari 5678; includes crisis-care pointer; scholar and clinician should check.')

E('man-must-pray-in-mosque',
  m=[r'\b(?:must|have to|need to|should|obligat\w*|required|compulsory|wajib|fard|do men)\b.*\b(?:men|man|male|brothers?|i)\b.*\b(?:pray|prayer)\b.*\b(?:in (?:the )?(?:mosque|masjid|congregation)|with the congregation)\b', r'\b(?:is|are)\b.*\b(?:congregation|jamaat|jama ah|jamaah|praying in the mosque|praying at the mosque)\b.*\b(?:obligat\w*|required|compulsory|wajib|fard|mandatory|necessary|sunnah)\b', r'\b(?:pray|prayer)\b.*\b(?:at home|alone)\b.*\b(?:instead of|rather than)\b.*\b(?:mosque|masjid)\b'],
  topic='must a man pray in the mosque',
  text="""
Scholars differ on how strong the duty is, but all agree that praying in congregation is greatly encouraged for men.

- Many scholars, including the Hanbali school, say congregation in the mosque is obligatory for men who are able, and that one who prays alone without an excuse is sinful, though the prayer counts.
- The Hanafi and Maliki schools say it is a strongly emphasised sunnah, and the Shafi'i school mostly says it is a communal duty (fard kifayah), so that the community as a whole must keep it alive.
- The reward is large: the Prophet (peace be upon him) said that prayer in congregation is twenty-seven times better than prayer alone ({H bukhari:645|The Prophet said prayer in congregation is twenty-seven times better than praying alone}).
- Excuses are accepted: illness, fear, heavy rain or very bad weather, travel, or work that cannot be left. A person in those cases can pray at home.

If you struggle to get to the mosque, start with the prayers that are easiest for you, such as Fajr or Maghrib, and build from there. This is general information, not a fatwa.
""",
  review='Schools differ on ruling; reward from Bukhari 645; scholar should check.')

E('importance-of-fajr',
  m=[r'\b(?:why|importance|important|virtue|virtues|benefits?|reward|special|value|blessing)\b.*\b(?:fajr|dawn prayer|morning prayer|subh)\b', r'\b(?:fajr|dawn prayer|subh)\b.*\b(?:importance|important|virtue|virtues|benefits?|reward|special|so hard|so difficult)\b'],
  x=[r'\b(?:time|times|rakat|rakah|rakats|raka at|how many|sunnah|missed|qada|wake|waking|alarm)\b'],
  topic='why Fajr prayer is important',
  text="""
Fajr is the prayer at the start of the day, and the Prophet (peace be upon him) gave it special weight.

- He said that whoever prays the two cool prayers (Fajr and Asr) will enter Paradise ({H bukhari:574|The Prophet said whoever prays the two cool prayers, Asr and Fajr, will go to Paradise}).
- The two rak'ahs before the Fajr obligatory prayer (the sunnah of Fajr) are held by many scholars to be the most emphasised sunnah prayer.
- Fajr is the prayer many people find hardest, because it is when sleep is deepest. Staying with it is a sign of sincerity and starts the day with Allah's remembrance and His protection.
- Allah mentions the recitation at dawn as one that is witnessed ({QR 17:78}).

Tips: sleep early, make the intention before bed, put the alarm across the room, and ask someone at home to wake you. This is general information, not a fatwa.
""",
  review='Bukhari 574; Qur\'an 17:78; scholar should check.')

E('how-to-make-tawbah',
  m=[r'\bhow (?:do|can|should|to) (?:i )?(?:make|do|seek|ask for|perform|offer|begin)\b.*\b(?:tawbah|tawba|repentance|repent|forgiveness)\b', r'\b(?:steps?|conditions?|way|method)\b.*\b(?:tawbah|tawba|repentance|repent)\b', r'\bhow (?:do|can|to) i (?:repent|turn back to allah|return to allah|ask allah for forgiveness|get forgiven)\b', r'\b(?:will|can|does) allah (?:forgive|accept)\b.*\b(?:me|my (?:sins?|tawbah)|after)\b'],
  topic='how to repent (tawbah)',
  text="""
Tawbah means turning back to Allah, and the door is open as long as you are alive. Allah tells those who have wronged themselves not to despair of His mercy ({QR 39:53}).

The scholars' conditions for a sincere tawbah:
1. Stop the sin now.
2. Feel real regret for it.
3. Make a firm intention not to return to it.
4. If the sin wronged another person (money, reputation, trust), put it right and ask their forgiveness if possible.

Then ask Allah for forgiveness. The Prophet (peace be upon him) said he himself asked Allah for forgiveness and turned to Him more than seventy times a day ({H bukhari:6307|The Prophet said he asked Allah for forgiveness and turned to Him in repentance more than seventy times a day}). The best form, known as Sayyid al-Istighfar, is a supplication he taught ({H bukhari:6323|The Prophet taught the most superior way of asking for forgiveness, beginning Allahumma anta Rabbi}).

You can also pray two rak'ahs of repentance, give charity, and do good deeds, which help wipe out the past. If you slip again, repent again; do not give up. The Tawbah guide and the Dhikr and Du'a section in the app have the wording. This is general information, not a fatwa.
""",
  go=['/huda/guide?id=huda-tawba'],
  review='Tawbah conditions; Bukhari 6307 and 6323; Qur\'an 39:53; scholar should check.')

E('oath-by-allah-casual',
  m=[r'\b(?:swear\w*|oath|oaths|wallahi|wallah|billahi|promise by allah|take an oath)\b.*\b(?:allah|god|casual\w*|lightly|often|always|every time)\b', r'\b(?:is it|can i|am i|do i)\b.*\b(?:swear|say wallahi|say wallah)\b', r'\b(?:kaffarah|kaffara|expiation)\b.*\b(?:oath|swear\w*|promise|vow)\b'],
  topic='swearing by Allah and oaths',
  text="""
Swearing by Allah is a serious matter, and Islam asks us to keep it for true and needed moments.

- Oaths are made only by Allah or one of His names. Swearing by anything else, such as the Prophet, the Ka'bah or your parents, is discouraged or forbidden.
- Allah does not hold you to careless, unintended oaths that just slip out ("no, by Allah" or "yes, by Allah" in normal speech), but He holds you to oaths you mean ({QR 5:89}).
- If you swear to do something and then break it, you must make expiation (kaffarah): feed ten poor people or clothe them, or free a slave, and if you cannot, fast three days ({QR 5:89}).
- Do not turn Allah's name into something you say to sell goods or to be believed. Guard your tongue, and let your plain yes and no be enough.

If you are in the habit of saying wallahi often, try to replace it with a calm statement, and remember that a true word needs no oath. A scholar can help with a specific oath you made. This is general information, not a fatwa.
""",
  review='Oaths; Qur\'an 5:89; scholar should check.')


E('pray-sitting-chair-knees',
  m=[r'\b(?:pray|prayer|salah|salat|namaz)\b.*\b(?:chair|sitting|sit down|seated)\b.*\b(?:knees?|back|pain|hip|injur\w*|old|age|weak|ill|surgery|cant stand)\b', r'\b(?:chair|sitting|sit)\b.*\b(?:pray|prayer|salah|salat|namaz)\b.*\b(?:knees?|back|pain|hip|injur\w*|old|age|weak|ill|surgery|cant stand)\b', r'\b(?:knees?|back|hip) (?:pain|hurts?|problem\w*)\b.*\b(?:pray|prayer|salah|salat|namaz)\b', r'\bcant (?:stand|bend|kneel|sit on the floor)\b.*\b(?:pray|prayer|salah|salat|namaz)\b'],
  topic='praying sitting or on a chair',
  text="""
Yes. Islam does not ask you to do more than you can. If standing, bowing or sitting on the floor is hard because of your knees, back, age or illness, you pray in the way you are able.

- If you cannot stand, pray seated, on the floor or on a chair. The Prophet (peace be upon him) told a companion to pray standing, and if he could not, sitting, and if he could not, lying on his side (Sahih al-Bukhari).
- If you can stand for part of the prayer, stand for that part (for example the recitation), then sit for the rest.
- If you pray on a chair, bow by leaning forward a little, and make your prostration by leaning further forward. Some people place a small table or pillow to help. Your prostration should be lower than your bowing.
- Keep the prayer calm and unhurried, and pray at its proper time.

Allah does not charge a soul beyond its capacity ({QR 2:286}). A scholar or imam can advise you about your exact condition. This is general information, not a fatwa.
""",
  review='Hadith on praying by ability; chair details differ slightly by school.')

E('attend-church-wedding',
  m=[r'\b(?:go|going|attend|attending|come|invited|invite)\b.*\b(?:church|christian|jewish|synagogue|hindu|temple|non muslim)\b.*\b(?:wedding|funeral|baptism|service|ceremony)\b', r'\b(?:wedding|funeral|baptism|ceremony)\b.*\b(?:church|synagogue|temple)\b', r'\bcan i (?:go|attend) (?:my|a) (?:sisters?|brothers?|friends?|coworkers?|cousins?) (?:church )?(?:wedding|funeral)\b'],
  topic='attending a non-Muslim wedding or ceremony',
  text="""
Scholars differ on this, and the answer depends on what you are attending.

- Attending a family or friend's wedding or funeral out of kindness is permitted by many scholars, especially with relatives and when you are not joining the religious act. The Qur'an does not forbid being kind and fair to those who do not fight you over your faith ({QR 60:8}).
- What to avoid: taking part in worship (praying, making the sign of the cross, taking communion, saying their liturgy), and anything haram that is there (alcohol you join in, free mixing you are not comfortable with).
- If you do go, you can sit quietly during the religious parts, say your own short dua, greet people warmly, and leave before things you cannot take part in.
- If it is a religious service itself, some scholars advise staying away; others allow presence for family reasons. Ask a scholar you trust about your exact case.

Being warm and respectful to family is itself part of good character. This is general information, not a fatwa.
""",
  review='Scholars differ; flags avoid taking part in worship; scholar should check.')

E('nurse-touch-opposite-sex',
  m=[r'\b(?:nurse|doctor|physician|paramedic|carer|caregiver|care worker|healthcare|medical|hospital|midwife|therapist|physio\w*)\b.*\b(?:touch\w*|examin\w*|treat\w*|handshake|shake hands|bath\w*|wash\w*|see)\b.*\b(?:opposite sex|men|male|women|female|patients?)\b', r'\b(?:touch|treat|examine|nurse)\b.*\b(?:opposite sex|male patients?|female patients?|patients? of the opposite)\b'],
  topic='treating patients of the opposite sex',
  text="""
Scholars allow medical work with patients of the opposite sex when it is needed, because healing people is a noble duty and necessity has its own rules. Most give these guidelines:

- Where a same-sex clinician is available and can do the task, that is preferred, especially for the private parts of the body.
- Touch and looking are limited to what the treatment needs, with a serious reason and no pleasure or lingering.
- Use gloves or a barrier when you can, keep the door open or have a chaperone or colleague, and speak professionally.
- Lower your gaze and avoid casual or unnecessary contact such as handshakes with colleagues, and explain kindly that you are keeping a religious practice.
- Do the work with excellence and honesty, because helping the sick is rewarded. The Prophet (peace be upon him) said Allah has sent a cure for every disease (Sahih al-Bukhari).

If you are a student choosing a speciality, a scholar can advise you on your options. This is general information, not a fatwa.
""",
  review='Necessity guidelines for healthcare workers; scholar should check.')

E('jummah-work-conflict',
  m=[r'\b(?:work|job|shift|boss|manager|employer|class|school|exam|meeting)\b.*\b(?:jummah|jumuah|jumma|friday prayer|friday)\b', r'\b(?:jummah|jumuah|jumma|friday prayer)\b.*\b(?:work|job|shift|boss|manager|employer|class|school|exam|meeting)\b', r'\bwork(?:ing)? on fridays?\b'],
  topic='Friday prayer and work',
  text="""
Friday (Jumu'ah) prayer is a duty on Muslim men who are resident and able. The Qur'an says that when the call is made on Friday, you hasten to the remembrance of Allah and leave trade ({QR 62:9}). So it is worth making every effort to attend.

What people do in practice:
- Ask your employer. Many allow a longer lunch, a shifted break or an early start so you can attend. The whole thing takes 45 to 60 minutes. Put it in writing politely, and offer to make up the time.
- Find the nearest mosque or a short Jumu'ah service (many workplaces and campuses run one).
- If you truly cannot attend after real effort, pray Dhuhr (4 rakats) at its time instead. Do not let it become a habit: keep asking, and if you can, look for work that lets you attend.
- Women and travellers are not required to attend Jumu'ah, but they may; women pray Dhuhr if they do not.

Some countries protect religious accommodation at work, so it is worth knowing your rights. This is general information, not a fatwa.
""",
  review='Jumu\'ah obligation and Dhuhr fallback; scholar should confirm the employment-hardship wording.')

E('scrubs-uniform-modesty',
  m=[r'\b(?:scrubs?|uniform|work clothes|lab coat|short sleeves?|sleeveless|sleeves)\b.*\b(?:hijab|modest\w*|cover\w*|awrah|haram|allowed|halal|islamic)\b', r'\bwear\w* (?:scrubs?|a uniform|short sleeves?|sleeveless)\b.*\b(?:modest\w*|hijab|muslim|islam)\b'],
  topic='modesty in a work uniform',
  text="""
For a Muslim woman in front of men who are not close relatives, the teaching is to cover the body except the face and hands, with clothing that is loose and not see-through ({QR 24:31}). For a man, the covered area is at least from the navel to the knees.

If your uniform has short sleeves, people commonly:
- wear a long-sleeved top or undershirt beneath (skin-coloured sleeves are not ideal; a matching one is better),
- ask the employer for a long-sleeve or modest version, which many workplaces have, in writing if needed,
- wear loose trousers or a long tunic over fitted ones, and a hijab if you wear one.

Around only women, the limit is lighter (scholars say between the navel and knees at minimum, while keeping modesty), but be careful with cameras and open spaces. If your job forces you to break this, keep asking for a change and make dua for an easier way. Allah does not burden a soul beyond its capacity ({QR 2:286}).

This is general information, not a fatwa.
""",
  review='Modesty rules for uniforms; scholar should check the women-only gathering wording.')

E('quran-while-breastfeeding',
  m=[r'\b(?:breastfeed\w*|nursing|lactat\w*|feeding (?:my )?(?:baby|child))\b.*\b(?:quran|recite|read|pray|prayer|fast|fasting|touch)\b', r'\b(?:quran|recite|read|pray|prayer|fast|fasting)\b.*\b(?:breastfeed\w*|nursing|lactating)\b'],
  topic='breastfeeding and worship',
  text="""
Breastfeeding does not make you impure or stop your worship. Milk is not an impurity that breaks wudu.

- You can read and touch the Qur'an, pray and make dua while breastfeeding. What stops prayer and touching the Qur'an for a mother is her post-birth bleeding (nifas), not breastfeeding.
- Prayer: you may pray with a baby in the room. Keep your clothes free of visible impurity. If a little milk leaks on your clothes, it is not najis, so your prayer is valid.
- Fasting: a nursing mother may postpone her fast if she fears harm to herself or her baby, and make it up later (or pay fidya in some cases). The Prophet (peace be upon him) gave this allowance (Sunan Abi Dawud, Tirmidhi). Scholars differ on whether making up is needed; ask yours.
- Make wudu as normal, and keep the Qur'an on a high stand if you feed near it.

This is general information, not a fatwa.
""",
  review='Milk not najis; nifas separate; scholar should confirm fasting fidya views.')

E('newborn-baby-dua-aqiqah',
  m=[r'\b(?:newborn|new born|baby|infant)\b.*\b(?:dua|duas|supplicat\w*|adhan|azan|name|aqiqah|aqeeqah|what to (?:do|say|read)|sunnah)\b', r'\b(?:dua|duas|adhan|azan|aqiqah|aqeeqah)\b.*\b(?:newborn|new born|baby|infant)\b', r'\bwhat (?:to|should i) (?:do|read|say)\b.*\b(?:after|when) (?:my )?(?:baby|child) is born\b', r'\baqiqah\b|\baqeeqah\b'],
  topic='what to do when a baby is born',
  text="""
Congratulations, and may Allah bless your child. The customs taught for a newborn are:

- Thank Allah and make dua for the baby. The Prophet (peace be upon him) used to seek Allah's protection for children with words like "U'idhuka bi kalimatillahit-tammati min kulli shaytanin wa hammah..." (I seek refuge for you in the perfect words of Allah from every devil and harmful thing) (Sahih al-Bukhari).
- Say the adhan softly in the baby's right ear. Many scholars recommend it; the reports on it are weak, so some scholars call it a custom rather than a certain sunnah.
- Tahnik: rub a little softened date on the baby's palate, if the baby is healthy and a date is available (Sahih al-Bukhari and Muslim).
- Give a good name, ideally on the seventh day.
- Aqiqah: on the seventh day, a sacrifice of two sheep for a boy and one for a girl, shared with family and those in need. Scholars say it is a strongly recommended sunnah; if it is missed, many allow it later.
- Shave the baby's head and give the weight in silver as charity, if able.
- Circumcision for boys is commonly done early.

Rest and recover, and be patient with yourself. This is general information, not a fatwa.
""",
  review='Newborn customs; adhan report is weak; scholar should check.')

E('dua-easy-delivery',
  m=[r'\b(?:dua|duas|supplicat\w*|pray\w*)\b.*\b(?:easy|safe|smooth|painless|healthy)\b.*\b(?:delivery|birth|labou?r|childbirth)\b', r'\b(?:delivery|birth|labou?r|childbirth|giving birth)\b.*\b(?:dua|duas|supplicat\w*)\b', r'\bwhat (?:dua|should i (?:say|read)) (?:for|during|before) (?:labou?r|childbirth|birth|delivery)\b', r'\b(?:dua|pray) for (?:a )?(?:safe )?pregnancy\b'],
  topic='dua for pregnancy and childbirth',
  text="""
May Allah make it easy for you and your baby. Here is an honest answer: I do not know of a single authentic fixed supplication for labour that the Prophet (peace be upon him) taught, and I will not invent one. What is taught is to ask Allah in your own words, and any authentic general dua works.

- Ask Allah in plain language, with firm hope: "O Allah, make this easy for me, keep my baby and me safe, and grant us health."
- General duas that scholars often recommend for ease: "Hasbunallahu wa ni'mal wakeel" (Allah is enough for us, and the best protector), and "Rabbi inni lima anzalta ilayya min khayrin faqeer" (O my Lord, I am in need of whatever good You send down to me, {QR 28:24}).
- Dua is answered at the last third of the night, between the adhan and iqamah, and in prostration. The Prophet (peace be upon him) also said the dua of someone in hardship is answered.
- You can also ask loved ones to pray for you.
- Stay calm and take medical advice seriously. Seeking treatment and a skilled midwife or doctor is itself part of trusting Allah.

This is general information, not a fatwa.
""",
  review='States honestly there is no fixed authentic labour dua; scholar should confirm.')

E('ultrasound-medical-tests',
  m=[r'\b(?:ultra ?sound|scan|scans|sonogram|blood test|prenatal test\w*|genetic test\w*|mri|x ?rays?)\b.*\b(?:haram|halal|allowed|permitted|islam\w*|okay|ok|sin)\b', r'\b(?:haram|halal|allowed|permitted|islamic)\b.*\b(?:ultra ?sound|sonogram|prenatal test\w*)\b', r'\bis it (?:okay|ok|allowed) to (?:have|get|do) (?:an? )?(?:ultra ?sound|scan|sonogram)\b'],
  topic='ultrasounds and medical tests',
  text="""
Yes. Medical tests such as ultrasounds, blood tests and scans are allowed, because seeking treatment and knowing your health is encouraged in Islam. The Prophet (peace be upon him) said Allah has sent a cure for every disease, so seek treatment (Sunan Abi Dawud, Tirmidhi).

Some points scholars mention:
- It should be done for a real need (checking the baby's health, safety of the pregnancy), not for idle curiosity or bragging.
- The body is only exposed as much as the test needs. If a same-sex clinician is available, that is preferred; if not, necessity allows it with modesty.
- Finding out the baby's sex by scan is permitted; what is not allowed is claiming to know the unseen future.
- If a test shows a concern, stay calm, talk with your doctor, and a scholar can guide you on any hard decision. Abortion questions are a separate matter and are not decided by a scan alone.

This is general information, not a fatwa.
""",
  review='General permissibility of medical tests; scholar should check.')

E('waswas-about-allah',
  m=[r'\b(?:overthink\w*|intrusive thoughts?|bad thoughts?|blasphem\w* thoughts?|whisper\w*|waswas|waswasa|doubts?)\b.*\b(?:allah|god|faith|islam|imaan|iman)\b', r'\b(?:allah|god)\b.*\b(?:intrusive thoughts?|bad thoughts?|blasphem\w* thoughts?|whisper\w*|waswas|waswasa)\b', r'\bwho created allah\b', r'\bhow do i stop (?:thinking|overthinking) about (?:allah|god)\b'],
  topic='intrusive doubts about Allah',
  text="""
Having a disturbing thought about Allah does not mean you have lost faith. The Prophet (peace be upon him) was asked by companions about such whispers, and he said that their hatred of those thoughts is a clear sign of faith (Sahih Muslim 132).

What he taught to do:
- Seek refuge in Allah ("A'udhu billahi minash-shaytanir-rajim") and stop following the thought (Sahih al-Bukhari and Muslim).
- Say "Amantu billahi wa rusulih" (I believe in Allah and His messengers) (Sahih Muslim).
- Do not argue with the thought or try to answer it fully. Engaging with it makes it louder. Turn to something else: wudu, a walk, dhikr, talking to someone.
- Remember the verse: there is nothing like Him ({QR 42:11}), and He is the Creator of everything; the question "who created Allah" assumes that Allah is a created thing, which He is not.

If the thoughts are frequent, take over your day or cause distress, they may be a form of anxiety or OCD. A doctor or therapist who respects your faith can help, and seeking treatment is encouraged. If you feel you cannot cope, please speak to someone you trust or a crisis line today.

This is general information, not a fatwa.
""",
  go=[],
  review='Hadith on whispers; OCD note; scholar should check.')

E('anxiety-medication-prayer',
  m=[r'\b(?:anxiety|panic|depress\w*|adhd|ocd|bipolar|mental health)\b.*\b(?:medicat\w*|meds?|pills?|tablets?|antidepress\w*|therap\w*|counsel\w*|treatment)\b.*\b(?:haram|halal|allowed|permitted|sin|islam\w*|weak|faith|tawakkul|trust)\b', r'\b(?:medicat\w*|antidepress\w*|therapy|counsel\w*)\b.*\b(?:haram|halal|allowed|permitted)\b.*\b(?:anxiety|panic|depress\w*|mental)\b', r'\b(?:panic attacks?|anxiety)\b.*\b(?:before|during|in) (?:prayer|salah|salat|namaz|the mosque)\b'],
  x=[r'\b(?:doctor|prescri\w*)\b'],
  topic='mental health treatment and worship',
  text="""
Taking medication or going to therapy for anxiety, panic or depression is allowed, and it does not mean weak faith. The Prophet (peace be upon him) said Allah did not send down a disease without sending down a cure, so seek treatment (Sahih al-Bukhari). Trusting Allah goes together with taking the means: he told the man who asked about tying his camel to tie it and then trust Allah (Sunan al-Tirmidhi).

- Medicine: anything that a qualified doctor prescribes for a real need is fine. Do not stop or change a dose on your own; speak to your doctor.
- Therapy and counselling are fine too. A therapist who respects your faith can make it easier.
- Panic before or during prayer is common. You can pray sitting, slow your breathing, pray at home, or keep the prayer short until it settles. Allah does not burden a soul beyond its capacity ({QR 2:286}).
- Dua, dhikr and Qur'an can sit beside treatment, not replace it.

If the fear feels unbearable or you have thoughts of harming yourself, please contact a crisis line or someone you trust today.

This is general information, not medical advice or a fatwa.
""",
  review='Mental-health treatment is permitted; includes crisis-care pointer; scholar and clinician should check.')

E('waswas-handwashing-repeating',
  m=[r'\b(?:wash\w*|repeat\w*|redo\w*|keep (?:doing|making))\b.*\b(?:ten times|again and again|over and over|many times|repeatedly|constantly|keep)\b.*\b(?:wudu|hands?|prayer|salah|salat|namaz|ghusl)\b', r'\bhow (?:do|can) i stop (?:repeating|redoing) (?:my )?(?:prayers?|wudu|salah|salat|ghusl)\b', r'\b(?:repeat\w*|redo\w*)\b.*\b(?:prayers?|wudu|salah|salat|ghusl)\b.*\b(?:waswas|whisper\w*|doubt\w*|ocd|never sure|not sure)\b', r'\bis (?:that|this|it) waswas\b', r'\bwaswas\b.*\b(?:wudu|prayer|najis|clean|pure|washing|ghusl)\b'],
  topic='waswas in cleanliness and prayer',
  text="""
Repeating washing or prayer again and again because you are never sure is a form of waswas (whispers of doubt), and Islam gives clear relief from it.

- The rule of certainty: what you are sure of stays until you are sure of the opposite. The Prophet (peace be upon him) said that if someone feels something in their stomach and doubts whether they broke wudu, they should not leave the prayer unless they hear a sound or smell something (Sahih Muslim). Doubt alone does not break wudu or invalidate a prayer.
- Do it once, correctly, and move on. Do not repeat a wash or a prayer because it "did not feel right".
- If you doubt the number of rakats, build on the lower number you are sure of, and make the two prostrations of forgetfulness at the end. Scholars differ on the details; ask yours.
- Do not argue with the thought. Say "A'udhu billahi minash-shaytanir-rajim", continue, and tell yourself "I did it."
- If it takes up hours or distresses you, it can be OCD. A doctor or therapist can help, and a scholar can give you a set plan. Seeking treatment is encouraged.

Allah wants ease for you, not hardship ({QR 2:185}). This is general information, not a fatwa.
""",
  review='Certainty rule and OCD pointer; scholar should check.')

E('derivatives-short-options',
  m=[r'\b(?:short ?sell\w*|shorting|options? (?:trading|contracts?)|call options?|put options?|futures? (?:trading|contracts?)|derivatives?|margin trading|leverage(?:d)? trading|forex)\b', r'\bcan i short\b', r'\bwhat about (?:options|futures|margin|forex|cfds?)\b'],
  topic='options, futures, short selling and margin',
  text="""
Scholars are more strict on these than on ordinary shares.

- Short selling (selling shares you do not own, or have borrowed, hoping to buy back cheaper): most contemporary scholars and fiqh councils say it is not allowed. The Prophet (peace be upon him) told Hakim ibn Hizam not to sell what he does not have (Sunan al-Tirmidhi).
- Options (calls and puts), and most futures and CFDs: many scholars and councils say they are not allowed, because you trade a right or a contract rather than an owned asset, and they carry gharar (uncertainty) and close to gambling. Some scholars allow certain forms, but the common view is to avoid.
- Margin trading and leveraged positions usually involve interest (riba) on the borrowed money, so they are not allowed in the usual form.
- Forex: allowed by many scholars only when it is spot, immediate exchange of currencies, with no interest or overnight rollover.
- Investing in real shares of halal businesses that you own outright is the usual safe option (see the stocks answer).

Because views differ and this involves your own money, please ask a qualified Islamic finance scholar. This is general information, not financial advice or a fatwa.
""",
  review='Mainstream fiqh-council positions; scholar should check.')

E('gym-awrah-locker-room',
  m=[r'\b(?:gym|swimming|swim|pool|locker room|changing room|sauna|sports?)\b.*\b(?:awrah|cover\w*|arms?|legs?|shorts|shoulders?|naked|change|changing|haram|modest\w*|pray\w*|wudu)\b', r'\b(?:pray\w*|salah|salat|namaz)\b.*\b(?:gym|locker room|changing room)\b', r'\b(?:show\w*|wear\w*)\b.*\b(?:arms?|legs?|shorts|tank top)\b.*\b(?:gym|swim|pool|sports?)\b'],
  topic='gym, swimming and changing rooms',
  text="""
The basics first:
- A man's awrah (the part that must be covered) is from the navel to the knees in front of others. Many scholars advise also covering the shoulders if possible in public, and wearing shorts that reach the knee.
- A woman's awrah in front of men who are not close family is everything except the face and hands. In a women-only space it is less strict (at minimum the navel to the knees), but she should still be modest and careful about cameras.

In practice:
- Choose a gym with separate times or spaces, or women-only sessions, if you can. Wear modest sportswear and change in a cubicle, not in the open.
- Avoid nudity and looking at others. Use a towel or a stall.
- Praying at the gym: pray in a quiet clean corner or a spare room, not in a toilet or a changing area where people are undressed. Ask management for a few minutes in a free room. Many gyms agree. If you cannot, pray shortly after you leave, within the prayer time.
- Swimming: wear modest swimwear (a full-body suit or a knee-length for men).

This is general information, not a fatwa.
""",
  review='Awrah and gym practice; scholar should check.')

E('prepare-for-death-grave',
  m=[r'\b(?:prepar\w*|ready)\b.*\b(?:for death|for dying|to die|for the afterlife|for akhirah|for akhira|to meet allah)\b', r'\bwhat happens (?:in|inside|when i am in) (?:the )?(?:grave|qabr)\b', r'\b(?:grave|qabr|barzakh)\b.*\b(?:question\w*|punish\w*|torment|munkar|nakir)\b', r'\b(?:munkar|nakir)\b'],
  topic='death, the grave and preparing for it',
  text="""
A fear of death is natural, and Islam answers it with preparation and hope, not dread.

What the texts teach:
- Every soul will taste death ({QR 3:185}). The Prophet (peace be upon him) said to remember often the destroyer of pleasures, meaning death (Sunan al-Tirmidhi).
- In the grave, a person is asked three things: who is your Lord, what is your religion, and who is your prophet. The believer is helped to answer, and the grave becomes a garden of Paradise (Sunan Abi Dawud, Sahih al-Bukhari on the questioning). This is part of the unseen, so we believe it as told without guessing details.
- The Prophet (peace be upon him) said that Allah is as His servant thinks of Him: so think well of Him, especially near the end (Sahih Muslim).

How to prepare:
- Keep the five prayers, and repent quickly when you slip.
- Pay what you owe and write a will (Sahih al-Bukhari and Muslim: a Muslim should not let two nights pass without his will written if he has something to leave).
- Ongoing charity (sadaqah jariyah), knowledge that helps others, and a child who prays for you keep benefiting you after death (Sahih Muslim).
- Mend relationships, forgive, and ask forgiveness.
- Say the shahada often, and try to end words with "La ilaha illa Allah".

If the fear is heavy, talk to someone you trust. This is general information, not a fatwa.
""",
  review='Death and grave texts; scholar should check.')

E('bnpl-buy-now-pay-later',
  m=[r'\b(?:buy now pay later|bnpl|afterpay|klarna|affirm|paypal pay in (?:4|four)|pay in (?:4|four|installments?|instalments?)|layaway|installment plan|instalment plan|pay over time|financing)\b.*\b(?:haram|halal|allowed|permitted|riba|interest|islam\w*)\b', r'\b(?:is it|are) (?:ok|okay|allowed|halal|haram)\b.*\b(?:buy now pay later|bnpl|afterpay|klarna|installments?|instalments?)\b', r'\b(?:buy now pay later|bnpl|afterpay|klarna)\b'],
  topic='buy now pay later',
  text="""
The ruling depends on the terms, so check them before you use it.

- A plain instalment sale (you buy now at a fixed price, pay in parts, with no interest and no penalty for paying late) is permitted by most scholars. Paying a fixed higher price for deferred payment is allowed when the price is agreed at the time of sale.
- It becomes a problem if there is interest (riba), or late fees that grow with time. Late fees that the company keeps as profit turn the deal into a lending-with-interest arrangement, which is forbidden ({QR 2:275}).
- Many BNPL services charge late fees or have a hidden credit-card-like structure, so read the small print. If there is a late fee, some scholars allow it only if it goes to charity and only if you are sure to pay on time; others say to avoid it.
- Do not use it for something you cannot afford. Spending beyond your means leads to debt, and the Prophet (peace be upon him) sought refuge from the burden of debt (Sahih al-Bukhari).

Safer options: save first, ask for an interest-free plan from the seller directly, or use an Islamic (halal) finance provider. This is general information, not financial advice or a fatwa.
""",
  review='Instalment sale vs interest and late fees; scholar should check.')

E('hijab-struggle-stares-work',
  m=[r'\b(?:hijab|headscarf|scarf|niqab|abaya|modest dress)\b.*\b(?:take (?:it )?off|remove|stop wearing|struggl\w*|hard|stares?|staring|judg\w*|embarrass\w*|ashamed|scared|afraid|work|school|uni\w*|discriminat\w*|comments?|harass\w*)\b', r'\b(?:stares?|staring|comments?|discriminat\w*|judg\w*)\b.*\b(?:hijab|headscarf|niqab|muslim)\b', r'\bwhat if i take (?:it|my hijab|the hijab) off\b'],
  topic='struggling with hijab or being stared at',
  text="""
This is hard, and many sisters feel it. Some gentle points:

- If you are struggling to keep hijab, that does not erase the good you do. Allah knows your effort, and He wants ease for you ({QR 2:185}). Do not let one struggle make you give up your prayers and other worship. Take small steps: keep what you can, and build up from there.
- If you take it off at times, it is a sin only in the sense of missing a command; repent, try again, and do not despair of His mercy ({QR 39:53}). Try not to make it a private secret that eats at you. A trusted sister or a female teacher can be a good support.
- Stares and comments at work: stay calm and polite. You can respond with a smile and a short, friendly answer, and have a line ready ("It is part of my faith, thank you for asking."). If it turns into harassment or unfair treatment, write it down and tell HR or a manager; many places have laws that protect religious dress.
- Find community: a mosque circle, a group of other hijabis, a friend at work. The Prophet (peace be upon him) said a person follows the way of their close friend.
- Dua: "Ya Muqallibal-qulub, thabbit qalbi ala deenik" (O Turner of hearts, keep my heart firm on Your religion) (Sunan al-Tirmidhi).

If you feel low or unsafe, please speak to someone you trust. This is general information, not a fatwa.
""",
  review='Gentle support wording; scholar should check.')

E('new-home-dua-blessing',
  m=[r'\b(?:new|moving|move|moved)\b.*\b(?:house|home|apartment|flat|place)\b.*\b(?:dua|duas|bless\w*|pray|sunnah|recite|special|do|say)\b', r'\b(?:dua|duas|bless\w*)\b.*\b(?:new|moving into|entering)\b.*\b(?:house|home|apartment|flat)\b', r'\bhow do i bless (?:my )?(?:house|home)\b', r'\b(?:bless|protect|cleanse|purify)\b.*\b(?:house|home)\b', r'\bentering (?:a |the |my )?(?:new )?(?:house|home)\b'],
  topic='entering and blessing a new home',
  text="""
Congratulations on the new home. Here is what the sunnah teaches:

- Enter with the name of Allah and say salam, even if nobody is inside. The Prophet (peace be upon him) said that when a man enters his home and mentions Allah, the devil says there is no lodging or dinner here (Sahih Muslim). The dua is "Bismillahi walajna, wa bismillahi kharajna, wa ala Rabbina tawakkalna" (Sunan Abi Dawud).
- Pray two rakats to thank Allah for the home, if you wish. Many people do this as a way of beginning well; it is a custom, not a fixed sunnah for moving house.
- Recite Surat al-Baqarah. The Prophet (peace be upon him) said the devil flees from a house in which Al-Baqarah is recited (Sahih Muslim). You can play it or read it slowly, in parts.
- Keep the house alive with Qur'an, dhikr and voluntary prayers at home. He also said not to make your homes like graves (Sahih al-Bukhari and Muslim).
- Clean it well and make dua for barakah, love and peace for everyone who lives there.
- Things to avoid: hanging amulets or reciting special charms or sacrificing at the door. Those are not from the sunnah.

This is general information, not a fatwa.
""",
  review='Entering-home dua and Al-Baqarah; scholar should check.')

E('borrow-without-writing-delay-repay',
  m=[r'\b(?:borrow\w*|lend\w*|loan\w*|lent)\b.*\b(?:without (?:writing|a contract|paper|proof|witness\w*)|no (?:paper|contract|proof|witness\w*)|write it down|in writing|witness)\b', r'\b(?:delay\w*|late|postpone|put off|behind on)\b.*\b(?:repay\w*|pay(?:ing)? back|loan|debt|debts)\b', r'\b(?:cannot|cant|unable to|struggle to|hard to) (?:repay|pay back)\b', r'\bwhat if i (?:cannot|cant|am unable to|can not) (?:repay|pay)\b'],
  topic='borrowing, repaying and delaying',
  text="""
- Writing it down: the Qur'an advises writing down a loan with a set term and having witnesses, even among friends and family, because it prevents disputes and forgetting ({QR 2:282}). It is recommended for larger amounts, and for small ones between trusted people many scholars allow it without. A short written note or a message is enough.
- Delaying repayment: if you can pay and you delay, that is a wrong. The Prophet (peace be upon him) said that the delay of a person who can pay is an injustice (Sahih al-Bukhari and Muslim). Pay as soon as you are able, and keep the lender informed.
- If you cannot repay: tell the lender honestly and early, and ask for more time or a payment plan. The Qur'an says that if the debtor is in hardship, give him time until it is easy, and that to forgive the debt is better ({QR 2:280}). Have a firm intention to pay it. The Prophet (peace be upon him) said Allah helps one who takes a debt intending to repay it (Sahih al-Bukhari).
- If you are the lender, being gentle with a struggling debtor is rewarded.
- Dua for debt: "Allahumma-kfini bihalalika an haramik, wa aghnini bifadlika amman siwak" (Sunan al-Tirmidhi).

This is general information, not a fatwa.
""",
  review='Loan writing, delay and hardship; scholar should check.')

E('restaurant-fish-and-chips-cross-contact',
  m=[r'\b(?:restaurant|takeaway|cafe|diner|chippy|food truck|caterer)\b.*\b(?:fish|seafood|veg\w*|salad|only|pork|bacon|alcohol|wine|same (?:grill|fryer|pan|oil))\b.*\b(?:halal|eat|okay|ok|allowed|haram|safe|cross|contaminat\w*)\b', r'\b(?:fish and chips|fish n chips|fish chips|fryer|same fryer|same grill|same oil|shared fryer)\b', r'\bcross[- ]?contact\b|\bcross contamination\b'],
  topic='eating at non-halal restaurants',
  text="""
Fish and vegetables are halal in themselves. The question is what else they touch.

- Seafood and plant food are permitted, and the Qur'an forbids pork, blood and what is dedicated to other than Allah ({QR 2:173}).
- Shared fryers and grills: scholars differ. Many say that if you eat seafood or vegetarian food cooked on a shared surface, and the restaurant is not a pork or alcohol place, a little trace is permissible when you cannot help it. Others advise avoiding food cooked in oil or on a grill used for pork, because the fat can mix.
- Practical steps: ask if they have a separate fryer or a clean pan, choose food that is baked or boiled, or order cold salad, fruit or sealed items. Avoid alcohol in sauces and dressings (wine vinegar varies; ask).
- If you honestly cannot tell and have no better choice, most scholars say you may eat what looks permissible, without digging into every detail, but you should avoid doubtful food when you have an easy alternative. The Prophet (peace be upon him) said to leave what makes you doubt for what does not (Sunan al-Tirmidhi).
- Better choices: a halal restaurant, a shop you trust, or bringing your own food.

This is general information, not a fatwa.
""",
  review='Shared-fryer views differ; scholar should check.')

E('swim-train-fast-ramadan',
  m=[r'\b(?:swim\w*|pool|bathe|shower|diving)\b.*\b(?:ramadan|fast\w*|siyam)\b', r'\b(?:train\w*|marathon|workout|exercise|gym|sports?|run\w*|football|soccer|athlet\w*)\b.*\b(?:ramadan|fast\w*|siyam)\b', r'\b(?:ramadan|fast\w*)\b.*\b(?:train\w*|marathon|workout|exercise|swim\w*|athlet\w*)\b'],
  topic='swimming and sport while fasting',
  text="""
Yes, you can swim and train while fasting, with care.

- Swimming: it does not break the fast, if no water is swallowed on purpose. Getting wet, showering and diving are fine. Most scholars say that a little water going down by accident does not break it, but be careful, and avoid swallowing water. Many people swim later in the day for comfort, or after iftar.
- Exercise: fasting stays obligatory even for athletes. Train at the easier times: light training before iftar or after it, and your main session after breaking the fast or before suhoor. Drink plenty at night, and eat a balanced suhoor with slow-release food.
- If you become dizzy, faint or unwell, you may break the fast to protect your health and make it up later. Harm to yourself is not required. If your sport is your job and heavy exertion makes fasting truly impossible, ask a scholar. Scholars differ on whether work alone excuses a fast.
- Sweating, a shower, smelling, and brushing teeth carefully do not break the fast.

May Allah accept your fast. This is general information, not a fatwa.
""",
  review='Swimming, sport and fasting; scholar should check the athlete-work view.')

E('bribe-lawyer-work-ethics',
  m=[r'\b(?:bribe\w*|bribery|kickbacks?|under the table|hush money|cut corners)\b', r'\b(?:lawyer|attorney|barrister|solicitor|advocate|paralegal|judge|police\w*|officer)\b.*\b(?:criminals?|guilty|defend\w*|represent\w*|haram|halal|allowed|permitted|islam\w*)\b', r'\b(?:honest\w*|integrity|lie|lying|cheating|fraud)\b.*\b(?:work|job|boss|business|office|client\w*|career)\b', r'\b(?:work|job|boss|business|office|career)\b.*\b(?:lie|lying|cheating|dishonest\w*|everyone does it)\b'],
  topic='honesty, bribes and the legal profession',
  text="""
- Bribery: giving or taking a bribe to get something you are not entitled to is forbidden. The Prophet (peace be upon him) cursed the one who gives a bribe and the one who takes it (Sunan Abi Dawud, Sunan al-Tirmidhi). "Everyone does it" does not make it permitted. If you are forced to pay to avoid a real injustice (for example, to claim something that is already your right) some scholars allow the payer in necessity while the taker is still guilty. Try every lawful way first.
- Honesty at work: the Prophet (peace be upon him) said, "Whoever cheats us is not one of us" (Sahih Muslim). Keep accurate records, give honest quotes and reports, and do not overstate or hide faults. If you are pressed to lie, decline politely and document it.
- Working as a lawyer: the profession is permitted, and defending people is a service. You may represent a client and argue the law, but you must not knowingly help them lie, hide evidence, or take what is not theirs. The Qur'an says do not be an advocate for the deceitful ({QR 4:105}). Many scholars say that where you know your client is guilty, you may ensure a fair trial, but not argue falsehood.
- Income: keep it clean, and leave work that requires you to break the law or lie.

Take the honest path and trust Allah with your provision ({QR 65:2-3}). This is general information, not a fatwa.
""",
  review='Bribery hadith and lawyer guidance; scholar should check.')

E('environment-water-trees',
  m=[r'\b(?:environment\w*|climate|nature|pollution|recycl\w*|global warming|plastic|litter\w*|green)\b.*\b(?:islam\w*|quran|muslims?|prophet|sunnah|allowed|haram)\b', r'\b(?:islam\w*|quran)\b.*\b(?:environment\w*|climate|nature|pollution|recycl\w*)\b', r'\b(?:wast\w*|waste)\b.*\b(?:water|food|electricity|energy|resources)\b', r'\bplant\w* (?:a )?(?:tree|trees|garden)\b.*\b(?:sadaqah|charity|reward)\b'],
  topic='the environment, waste and trees',
  text="""
Islam teaches that the earth is a trust, and we are its stewards.

- Do not waste. The Qur'an says eat and drink, but do not be excessive ({QR 7:31}), and that the wasteful are brothers of the devils ({QR 17:27}). The Prophet (peace be upon him) told Sa'd not to waste water even when making wudu, even if beside a flowing river (Sunan Ibn Majah). So turn off taps, use only what you need, and do not throw food away.
- Do not spoil the earth after it has been set right ({QR 7:56}). Pollution, littering and destroying life without need is included in this.
- Plant trees. The Prophet (peace be upon him) said that any Muslim who plants a tree or sows a crop, and a bird, person or animal eats from it, it counts as charity for him (Sahih al-Bukhari and Muslim). He also said that if the Final Hour comes while you hold a seedling, plant it if you can (reported in the Musnad of Ahmad; the number and grade were not checked here).
- Treat animals kindly. Reduce, reuse and recycle are in line with not wasting.
- A tree, a well, a clean-up day or a water filter in someone's name is an ongoing charity (sadaqah jariyah).

This is general information, not a fatwa.
""",
  review='Waste, stewardship and trees; scholar should check the Ibn Majah grading.')

E('sufism-tawassul-basic',
  m=[r'\bwhat (?:is|are) (?:sufism|sufis?|tasawwuf|tariqa|tarika)\b', r'\b(?:sufism|tasawwuf|sufis?)\b.*\b(?:haram|halal|allowed|permitted|bidah|innovation|true|correct|islam\w*)\b', r'\b(?:meaning of|what (?:is|does)) tawassul\b', r'\btawassul\b.*\b(?:allowed|permitted|haram|shirk|halal)\b'],
  topic='Sufism and tawassul',
  text="""
Sufism (tasawwuf) is the path of purifying the heart. At its best it means sincerity, remembrance of Allah, good character and humility. Scholars from many schools wrote on it, and nobody disputes that purifying the self is part of Islam ({QR 91:9}).

Where scholars differ: some Sufi practices and beliefs, such as certain rituals, attributing special powers to saints, seeking help from the dead, or some gatherings. Many scholars accept the spirit of tasawwuf but reject practices that have no basis in the Qur'an and Sunnah. Others defend more of the traditional orders. A good test is whether a practice fits the Qur'an and authentic Sunnah.

Tawassul means seeking nearness to Allah through a means, and scholars agree that these forms are fine: asking by Allah's beautiful names, by your own good deeds (as in the hadith of the three men in the cave, Sahih al-Bukhari and Muslim), and asking a living righteous person to make dua for you. Scholars differ about asking through the status or person of a prophet or saint, and most agree that calling on the dead to answer you, instead of Allah, is not allowed.

If you are unsure what a group practises, ask a qualified scholar. This is general information, not a fatwa.
""",
  review='Scholars differ; neutral summary of tawassul forms; scholar should check.')

E('tajweed-ghunnah-qaf-idgham',
  m=[r'\b(?:what is|meaning of|explain|how do i|how to)\b.*\b(?:ghunnah|ghunna|idgham|idghaam|ikhfa|iqlab|qalqalah|qalqala|madd|tajweed rule\w*)\b', r'\b(?:ghunnah|ghunna|idgham|idghaam|ikhfa|iqlab|qalqalah)\b', r'\b(?:pronounce|say|makhraj|makharij)\b.*\b(?:letter )?(?:qaf|qaaf|ghain|ghayn|ayn|haa|ha|dhad|daad|dad|thaa|tha|kha|khaa|sad|saad)\b'],
  topic='basic tajweed rules',
  text="""
Here are the basics, in simple words. A teacher listening to you is best for any of these.

- Ghunnah: a soft nasal sound, held about two counts, on a noon or meem that has a shaddah (a doubled noon or meem), and in some merging rules.
- Idgham: merging a noon sakinah or tanween into the next letter when that letter is one of the six letters ي ر م ل و ن (yarmaloon). With ي ن م و the merge keeps the ghunnah; with ل and ر it merges without it.
- Ikhfa: hiding the noon sound with a light ghunnah before 15 letters.
- Iqlab: a noon or tanween before ب becomes a meem sound with ghunnah.
- Qalqalah: a light echo on the letters ق ط ب ج د when they have sukoon.
- The letter ق (qaf): it comes from the very back of the tongue touching the soft palate, and it is heavy and deep. It is different from ك (kaf), which is lighter and more forward.

Practise slowly, record yourself, and compare to a reciter. The Prophet (peace be upon him) said that the one who recites the Qur'an skilfully is with the noble angels, and the one who struggles to recite it has a double reward (Sahih al-Bukhari and Muslim). So do not be discouraged.

The Academy has tajweed cards you can practise with.
""",
  review='Basic tajweed rules; a qualified reciter should check.')

E('hajj-cost-how-much',
  m=[r'\bhow much (?:does|is|do)\b.*\b(?:hajj|umrah|umra)\b', r'\b(?:hajj|umrah|umra)\b.*\b(?:cost|price|prices|costs|expensive|afford\w*|budget|how much|package|save|saving)\b', r'\bcost of (?:hajj|umrah|umra)\b'],
  topic='the cost of Hajj and Umrah',
  text="""
I cannot give you a reliable number, because the price changes each year and depends on the country you go from, the package, how close your hotel is, and the length of stay. Official quotas and fees also change.

What to do:
- Check the official Hajj authority or the Ministry of Hajj and Umrah (the Nusuk platform) and your own country's official Hajj committee, if it has one. They publish approved packages and fees.
- Compare licensed travel agents, and ask what is included: flights, visa, hotel, food, transport in Makkah, Mina and Arafat, and guidance.
- Beware of unlicensed agents and prices that look too good; Hajj fraud is common.
- Hajj is a duty only on someone who can afford it, after meeting their basic needs and paying debts ({QR 3:97}). If you cannot afford it yet, you do not sin. You can save gradually with the intention of going, and make dua.
- Umrah is a recommended act you can perform any time of the year and costs less than Hajj.

This is general information, not a fatwa.
""",
  review='No invented prices; points to official sources; scholar should check the istita\'ah wording.')

E('find-halal-food-small-town',
  m=[r'\b(?:find\w*|get|buy\w*|where)\b.*\b(?:halal|zabiha|zabihah|kosher)\b.*\b(?:small town|rural|village|no halal|nowhere|limited|far|remote|nearby|near me|travel\w*|abroad)\b', r'\b(?:halal)\b.*\b(?:small town|rural|village|no muslims?|remote|travel\w*|abroad|vacation|holiday)\b', r'\bno halal (?:meat|food|shops?|restaurants?)\b'],
  topic='finding halal food where there is little',
  text="""
Some options that help:
- Vegetarian, vegan and seafood options are halal in themselves, and the easiest safe choice. Check sauces, cheese (rennet), gelatin and anything with alcohol.
- Meat: buy from a halal butcher if you can, or order online from a trusted halal supplier, which often delivers frozen. Many scholars allow meat of the People of the Book slaughtered in the proper way (the Qur'an says their food is lawful for you, {QR 5:5}), though they differ on supermarket meat, so many Muslims prefer halal-certified meat.
- If none is available and you have no other food, scholars say to eat what is necessary, and the Qur'an permits it in real necessity ({QR 2:173}). Otherwise choose fish or vegetarian.
- Apps and websites list halal restaurants and shops; check recent reviews and certification.
- Ask a local mosque or Muslim students' group, and look at ethnic grocers that sell halal meat.
- Read labels: E-numbers, alcohol, pork fat, and gelatin matter.

This is general information, not a fatwa.
""",
  review='Halal food in areas with little access; scholars differ on supermarket meat.')

E('online-matchmaking-marriage-apps',
  m=[r'\b(?:online|app|apps|website|websites|matrimon\w*|matchmak\w*|muzz|minder|dating app)\b.*\b(?:marriage|spouse|husband|wife|match\w*|proposal|nikah)\b.*\b(?:haram|halal|allowed|permitted|okay|ok|islam\w*)\b', r'\bis (?:online )?(?:matchmaking|matrimonial|muzz|minder)\b', r'\bhow (?:do|can|should) i find (?:a )?(?:spouse|husband|wife|partner)\b.*\b(?:halal|islamic|right way)\b', r'\bhalal (?:way|ways) to (?:find|meet)\b.*\b(?:spouse|husband|wife|partner)\b'],
  topic='finding a spouse and marriage apps',
  text="""
Looking for a spouse with a serious intention of marriage is encouraged, and there is no harm in using proper means.

- Marriage apps and matrimonial sites are allowed by many scholars if the purpose is marriage, you are honest, and you keep to Islamic limits. Treat them as a way to be introduced, not as dating.
- Involve your family or a trusted person (a wali for a woman). The Prophet (peace be upon him) said there is no marriage without a guardian (Sunan Abi Dawud, Sunan al-Tirmidhi); a woman's consent is always required.
- Meet in a public or family setting. The Prophet (peace be upon him) said that when a man and a woman are alone, the devil is the third (Sunan al-Tirmidhi), so avoid private meetings.
- Speaking to get to know someone is allowed within limits: keep it purposeful, respectful, with family aware, and ask the questions that matter (religion, character, finances, children, goals). Avoid flirting and long private chats.
- Ask around, check references, pray istikhara, and do not rush or take someone for their looks alone. The Prophet (peace be upon him) said to choose the one with religion and character.
- Other ways: a mosque, community events, friends and family, and matchmakers.

This is general information, not a fatwa.
""",
  review='Marriage-seeking etiquette; scholar should check the communication wording.')

E('what-to-say-in-prayer-basic',
  m=[r'\bwhat (?:do|should) i (?:say|recite|read) (?:in|during|when) (?:my |the )?(?:prayer|salah|salat|namaz)\b', r'\bwhat (?:is|are) (?:said|recited|read) (?:in|during) (?:the )?(?:prayer|salah|salat|namaz)\b', r'\bwords (?:of|in|for) (?:the )?(?:prayer|salah|salat|namaz)\b', r'\bwhat (?:do|should) i (?:say|recite|read) when i (?:pray|make salah|do salah)\b'],
  topic='what is said in the prayer',
  text="""
Here is the outline, in the order of a rakat. A teacher or the Prayer guide can show you the Arabic.

1. Intention in your heart, then "Allahu akbar" to begin.
2. Standing: open with a short opening dua if you know it, then Surat al-Fatihah (required in every rakat), then another short surah in the first two rakats (for example Al-Ikhlas).
3. Bowing (ruku): "Allahu akbar", then "Subhana Rabbiyal-Azeem" (Glory to my Lord, the Mighty), three times.
4. Standing up: "Sami'allahu liman hamidah", then "Rabbana lakal hamd".
5. Prostration (sujud): "Allahu akbar", then "Subhana Rabbiyal-A'la" (Glory to my Lord, the Most High), three times. Sit briefly, saying "Rabbigh-firli" (my Lord, forgive me), then a second prostration.
6. After two rakats, sit and recite the Tashahhud ("At-tahiyyatu lillahi..."). In the last sitting add the Salawat (Ibrahimiyyah) on the Prophet (peace be upon him).
7. End by turning your head right then left, saying "As-salamu alaykum wa rahmatullah".

If you do not know the Arabic yet, learn it a little at a time, and meanwhile say "Subhanallah" and "Allahu akbar" in your own words. A scholar's or teacher's help is best.

This is general information, not a fatwa.
""",
  review='Outline of the words of the prayer; scholar should check.')

E('will-allah-accept-my-prayers',
  m=[r'\b(?:will|does|would|is)\b.*\b(?:allah|god)\b.*\b(?:accept|accepts|accepted|hear|answer)\b.*\b(?:my )?(?:prayers?|salah|salat|dua|duas|fasts?|worship)\b', r'\b(?:are|is) my (?:prayers?|salah|duas?|fasts?)\b.*\b(?:accepted|valid|counted|worth|enough|good enough)\b', r'\bhow (?:do|can) i know if (?:allah|god) (?:accepts?|accepted|hears?|heard)\b'],
  topic='whether Allah accepts my worship',
  text="""
Acceptance is in Allah's hands, and it is not for us to measure. What we are taught is to do our part with sincerity and then hope in His generosity.

- Allah is the Most Merciful, and He says that He does not waste the reward of those who do good ({QR 3:195}). He also says that He accepts from the righteous ({QR 5:27}), which is why the prophets and the best of people feared that their deeds might not be accepted and kept asking.
- What helps prayers be accepted: sincerity (for Allah alone), following the Sunnah, halal earnings, presence of heart, and humility.
- If your prayer is imperfect (you were distracted, or made a mistake), that is normal. The Prophet (peace be upon him) said that one may get only a part of the prayer's reward, and that voluntary prayers make up for shortfalls in the obligatory ones (Sunan Abi Dawud, Sunan al-Tirmidhi). So keep going.
- Dua is always worth making. Allah invites us to call on Him and promises to respond ({QR 40:60}).
- Do not let worry of acceptance become despair or waswas. Hope and fear go together, and the stronger of them should be hope in His mercy.

A dua to make is the one Ibrahim and Isma'il made while raising the Ka'bah, asking Allah to accept their deed: Rabbana taqabbal minna, innaka antas-Samee'ul-Aleem ({QR 2:127}).

This is general information, not a fatwa.
""",
  review='Acceptance of worship; scholar should check.')

E('explain-aisha-marriage-age',
  m=[r'\baisha\b.*\b(?:age|aged|years? old|six|nine|6|9|young|child|marriage|married|nikah|consummat\w*)\b', r'\b(?:prophet|muhammad)\b.*\b(?:married|marriage)\b.*\b(?:aisha|young girl|child)\b', r'\bexplain\b.*\b(?:prophet|muhammad)\b.*\b(?:marriage|married)\b.*\b(?:aisha)\b'],
  topic='the Prophet\'s marriage to Aisha',
  text="""
This is one of the most asked questions, and it deserves a calm, honest answer.

What the sources say: reports in Sahih al-Bukhari and Sahih Muslim say that Aisha (may Allah be pleased with her) was engaged at about six and the marriage was consummated at about nine, after she had reached an age her family and community considered ready. Some modern scholars question the ages, pointing to other reports about her age. It is a matter of scholarly discussion, and they differ.

How scholars explain it:
- Historical context: in many societies at that time, including Arabia and the Roman and Persian worlds, marriage soon after puberty was normal. No one at the time, including his bitterest enemies who attacked him on many things, objected to it.
- She was a full person in her own right: one of the most knowledgeable scholars of her generation, narrating thousands of hadiths, teaching men and women, and advising leaders.
- It is not a model for today: Islamic law requires consent and maturity in marriage, and modern law in many countries sets a minimum age that Muslims are bound to obey. Where a country sets an age of marriage, scholars say to follow it.

When you talk with someone: stay calm, explain the context, be honest about what you know, and do not get defensive. If they want more, point them to a scholar's lecture or a trusted book.

This is general information, not a fatwa.
""",
  review='Sensitive topic; scholar must review wording and sourcing before launch.')

E('how-do-i-know-islam-true',
  m=[r'\bhow (?:do|can) i know (?:that )?(?:islam|the quran|muhammad|allah|god)\b.*\b(?:true|real|right|correct|the truth)\b', r'\b(?:is|prove)\b.*\b(?:islam|the quran)\b.*\b(?:true|real|the truth|the right religion)\b', r'\bwhy (?:islam|is islam)\b.*\b(?:true|right|correct|best)\b', r'\b(?:proof|evidence|reasons?)\b.*\b(?:islam|allah|god)\b.*\b(?:true|exists?|real)\b'],
  topic='how do I know Islam is true',
  text="""
It is a sincere question, and Islam invites it. The Qur'an asks people to think, reflect and look for evidence ({QR 2:164}, {QR 3:190}), and says that there is no compulsion in religion ({QR 2:256}).

Reasons people give for finding Islam convincing:
- The Qur'an: its language and depth, and its challenge to produce a chapter like it ({QR 2:23}). It has also been preserved word for word for fourteen centuries, in recitation and in writing.
- A clear idea of God: one God, merciful and just, with no partner and nothing like Him ({QR 112:1-4}). It answers why we are here and what happens next.
- The Prophet: his honesty, even among those who opposed him (he was called "the Trustworthy" before prophethood), the speed of the message's spread, and the character of the people it changed.
- The human nature (fitrah): the sense of a Creator, purpose and conscience.
- Harmony of faith, reason and a way of life.

What you can do:
- Read a translation of the Qur'an with an open mind, slowly, starting with a short surah.
- Ask questions, including hard ones. Doubts are not sins; what matters is that you seek the answer.
- Speak to a scholar or a knowledgeable Muslim, and read good books.
- Ask the One who made you for guidance, in your own words, asking Him to guide you to the truth and make it easy for you.

This is general information, not a fatwa.
""",
  review='Invitation-style answer; scholar should check.')

E('give-eidi-kids-gifts',
  m=[r'\b(?:eidi|eidy|eid money|eid gifts?|eid presents?|gifts? (?:on|for) eid|give\w* (?:money|gifts?) (?:on|for|at) eid)\b'],
  topic='Eidi and Eid gifts',
  text="""
Yes, giving Eidi (money or gifts) to children on Eid is permitted and a lovely custom. It is not an obligation, but it spreads joy on a day Islam calls a day of celebration.

- The Prophet (peace be upon him) encouraged giving gifts, saying that giving gifts to one another increases love (Al-Adab Al-Mufrad). Eid itself is a day of happiness, food and generosity.
- Give with a good intention and a kind word. A small gift given with love is enough; avoid showing off or making children compete.
- Do not make a child feel left out. Include orphans and children of families with less, if you can.
- Zakat al-Fitr is a separate duty and is paid before the Eid prayer, and Eidi does not replace it.
- Children can be taught to share or give part of their Eidi to charity.

Eid Mubarak. This is general information, not a fatwa.
""",
  review='Eidi custom; the Adab al-Mufrad grading should be checked.')

E('adoption-and-kafala',
  m=[r'\badopt(?:ion|ing|ed|s)?\b', r'\bkafala\b', r'\bfoster(?:ing)? (?:a |an )?(?:child|children|kid|kids|care)\b', r'\btake in an orphan\b'],
  topic='adopting a child',
  text="""
Caring for a child who has no parents is one of the most rewarded deeds in Islam, and it is encouraged. What Islam does not allow is treating the child as if he were your own by blood.

- Bring the child up, feed, teach and love him as your own. The Prophet (peace be upon him) said that he and the one who looks after an orphan will be as close as two fingers in Paradise ({H bukhari:5304|The Prophet said he and the person who looks after an orphan will be like this in Paradise, showing his index and middle fingers together}).
- Keep the child's own family name. The Qur'an tells the believers to call adopted children by their fathers' names, and if the father is not known, they are your brothers in faith ({QR 33:5}).
- An adopted child is not treated as a blood child for inheritance: he does not receive a son's share. You can leave him a gift or a bequest of up to a third of your estate.
- Marriage and covering rules stay as for any unrelated person: an adopted girl and a foster father, or an adopted boy and a foster mother, are not mahram to each other once the child grows up. Scholars say the way to make them mahram is for the child, as a baby, to be breastfed by the mother under the rules of nursing.
- The child should know who his real family is, when it is known. Hiding it is not good for him.

The Islamic word for this kind of care is kafala (sponsorship). Many countries have legal forms of guardianship that match it. A scholar can help with the details of your case. This is general information, not a fatwa.
""",
  review='Adoption versus kafala: keep the family name (33:5), no inheritance as a son, bequest up to a third, mahram rules; the nursing route to mahram status needs a scholar to confirm the wording.')

E('stop-watching-haram',
  m=[r'\b(?:stop|quit|break|leave|give up|overcome|beat|control)\b.*\b(?:watching|viewing|looking at)\b.*\b(?:haram|porn\w*|explicit|nude|naked|dirty)\b', r'\b(?:haram|porn\w*|explicit|dirty)\b.*\b(?:videos?|habit|addict\w*|clips?|sites?|websites?|content)\b.*\b(?:stop|quit|break|leave|give up|overcome|struggl\w*)\b', r'\b(?:habit|addict\w*|struggl\w*|problem)\b.*\b(?:watching|viewing)\b.*\b(?:haram|porn\w*)\b', r'\bporn\w*\b'],
  topic='leaving a habit of watching haram videos',
  text="""
This is a struggle many believers have, and it is never too late to leave it. Allah tells those who have wronged themselves not to lose hope of His mercy, and that He forgives all sins for the one who turns back ({QR 39:53}).

What helps, from the Qur'an and the Sunnah and from what people who overcame it say:

- Lower the gaze, as the Qur'an teaches, because it is purer for the heart ({QR 24:30}). Seeing it once and stopping is very different from staying.
- Make it hard to do. Put a filter on every device, remove the apps and accounts, keep the phone out of the bedroom and bathroom at night, and do not be alone with a screen when you are low, tired or bored.
- When the urge comes, get up, make wudu, pray two rakats and leave the room. Go for a walk or call someone. The urge passes in minutes if you do not feed it.
- Fast. The Prophet advised young men who cannot yet marry to fast as a protection. If you are able to marry, that is the lawful way.
- Tell one trusted person, an imam or a counsellor who works with this. Secrecy feeds it.
- If you slip, repent at once, do not say it is over, and start again the same day. Giving up because you fell is what the shaytan wants.

If it feels out of your control, a doctor or counsellor can help, and that is not a sign of weak faith. This is general information, not a fatwa.
""",
  review='Repentance (39:53) and lowering the gaze (24:30) plus practical steps. The advice for the unmarried to fast is stated without a hadith number; a scholar should check the wording.')

E('pray-in-vehicle',
  m=[r'\b(?:pray|prayer|salah|salat|namaz)\b.*\b(?:car|van|truck|bus|train|plane|airplane|aeroplane|flight|ship|boat|ferry|road ?trip|driving)\b', r'\b(?:car|van|bus|train|plane|airplane|flight|boat|road ?trip|driving)\b.*\b(?:pray|prayer|salah|salat|namaz)\b', r'\bprayer times? (?:on|during) (?:a )?(?:flight|trip|journey)\b'],
  topic='praying in a car, train or plane',
  text="""
Prayer is still required on a journey, but Allah makes it easier, and the Qur'an says to fear Allah as much as you are able ({QR 64:16}).

- If you can stop, stop and pray on the ground at the right time. A rest stop, a prayer room or a clean corner of a station or airport will do. This is best.
- If you cannot stop and the time is about to end, pray where you are. Face the qibla as well as you can at the start. Stand if you can; if not, pray seated. Bow and prostrate by leaning, with the prostration lower than the bowing. Most scholars allow this only when you cannot get off, so try the first option first.
- The Prophet (peace be upon him) prayed voluntary prayers on his mount, facing wherever it went. For the obligatory prayer he got down and faced the qibla ({H bukhari:1099|The Prophet prayed on his riding animal facing whichever way it went, but when he wanted to pray the obligatory prayer he got down and faced the qibla}).
- A traveller shortens the four-rakat prayers (Dhuhr, Asr, Isha) to two. In the Hanafi school this applies from about 77 km of travel, and the prayers are not combined except at Arafah and Muzdalifah in Hajj. Other schools allow combining; ask a scholar if you need it.
- If you are a passenger, ask the driver to stop for a few minutes. It is a normal request.

If the time for a prayer is nearly over, pray it the best way you can rather than miss it. This is general information, not a fatwa.
""",
  review='Vehicle prayer: stop if possible; seated with a lean and a lower prostration when not; traveller shortening and the Hanafi rule on combining. The Hadith number is verified against the corpus; the wording of the Hanafi distance and the seated concession should be confirmed by a scholar.')

E('khadijah-story',
  m=[r'\bkhadij(?:a|ah|eh)\b', r'\bkhadeeja\b', r'\bfirst wife of (?:the )?prophet\b', r'\bmother of (?:the )?believers?\b.*\b(?:first|richest|businesswoman)\b'],
  topic='Khadijah, the first wife of the Prophet',
  text="""
Khadijah bint Khuwaylid (may Allah be pleased with her) was the first wife of the Prophet (peace be upon him), the first person to believe in him, and one of the greatest women in the history of Islam.

- She was a respected and wealthy businesswoman of Makkah, known for her character. Historians record that she hired the young Muhammad to trade for her, was impressed by his honesty, and later they married. Accounts of the exact ages differ. She was older than he was, and he did not marry another wife while she lived.
- When the first revelation came in the cave of Hira, he returned to her trembling. She comforted him, reminded him of his good character, and took him to her cousin Waraqa ibn Nawfal ({H bukhari:3|Aisha described how the first revelation came in the cave of Hira, how the Prophet came back afraid to Khadijah, and how she took him to Waraqa}).
- She supported the message with her wealth and her care, and stood by him through the years of hardship in Makkah, including the boycott of the Muslims.
- She was the mother of his children, including Fatimah. She died in Makkah about three years before the Hijrah, in the year Muslims remember as the year of sorrow.
- Jibril asked the Prophet to give her greetings from her Lord and the glad tidings of a house in Paradise ({H bukhari:3820|Gabriel told the Prophet to greet Khadijah on behalf of her Lord and give her the glad tidings of a house in Paradise}).
- Years after her death, he still spoke of her often and sent gifts to her friends. Aisha said she was never as jealous of any wife as of Khadijah, because he mentioned her so often ({H bukhari:3818|Aisha said she did not feel as jealous of any of the Prophet's wives as she did of Khadijah, because he mentioned her so often and sent parts of a slaughtered sheep to her friends}).

Her life shows honesty, loyalty and faith at the very start of Islam. I can tell you about the other mothers of the believers too.
""",
  review='Short life of Khadijah: the parts taken from Bukhari 3, 3820 and 3818 are cited by number; the ages, marriage details and the year of death are marked as varying and should be confirmed by a scholar of seerah.')

E('laylat-al-qadr-explained',
  m=[r'\blayl(?:a|at|atul|atu|atal|atol)?[ -]?(?:al[ -]?|ul[ -]?|ol[ -]?)?qadr\b', r'\blaylatul ?qadr\b', r'\blailat(?:ul|ol)?[ -]?(?:al[ -]?)?qadr\b', r'\bnight of (?:power|decree|destiny|qadr)\b', r'\blaylat al-?kadr\b'],
  topic='Laylat al-Qadr, the Night of Power',
  text="""
Laylat al-Qadr is the night in Ramadan on which the Qur'an began to be revealed. Allah says it is better than a thousand months, that the angels and the Spirit descend in it by their Lord's permission, and that it is peace until the break of dawn ({QR 97:1-5}).

When is it? The Prophet (peace be upon him) said to look for it in the odd nights of the last ten days of Ramadan ({H bukhari:2017|The Prophet said to search for the Night of Qadr in the odd nights of the last ten days of Ramadan}). Many people look hardest on the 27th, but no one knows for sure, and that is part of the wisdom.

How to seek it:
- Pray at night, especially the last ten nights, Tarawih and Tahajjud, and stay for the whole prayer with the imam.
- Recite and reflect on the Qur'an, make dua, and ask for forgiveness.
- Do I'tikaf, staying in the mosque for worship, if you are able.
- Give charity and leave off what is forbidden.
- The dua reported from Aisha is: Allahumma innaka afuwwun tuhibbul afwa fa'fu anni, which means O Allah, You are the Pardoner and You love to pardon, so pardon me. It is in Jami' at-Tirmidhi and Sunan Ibn Majah.

Women on their period can still make dua, remember Allah and give charity; they only rest from prayer and fasting. This is general information, not a fatwa.
""",
  review='Laylat al-Qadr from Surah al-Qadr and Bukhari 2017, with the dua reported from Aisha named without a number; the 27th-night note and the period note should be confirmed by a scholar.')

E('make-up-missed-fasts',
  m=[r'\b(?:make up|makeup|making up|qada|qadha|owe|owing|missed|catch up|repay)\b.*\b(?:fasts?|fasting|ramadan|ramadhan|days)\b', r'\b(?:fasts?|ramadan)\b.*\b(?:make up|makeup|qada|qadha|missed|owe|catch up|repay)\b', r'\b(?:missed|skipped|broke)\b.*\bfasts?\b.*\b(?:pregnan\w*|breastfeed\w*|nursing|period|menstruat\w*|sick|ill|travel\w*)\b'],
  topic='making up missed fasts',
  text="""
If you missed fasts of Ramadan for a valid reason, such as illness, travel, pregnancy, nursing or your period, you make up the same number of days after Ramadan. The Qur'an says: the same number of other days ({QR 2:184}).

- There is no need to fast them on consecutive days, and you can do it at any time before the next Ramadan comes. Aisha said she sometimes could not make up her days until the month before the next Ramadan ({H bukhari:1950|Aisha said she owed fasts from Ramadan and could not make them up until the month of Shaban}).
- Pregnant or nursing: many scholars say you make up the days later, and some also advise a small fidyah (feeding a poor person for each day) if the fast would harm the baby. In the Hanafi school, make up the days later and there is no fidyah. A scholar can advise on your case.
- Fidyah in place of fasting is for someone who can never fast again, such as a person who is old or has a lasting illness, not for someone who will be able to later.
- If you broke a fast without a valid reason, repent, make it up, and ask a scholar whether anything more is due, because a deliberate breaking by intercourse carries an expiation.
- Start the intention the night before for each make-up day, and it is a fine idea to begin soon, to avoid leaving it until the last moment.

You can use the fasting log in the Ramadan screen to track days still owed. This is general information, not a fatwa.
""",
  go=['/ramadan'],
  review='Qada rules from 2:184 and Bukhari 1950; the fidyah and Hanafi position for pregnancy and nursing differ by school and should be confirmed by a scholar.')

E('hand-sanitizer-alcohol',
  m=[r'\b(?:hand )?sanitiz\w*\b', r'\b(?:alcohol|ethanol|spirits?)\b.*\b(?:perfume|cologne|deodorant|aftershave|mouth ?wash|hand gel|cleaner|medicine|cough syrup|vanilla|extract|skin|lotion|cream|wipes?)\b', r'\b(?:perfume|cologne|deodorant|aftershave|mouth ?wash|hand gel)\b.*\balcohol\b'],
  topic='alcohol in sanitizer, perfume and other products',
  text="""
The prohibition is on drinking intoxicants, and on the things that lead to drinking. The Qur'an names intoxicants as an abomination of the shaytan's work that we must avoid ({QR 5:90}). Using alcohol on the skin is a different question, and scholars give these views:

- Many contemporary scholars allow hand sanitizer, perfume and cleaning products that contain alcohol for use on the outside of the body, because it is used as a solvent, it is not drunk, and there is a real need for it. Some Hanafi scholars say alcohol that is not made from grapes is not impure in the sense that matters for prayer.
- Some scholars prefer caution and say to wash it off before you pray if you can, or to choose an alcohol-free product when one is easily found.
- Do not swallow any of it, and do not use mouthwash or cough syrup with alcohol as a drink. Medicine that has a small amount of alcohol because no other form exists is treated under the rules of necessity.

If you want to be sure, choose products that say alcohol-free. This is general information, not a fatwa.
""",
  review='External alcohol use: 5:90 and the views that allow it as a solvent or as a need; the Hanafi remark on non-grape alcohol needs a scholar to confirm.')

E('greet-non-muslim-festival',
  m=[r'\b(?:merry|happy)\b.*\b(?:christmas|xmas|easter|diwali|hanukkah|chanukah|thanksgiving|new years?|holidays?|halloween|vesak|vaisakhi)\b', r'\b(?:say|wish|wishing|greet\w*|congratulat\w*)\b.*\b(?:christmas|xmas|easter|diwali|hanukkah|chanukah|halloween|new year)\b', r'\b(?:christmas|easter|diwali|hanukkah)\b.*\b(?:greet\w*|wish\w*|say)\b'],
  topic='greeting non-Muslims on their festivals',
  text="""
Scholars are divided, and the difference is real. Here are the main views.

- Some scholars, following Ibn Taymiyyah and Ibn al-Qayyim, say not to congratulate people on their religious festivals, because the festival is built on a belief Muslims do not share, and they see the greeting as approval of it.
- Other scholars, among them many contemporary councils, allow a kind, general greeting to neighbours, colleagues or relatives as good manners, as long as you do not share in the religious rite and you do not mean approval of the belief. They point to the verse that Allah does not forbid you to be kind and fair to those who do not fight you over your faith ({QR 60:8}), and to the teaching to answer a greeting with a better one or return it ({QR 4:86}).
- Many Muslims use a general greeting such as Happy holidays, Enjoy your time with your family or I hope you have a lovely break, which wishes people well without repeating the words of the festival.

What all agree on is not taking part in the worship, not joining in the prayers, and not copying what belongs to the other faith. If you can, be warm and respectful. Ask a scholar you trust for the view you will follow. This is general information, not a fatwa.
""",
  review='Greeting non-Muslims on their festivals: the two positions and the middle way, with 60:8 and 4:86; attribution to Ibn Taymiyyah and Ibn al-Qayyim and to contemporary councils should be confirmed by a scholar.')

E('dhikr-after-prayer',
  m=[r'\b(?:tasbih|tasbeeh|tasbeeh|dhikr|zikr|adhkar|azkar)\b.*\b(?:after|post)\b.*\b(?:prayer|salah|salat|namaz)\b', r'\b(?:after|post)\b.*\b(?:prayer|salah|salat|namaz)\b.*\b(?:tasbih|tasbeeh|dhikr|zikr|adhkar|azkar|say|recite)\b', r'\b33\b.*\b(?:subhanallah|subhan allah|alhamdulillah|allahu akbar)\b', r'\bhow (?:many|much) (?:times )?(?:subhanallah|alhamdulillah|allahu akbar)\b'],
  topic='remembrance after the prayer',
  text="""
After the obligatory prayer, the Prophet (peace be upon him) taught these:

- Say astaghfirullah (I ask Allah's forgiveness) three times, then: Allahumma antas-salam wa minkas-salam, tabarakta ya dhal-jalali wal-ikram.
- Then SubhanAllah 33 times, Alhamdulillah 33 times and Allahu Akbar 34 times, which makes 100. The Prophet said those who say them after every prescribed prayer will not be disappointed ({H muslim:1349|The Prophet said there are words, which if a person says them after every prescribed prayer, he will not be disappointed: SubhanAllah 33 times, Alhamdulillah 33 times and Allahu Akbar 34 times}).
- Another way reported is to say each 33 times and complete the hundred with La ilaha illallah wahdahu la sharika lah, lahul-mulku wa lahul-hamd, wa huwa ala kulli shay'in qadir.
- Many also recite Ayat al-Kursi, then the last three surahs, Al-Ikhlas, Al-Falaq and An-Nas, after the prayer.

Count on your fingers or on a tasbih. Keep it calm and regular, even if you keep it short, because the best deeds are the regular ones. This is general information, not a fatwa.
""",
  review='Post-prayer dhikr from Sahih Muslim 1349; the istighfar and the recitation of Ayat al-Kursi and the last three surahs are stated without hadith numbers and should be confirmed by a scholar.')

E('tahajjud-cant-wake',
  m=[r'\b(?:tahajjud|qiyam|qiyaam|night prayer|qiyam al layl|witr)\b.*\b(?:wake|waking|never|cant|cannot|alarm|sleep|asleep|too tired|miss|missed|hard)\b', r'\b(?:wake|waking|wake up|alarm)\b.*\b(?:tahajjud|qiyam|qiyaam|night prayer)\b', r'\bhow (?:do|can|to) (?:i )?(?:perform|pray|do|start)\b.*\btahajjud\b.*\b(?:wake|sleep|never)\b'],
  topic='tahajjud when you struggle to wake up',
  text="""
Tahajjud is a voluntary night prayer, and it is not a sin to miss it. If you want it and cannot wake up, these are the ways people manage:

- Pray witr last. The Prophet (peace be upon him) said to make witr your last prayer of the night ({H bukhari:998|The Prophet said to make witr the last prayer at night}). If you fear you will not wake up, pray your witr after Isha before sleeping, and keep whatever tahajjud you are able to on other nights.
- Start small. Two short rakats at any time in the second half of the night are a start. The Qur'an praises those who rise at night ({QR 17:79}), and consistency matters more than length.
- Sleep earlier, avoid heavy food and screens late at night, and make the intention to wake for Allah before you sleep.
- Put the alarm across the room or ask someone in your family to wake you, and keep water and a prayer mat ready.
- If you only wake up for Fajr, make Fajr your night prayer, and make dua in the last hour before dawn.
- If you miss the night prayer because sleep overpowered you, Allah may still record it for you if you had the intention and the habit. Many scholars say you can make up missed habitual night prayer by day.

Do not let this become a burden. Do your obligatory prayers well first. This is general information, not a fatwa.
""",
  review='Tahajjud for someone who cannot wake: witr before sleep (Bukhari 998) and small steps; the comment that Allah may record it and that it can be made up by day should be checked by a scholar.')

E('dua-for-non-muslim',
  m=[r'\b(?:pray|prayer|dua|duaa|supplicate|make dua)\b.*\b(?:for|over)\b.*\b(?:non ?muslims?|christians?|jews?|jewish|hindus?|atheists?|unbelievers?|kafir|my (?:christian|jewish|hindu|atheist) (?:friend|neighbour|neighbor|coworker|colleague|mother|father|parents?))\b', r'\b(?:non ?muslims?|christians?|atheists?)\b.*\b(?:dua|pray for|make dua)\b'],
  topic='making dua for a non-Muslim',
  text="""
You may make dua for a non-Muslim who is alive: for their guidance, their health, their family and their wellbeing in this life. It is a kindness, and many of the Prophet's prayers were like this.

- When the tribe of Daus refused Islam, the people asked him to curse them. He said instead, O Allah, guide Daus and bring them ({H bukhari:2937|When the companions asked the Prophet to invoke Allah against the tribe of Daus, he said, O Allah, give guidance to the people of Daus and bring them to us}).
- The best dua is for them to be guided to the truth.
- What is not allowed is to ask forgiveness for someone who died while not believing. The Qur'an says it is not for the Prophet or the believers to do this ({QR 9:113}).

Allah also tells us to be kind and fair to those who do not fight us over our faith ({QR 60:8}). This is general information, not a fatwa.
""",
  review='Dua for a living non-Muslim: the Bukhari 2937 example and 9:113 for the one who died; the wording should be confirmed by a scholar.')

E('hijab-age-daughter',
  m=[r'\b(?:daughter|girl|my girl|little girl|child|kids?)\b.*\b(?:start|begin|when|age|old enough|too young|should)\b.*\b(?:hijab|scarf|head ?cover\w*|cover\w*|abaya|niqab)\b', r'\bwhat age\b.*\b(?:hijab|scarf|cover)\b', r'\b(?:hijab|scarf)\b.*\b(?:what age|how old|which age|at what age|puberty|before puberty)\b'],
  topic='when a girl starts wearing hijab',
  text="""
The obligation to cover begins when a girl reaches puberty (bulugh). Before that, it is not required, and a child is not sinful for not wearing it. Most families make it a gentle habit over a few years so it feels natural when it becomes a duty. The Qur'an gives the instruction for covering to believing women ({QR 24:31}).

What many parents do:
- Explain what hijab means and why, with love, not with pressure or shaming.
- Let her see the women she looks up to wearing it happily. Let her choose scarves, colours and styles, and try them at home, on Eid, at the mosque and in prayer.
- Begin before puberty in small steps, for instance at prayer time, at Qur'an class and at the mosque, and then on outings.
- Speak to her school if she feels shy, and support her if she is teased.
- Puberty can come at different ages, often between 9 and 15. When signs appear, tell her kindly that hijab and prayer are now her own responsibility and that you are there to help.

A forced hijab can turn a girl against it, and a loved one can become a lifelong habit. This is general information, not a fatwa.
""",
  review='Hijab begins at puberty (24:31); the parenting advice is practical and not a fatwa; the age range for puberty should be checked by a scholar.')

E('halal-at-chain-restaurants',
  m=[r'\b(?:halal|haram|permissible|allowed|ok(?:ay)?)\b.*\b(?:tim hortons?|timmies|mcdonald\w*|mcdonalds|kfc|subway|starbucks|burger king|wendy\w*|popeyes|a and w|a&w|dominos|domino s|pizza hut|harvey\w*|swiss chalet|chick fil a|chains?|fast food)\b', r'\b(?:tim hortons?|timmies|mcdonald\w*|kfc|subway|starbucks|burger king|wendy\w*|popeyes|dominos|pizza hut|harvey\w*|swiss chalet)\b.*\b(?:halal|haram|permissible|allowed)\b'],
  topic='fast-food chains and halal',
  text="""
I cannot check a particular restaurant from here, and halal status differs by country, by branch and over time, so please do not treat this as a ruling on any one chain. Here is how people work it out:

- The meat is the main question. In most North American chains the chicken and beef are not halal-slaughtered unless the outlet says so on its sign or its website. If the meat is not halal, many scholars say avoid it, and some allow food from the People of the Book in certain cases, so ask a scholar you trust about your situation.
- Foods with no meat, such as plain coffee, tea, fries cooked in clean oil, fruit, salads and most vegetarian dishes, are generally fine, but look at the ingredients.
- Ask about gelatin, lard, alcohol-based flavours, bacon and the oil that is shared with pork.
- Fish and vegetarian options at a restaurant are the simple choice when you are in doubt.
- The Prophet (peace be upon him) said to leave what makes you doubt for what does not make you doubt ({H tirmidhi:2518|The Prophet said to leave what makes you doubt for what does not make you doubt}).

If you want to find places near you that call themselves halal, use the halal food finder in the app, and check with the restaurant directly. This is general information, not a fatwa.
""",
  go=['/masajid'],
  review='General guidance on chain restaurants with the doubt hadith; no claims about any named chain; the stance on food of the People of the Book needs a scholar.')

E('tattoo-before-islam',
  m=[r'\b(?:tattoo\w*|tatoo\w*|ink|inked)\b.*\b(?:before|convert\w*|revert\w*|became muslim|embrac\w*|old|past|already|remove\w*)\b', r'\b(?:convert\w*|revert\w*|became muslim)\b.*\b(?:tattoo\w*|tatoo\w*)\b', r'\b(?:had|got|have|has)\b.*\btattoo\w*\b.*\b(?:before|convert\w*|revert\w*)\b'],
  topic='a tattoo from before Islam',
  text="""
Becoming Muslim wipes out what came before. The Prophet (peace be upon him) taught that Islam erases what was before it. So a tattoo you got before you became Muslim is not a sin on your record.

- Wudu and ghusl are valid. Ink lies under the skin, and it does not stop water from reaching the skin.
- You do not have to remove it. If it can be removed safely and without pain, some scholars prefer it, but you are not required to harm yourself or spend money you do not have. If you can remove it later, that is a good thing.
- If it contains something against your faith, such as an image that you do not want to keep, you may cover it with clothing.
- Getting a new tattoo after Islam is not allowed according to most scholars, because it changes the body and it is not permanent like a birthmark, but what is behind you is forgiven.

Your prayer and your fasting are valid, and you are as much a Muslim as anyone else. If you have a worry about a certain symbol, ask a scholar. This is general information, not a fatwa.
""",
  review='Tattoo before conversion: past is forgiven, wudu valid, removal not required; the wording on new tattoos and on covering symbols should be confirmed by a scholar. No hadith number is cited.')

# Round 10 fixes (fix pass A). These entries come FIRST in the order, so every pattern here is narrow.
# Each one answers a question the round-10 testers asked and Hadi got wrong (a neighbouring answer, a
# decline, or a pack blurb). Where scholars differ the text says so, and every entry that needs a
# scholar carries a review note (it is picked up by tool/scholar_review/build_register.py).

# Persona run 4 (27 Dec 2026): questions the pane testers asked and Hadi answered with a neighbouring answer or "not on my shelf".
E('pray-home-or-mosque',
  m=[r'\b(?:pray|praying|salah|prayer|prayers)\b.*\b(?:at home|in my room|alone)\b.*\b(?:instead of|rather than|or|vs|versus|without going to)\b.*\b(?:mosque|masjid|congregation)\b', r'\b(?:instead of|rather than|without going to|skip(?:ping)? (?:the )?)\b.*\b(?:mosque|masjid)\b', r'\bdo i (?:have to|need to|must) (?:go to|pray in|pray at) (?:the )?(?:mosque|masjid)\b', r'\bis (?:praying|prayer|salah) (?:in )?congregation (?:obligatory|required|compulsory|fard|wajib|a must)\b', r'\bpray (?:at home|alone) or (?:at )?(?:the )?(?:mosque|masjid)\b'],
  go=['/masajid'],
  topic='praying at home or in the mosque',
  text="""
For men, praying the five prayers in congregation at the mosque is strongly encouraged. The Prophet ﷺ said that prayer in congregation is twenty-seven degrees better than prayer alone (Sahih al-Bukhari 645). Scholars differ on the level: most say it is a confirmed sunnah, and the Hanbali school says it is obligatory for men who can reach the mosque. Jumu'ah, the Friday prayer, is obligatory for men in congregation.

For women, praying in congregation is not required, and praying at home is valid and often easiest. Women are also welcome in the mosque.

Praying alone is still valid, so do not miss a prayer because the mosque is far: pray it on time where you are. A prayer-times app is a reminder and a help, but it does not replace the mosque for a man who can go. Even starting with one prayer a day in the mosque, such as Fajr or Isha, is a good step.

The Masajid screen in this app can show mosques near you.
""",
  review='Summarises the schools\' positions; a scholar should check.')

E('quran-about-animals',
  m=[r'\bwhat does (?:the )?(?:quran|koran|qur an) (?:say|teach|mention)\b.*\banimals?\b', r'\b(?:quran|koran)\b.*\b(?:about|on|mention\w*)\b.*\banimals?\b', r'\banimals? (?:in|of) (?:the )?(?:quran|koran)\b'],
  topic='animals in the Qur\'an',
  text="""
The Qur'an speaks about animals often, as signs of Allah and as living beings with their own worth.

- Animals are communities like people: Allah says there is no creature on earth or bird in flight but they are communities like you ({QR 6:38}).
- Animals are signs to reflect on: the camel is one of the first ({QR 88:17}), and the bee is given inspiration from its Lord ({QR 16:68}).
- Chapters are named for them: The Cow, The Cattle, The Bee, The Ant, The Spider and The Elephant.
- Animals are provided for our use, for food, travel and warmth ({QR 16:5}), and with that comes a duty of care. The Prophet ﷺ warned that a woman was punished for tying up a cat without feeding it (Sahih al-Bukhari 3318), and said that kindness to any living being is rewarded.

Ask me about a particular animal, such as the ant of Sulayman or the she-camel of Salih, and I will tell you the story.
""",
  review='Qur\'an references only plus one hadith; a scholar should check.')

E('muslim-vegetarian',
  m=[r'\b(?:can|may|is it (?:ok|okay|allowed|permissible|haram|halal) (?:for a muslim )?to) (?:a )?(?:muslim|i)?\s*(?:be|become|go|being|going)\s*(?:a )?(?:vegetarian|vegan|plant based)\b', r'\b(?:vegetarian|vegan)\b.*\b(?:muslim|islam|halal|haram|allowed)\b', r'\b(?:muslim|islam)\b.*\b(?:vegetarian|vegan)\b'],
  topic='being vegetarian as a Muslim',
  text="""
Yes. Eating meat is permitted in Islam, not obligatory, so a Muslim may choose not to eat it for health, cost, taste or care for animals.

The one thing to watch is calling a halal food forbidden as a matter of religion. Allah says not to make unlawful the good things He has made lawful ({QR 5:87}). So you can say I do not eat meat, but you should not say meat is haram.

Also keep in mind:
- Do not refuse the food of a host in a way that hurts them; accept politely what you eat.
- Eid al-Adha sacrifice is a separate matter: scholars differ on whether it is obligatory, and you can give the sacrifice through a charity if you do not eat the meat.
- A plant-based diet can be fully halal if nothing in it is forbidden, such as alcohol or gelatin from a non-halal source.
""",
  review='Standard permissibility reasoning with a Qur\'an reference; a scholar should check the Eid point.')

E('forced-marriage',
  m=[r'\b(?:my )?(?:parents?|family|dad|father|mom|mother|mum|uncle|brother)\b.*\b(?:want|wants|forc\w*|making|made|pressur\w*|insist\w*|arrang\w*)\b.*\b(?:me )?(?:to )?(?:marry|marriage|get married|nikah)\b.*\b(?:dont|do not|dont want|not|against my will|someone i)\b', r'\bforced (?:marriage|to marry|nikah)\b', r'\bmarry (?:someone|a man|a woman|a person|him|her) i (?:dont|do not) (?:like|love|want)\b', r'\b(?:arranged marriage)\b.*\b(?:dont want|do not want|refuse|say no|against)\b', r'\bcan i (?:refuse|say no to|reject) (?:an? |the )?(?:marriage|proposal|arranged marriage)\b'],
  topic='being pressured into marriage',
  text="""
In Islam, marriage needs your free consent. A forced marriage is not what the religion teaches.

- The Prophet ﷺ said a previously married woman is not to be married until she is consulted, and a virgin is not to be married until her permission is asked (Sahih al-Bukhari 5136).
- This applies to men and women. You have the right to say no to a proposal, however good it looks to others.
- Respect for your parents is a duty, and their advice is valuable, because they often see what you do not. But obedience is for what is good, and no one may force you into a lifelong bond ({QR 2:256} is about faith, and marriage is a contract that needs willing parties).
- What to do: say kindly what you feel and why, ask for time, meet the person with a chaperone and ask real questions, and bring in a trusted relative or imam to talk it through with your parents.
- If you are being threatened, hurt or cornered, tell a trusted adult or a local support service right away, and do not carry it alone. A qualified scholar or imam can also state clearly that such a nikah is not valid without your consent.

Would you like help finding the words for the conversation with your parents?
""",
  go=['/huda/guide?id=huda-nikah'],
  review='Cites Bukhari 5136 in plain text; a scholar should check, as schools differ on guardians and consent.')

E('donate-nonmuslim-charity',
  m=[r'\b(?:can|may|is it (?:ok|okay|allowed|permissible|halal|haram) (?:to|for me to)) (?:i )?(?:donate|give|pay|help|send)\b.*\b(?:non[- ]?muslims?|church|synagogue|temple|secular|christian|jewish|hindu)\b', r'\b(?:non[- ]?muslims?|secular|christian)\b.*\b(?:charity|charities|donation|donations|sadaqah|sadaqa)\b', r'\bcan zakat (?:be )?(?:given|go|paid) to (?:a )?non[- ]?muslims?\b'],
  go=['/zakat'],
  topic='giving to a non-Muslim charity',
  text="""
It depends on whether it is sadaqah or zakat.

- Voluntary charity (sadaqah): yes, you may give it to non-Muslims in need or to a good charity run by non-Muslims. Allah does not forbid kindness and fairness to those who do not fight you over religion ({QR 60:8}). Feeding the hungry, helping the poor and sick, and supporting a good cause are rewarded whoever they reach.
- Zakat: it must go to the categories Allah named ({QR 9:60}), and most scholars say the poor and needy recipients must be Muslims. Some scholars allow zakat for non-Muslims in one category, those whose hearts are to be reconciled, and a few allow it more widely; most say to give zakat to Muslims and sadaqah to everyone.
- Check where the money goes: it must be for a lawful purpose, not for something forbidden.

If your question is about a particular charity or amount, ask a scholar you trust. The Zakat calculator can help you work out your zakat.
""",
  review='Standard positions; a scholar should check the zakat point.')

E('missed-ramadan-fasts',
  m=[r'\b(?:i )?(?:missed|skipped|did not (?:complete|do|finish|keep)|didnt (?:complete|do|finish|keep)|fell behind (?:on|in)|owe|broke)\b.*\b(?:ramadan|fasts?|fasting)\b', r'\b(?:make up|makeup|made up|catch up|qada|qadha|qaza|replace)\b.*\b(?:fasts?|fasting|ramadan|days)\b', r'\bwhat (?:should|do) i do (?:if|when) i (?:miss|missed|break|broke)\b.*\b(?:fasts?|ramadan)\b', r'\bfasts? i (?:missed|owe)\b'],
  go=['/huda/guide?id=huda-fasting'],
  topic='making up missed Ramadan fasts',
  text="""
You make them up. Allah says whoever is ill or on a journey makes up the same number of other days ({QR 2:184}).

- When: after Ramadan, any days you like, as soon as you can and before the next Ramadan if possible. You can spread them out or do them together.
- How: one day for each day missed. Make the intention at night (before Fajr) for each qada fast, and keep the normal rules of fasting.
- If you missed days for no valid reason, repent sincerely, make them up, and be more careful next time. Allah's mercy is wide ({QR 39:53}).
- Fidya (feeding a poor person for each day) is only for someone who can never fast because of an ongoing illness or old age, not for a person who can make the days up.
- The heavy expiation (kaffara) is only for deliberately having intercourse in the daytime during Ramadan; ask a scholar if that applies to you.
- Women make up the days missed for menstruation or postnatal bleeding, and do not make up the prayers.

The Fasting guide in this app goes step by step.
""",
  review='Standard rulings; schools differ on details such as the timing and the fidya. A scholar should check.')

E('hug-cousin',
  m=[r'\b(?:hug|hugging|kiss|kissing|touch|touching|cuddle|cuddling)\b.*\b(?:cousin|brother in law|sister in law|non mahram|not my mahram|aunt s husband|uncle s wife|stepbrother|stepsister)\b', r'\bcousin\b.*\b(?:hug|hugging|kiss|touch|shake hands)\b', r'\bis (?:my )?(?:cousin|brother in law|sister in law) (?:a )?(?:mahram|non mahram)\b'],
  topic='physical contact with a cousin',
  text="""
A cousin is not a mahram, so the rules for the opposite sex apply: no hugging, kissing or touching, and no being alone together. A mahram is someone you can never marry, such as a parent, sibling, uncle or aunt, and grandparent; a cousin, a brother-in-law and a sister-in-law are not.

- Allah tells believers, men and women, to lower their gaze and guard themselves ({QR 24:30}).
- A hug between cousins of the opposite sex is not permitted, even in a family setting. Aisha said the Prophet's hand never touched the hand of a woman he was not allowed to marry (Sahih al-Bukhari 7214).
- You can still be warm and respectful: a friendly greeting, a smile, kind words and a hand on the chest or a nod instead of touching.
- With a cousin of your own sex, a hug is fine. For a young child, scholars are more relaxed.

If a relative is hurt by it, explain gently: I keep this out of respect for my religion, and I love you. For your own situation, ask a scholar you trust.
""",
  review='Standard ruling with a Qur\'an reference and Bukhari 7214 in plain text; a scholar should check.')

E('zakat-on-home',
  m=[r'\b(?:do i (?:have to |need to )?pay|is there|is) zakat\b.*\b(?:on|for)\b.*\b(?:my |our |a |the )?(?:house|home|flat|apartment|condo|primary residence|place i live in)\b', r'\bzakat on (?:my |our |a |the )(?:house|home|flat|apartment|condo)\b', r'\bis (?:my |our )?(?:house|home|flat|apartment|condo)\b.*\bzakat', r'\b(?:house|home|flat|apartment)\b.*\bzakatable\b'],
  go=['/zakat'],
  topic='zakat on a home',
  text="""
No zakat is due on the home you live in. Zakat is on wealth that grows or is held in reserve, not on things you use every day, such as your house, car, furniture and clothes.

It does matter in these cases:
- A property you bought to sell for profit: its market value counts as trade goods, and you pay 2.5% each year once the total is at or above the nisab.
- A property you rent out: the house itself is not zakatable by most scholars, but the rent you collect and save is, once it has been held for a lunar year and reaches the nisab.
- Money you are saving for a house: it is zakatable like any savings.
- A mortgage balance: scholars differ on whether instalments due soon can be deducted from your zakatable wealth, so ask your scholar for your own case.

The Zakat calculator in this app keeps your numbers on your device and fills in today's nisab.
""",
  review='Standard majority position without cited texts; a scholar should check each point.')

E('quran-while-driving',
  m=[r'\b(?:can|may|is it (?:ok|okay|allowed|permissible|halal|haram) (?:to|for me to)) (?:i )?(?:listen|play|recite|read)\b.*\b(?:quran|surah|recitation)\b.*\b(?:driv\w*|car|commut\w*|road|traffic|work)\b', r'\b(?:listen\w*|play\w*) (?:to )?(?:the )?(?:quran|recitation)\b.*\b(?:driv\w*|in the car|commut\w*)\b', r'\b(?:quran|recitation)\b.*\bwhile driving\b'],
  topic='Qur\'an while driving',
  text="""
Yes, listening to the Qur'an in the car is allowed and a good use of the time. Allah says to listen when it is recited and be silent, that you may receive mercy ({QR 7:204}), so give it your attention when you can.

- Do not let it take your focus off the road. Safety comes first; the Prophet ﷺ taught that you must not harm yourself or others, and driving carefully is part of your duty.
- You do not need wudu to listen. Touching the Arabic text is a separate question, and listening is fine in any state.
- If you have to pause for traffic, a call or a turn, pause. Resume later; nothing is lost.
- Reciting along from memory is fine too, as long as you are alert.

If you want a recitation with a translation, the Qur'an screen and the Player in this app play it for you.
""",
  go=['/quran'],
  review='Practical guidance; only a Qur\'an reference cited. A scholar should check.')

E('husband-not-praying',
  m=[r'\bmy (?:husband|wife|spouse|partner|fiance|fiancee)\b.*\b(?:doesnt|does not|dont|do not|never|not|wont|won t|stopped) (?:pray|praying|prays|fast|fasting)\b', r'\b(?:husband|wife|spouse)\b.*\b(?:doesnt|does not|never) (?:pray|pray at all|practice islam|practise islam|keep the faith)\b', r'\bmy (?:husband|wife|spouse)\b.*\b(?:not (?:a )?practicing|not religious|lost (?:his|her) faith)\b'],
  topic='spouse who does not pray',
  text="""
I am sorry, this is a real worry, and it is good that you care for him. Here is a calm way to approach it.

- Lead by example and with kindness. Allah tells us to enjoin prayer on our family and be steadfast in it ({QR 20:132}), and to invite with wisdom and good words ({QR 16:125}). Nagging and ultimatums usually push people further away.
- Choose a calm moment and say it as care, not blame: I miss praying with you, would you pray with me today?
- Make praying together easy: a shared Fajr alarm, a prayer spot, and the app's Prayer Times and How to Pray guide if he is unsure how to start.
- Ask what is behind it. Often it is shame about not knowing how, tiredness, or an old hurt, and it is easier to help once you know.
- Make dua for him, and be patient: hearts change slowly, and guidance is in Allah's hands.
- If it is hurting the marriage or the family, a trusted, wise elder or imam can help you both. Whether it affects the marriage itself is a question for a scholar, not for this app.

You are not alone in this, and a husband who does not pray is not beyond Allah's mercy. Would you like me to help you plan the conversation?
""",
  go=['/huda/guide?id=huda-prayer'],
  review='Pastoral advice with Qur\'an references only; a scholar should check the framing.')

E('restaurant-serves-alcohol',
  m=[r'\b(?:can|may|is it (?:ok|okay|allowed|permissible|halal|haram) (?:to|for me to)|ruling on|what is the ruling on|is it haram to)\b.*\b(?:eat|eating|dine|dining|sit|sitting|work|working|go|going)\b.*\b(?:restaurants?|cafes?|bars?|pubs?|places?)\b.*\b(?:alcohol|wine|beer|liquor|bar|serves? (?:alcohol|drinks))\b', r'\b(?:restaurants?|cafes?|pubs?)\b.*\b(?:serves?|sells?|has) (?:alcohol|wine|beer|liquor)\b', r'\b(?:eat|eating|dine|dining) (?:at|in) (?:a )?(?:restaurant|place|bar|pub)\b.*\b(?:alcohol|wine|beer|liquor)\b'],
  topic='eating at a restaurant that serves alcohol',
  text="""
Scholars differ, and most give this guidance.

- Eating halal food in a restaurant that also sells alcohol is allowed by many scholars, when you are not sitting at a table where alcohol is being served or drunk and the place is not mainly a bar. Alcohol itself is forbidden ({QR 5:90}).
- Many scholars dislike it, or say to avoid it, because of sitting among people who are drinking, and prefer another place when you have the choice.
- If you must (for work, a family event or travel), choose a table away from the drinks, order only halal or vegetarian food, and do not take part. Leaving when it becomes serious or when you are being pressed is better.
- Working as a waiter or server who handles alcohol is a different question: the Prophet ﷺ cursed everyone involved in alcohol, and most scholars say do not take that role.

For your own situation, ask a scholar you trust. The Masajid and Halal screen can help you find a halal place near you.
""",
  go=['/masajid'],
  review='Summarises scholarly views; a scholar should check each school and add sources.')

E('new-mom-tired-prayer',
  m=[r'\b(?:new|first[- ]time|nursing|breastfeeding|postpartum|post partum) (?:mom|mum|mother|mama)\b.*\b(?:pray|prayer|salah|fajr|tired|exhausted)\b', r'\b(?:i have|i just had|i am) (?:a )?(?:newborn|new baby|baby)\b.*\b(?:pray|prayer|salah|fajr|tired|exhausted|cant|can t)\b', r'\bi am (?:a )?(?:new )?(?:mom|mum|mother)\b.*\b(?:too tired|exhausted|no time|cant find time|can t find time)\b.*\b(?:pray|prayer|salah)\b', r'\b(?:newborn|baby)\b.*\b(?:cant|can t|hard to|struggl\w*) (?:pray|to pray|keep up)\b'],
  topic='praying as a tired new mother',
  go=['/huda/guide?id=huda-prayer'],
  text="""
Being tired with a new baby is real, and Allah does not burden anyone beyond what they can bear ({QR 2:286}). Here is what the religion allows.

- Postnatal bleeding (nifas): while it lasts, up to forty days, you do not pray and you do not have to make those prayers up. Fasting you miss is made up later. When the bleeding stops and you have done ghusl, you pray again.
- After that, pray as you are able. If you cannot stand because of pain or weakness, pray sitting; if you cannot sit, pray lying on your side (Sahih al-Bukhari 1117). Keep each prayer short and sound.
- Do not delay a prayer out of the time just because the baby is awake: pray at the start of its time when you can, or at the end of it if the baby needs you first.
- Wudu can be quick. If you are soiled by the baby, wash what is on your clothes or body and pray; the schools differ on small amounts, so ask a scholar for your case.
- Combining prayers is for real hardship only. Ask a scholar about it before you rely on it.

Allah loves small deeds that are kept up, and the dua of a mother is answered. Would you like a simple plan that fits around feeds and sleep?
""",
  review='Practical rulings; schools differ on details. A scholar should check, especially the nifas and combining points.')

E('mashallah-nonmuslim',
  m=[r'\b(?:can|may|is it (?:ok|okay|allowed|permissible|halal|haram) (?:to|for me to)) (?:i )?(?:say|saying|use|using)\b.*\b(?:mashallah|masha allah|alhamdulillah|inshallah|insha allah|bismillah|subhanallah|salam|assalamu alaikum)\b.*\b(?:non[- ]?muslims?|christians?|jews?|jewish|hindus?|atheists?|colleagues?|coworkers?|friends)\b', r'\b(?:non[- ]?muslims?|christian|christians|jewish)\b.*\b(?:mashallah|masha allah|alhamdulillah|inshallah|insha allah|bismillah)\b'],
  topic='saying Islamic phrases to non-Muslims',
  text="""
Yes, you may say phrases such as mashallah, alhamdulillah, inshallah and bismillah in front of or to non-Muslims. They are praise and remembrance of Allah, and saying them naturally is an easy form of da'wah. Explain what they mean if someone asks.

On greetings, scholars discuss two points:
- Starting with salam to a non-Muslim: some scholars say it is permitted as a sign of peace, and others say not to begin with the Islamic greeting; many suggest a general greeting such as good morning.
- Replying: if they greet you, reply in kind (Qur'an 4:86 tells us to answer a greeting with a better one or the same). If they say something unclear, the Prophet ﷺ said to answer wa alaykum.

Be kind and respectful: Allah tells us to be good and fair to those who do not fight us over religion ({QR 60:8}). If you want a ruling for your situation, ask a qualified scholar.
""",
  review='Mixed views stated without full sourcing; a scholar should check the greeting guidance.')

E('guard-dog',
  m=[r'\b(?:guard|watch|security|police|farm|hunting|herding|working|service|guide|sheep)\s*dogs?\b', r'\b(?:keep|keeping|have|having|own|owning|get|getting)\b.*\bdogs?\b.*\b(?:guard|protect\w*|watch|secur\w*|hunt\w*|herd\w*|farm|blind|disab\w*)\b', r'\bdogs?\b.*\b(?:to guard|for guarding|to protect|for protection|for hunting|for herding)\b'],
  topic='keeping a guard dog',
  text="""
Yes, keeping a dog for a real need, such as guarding a home or farm, herding, or hunting, is allowed. It is reported that the Prophet made an exception for dogs kept for these purposes, and that keeping a dog just as a pet is discouraged.

- Many scholars add dogs that help people, such as guide dogs for the blind or working dogs for protection.
- Keep the dog outside the living area, or away from the places where you pray, because of the hadith that angels of mercy do not enter a house with a dog or a picture. Scholars say the guard-dog exception covers the dog kept for a need.
- A dog's saliva is treated as impure by many schools, so wash anything it licks, as your school teaches. Schools differ on the details.
- Feed it and care for it kindly. Cruelty to any animal is forbidden.

For details in your school, ask a scholar you trust.
""",
  review='Standard ruling stated in general terms with no hadith numbers; schools differ on details. A scholar should check.')

E('national-anthem',
  m=[r'\b(?:national )?anthem\b', r'\b(?:stand|standing|salute|saluting|sing|singing|pledge|pledge of allegiance)\b.*\b(?:flag|national anthem|anthem|allegiance)\b', r'\bflag\b.*\b(?:haram|allowed|permissible|shirk|stand|salute|pledge)\b'],
  topic='standing for a national anthem or flag',
  text="""
Scholars differ, and most focus on what is in your heart and what the words say.

- Standing quietly out of courtesy, the way you would stand for an elder, is allowed in the view of many scholars, because it is not worship and no one is being glorified over Allah.
- The issue is what you say or do. Do not say words that praise or ask for something from anyone but Allah, and do not say words that go against Islam. You can stand without singing.
- Some scholars say not to stand at all, so that no one thinks you are honouring a symbol. If you decline, do it politely and give a short reason, such as: I stand for Allah in prayer and I show respect in other ways.
- A pledge that has no sin in it, such as promising to be a loyal and honest citizen, is allowed. Allah tells you to keep a promise that is lawful ({QR 5:1}).
- At school, work or the army, do not put yourself in hardship. Choose the path that keeps your faith and avoids needless conflict.

For your own situation, ask a scholar you trust.
""",
  review='Scholars differ; stated in general terms with one Qur\'an reference. A scholar should check.')

E('fear-of-death',
  m=[r'\b(?:i am|im|i m|so|very|really|always|constantly)?\s*(?:scared|afraid|terrified|frightened|fearful|anxious|worried) (?:of|about) (?:dying|death|my death|passing away)\b', r'\b(?:fear|fears|fearing) (?:of )?(?:dying|death)\b', r'\bwhy (?:am i|do i feel) (?:so )?(?:scared|afraid) (?:of )?(?:dying|death)\b'],
  topic='fear of death',
  text="""
Fear of death is human, and you are not wrong or weak for feeling it. Even the prophets were people who felt fear, and Islam does not ask you to switch the feeling off.

What Islam gives is a way to hold it. Every soul will taste death ({QR 3:185}), so it is a door that every person goes through, not a punishment that is waiting for you alone. The believer is taught to prepare gently, not to live in dread: keep the five prayers, make up what you missed, ask forgiveness often, and be kind to people. Allah's mercy is wide ({QR 39:53}), and He is closer to you than you fear.

Some small steps that help many people: say the dua for forgiveness after each prayer, remember Allah often because hearts find rest in remembering Him ({QR 13:28}), and talk to someone you trust about it.

If the fear feels constant, takes over your days, or comes with panic, please speak to your doctor or a counsellor as well: that is care, and not a lack of faith. If you ever feel you want to end your life, tell me and I will point you to people who can help right now.
""",
  review='General comfort with Qur\'an references only; no ruling is claimed. A scholar or counsellor should check.')

E('ghusl-in-pool',
  m=[r'\b(?:ghusl|ghus l|major ritual (?:wash|bath)|ritual (?:bath|wash))\b.*\b(?:pool|swimming|sea|ocean|lake|river|bath ?tub|bathtub)\b', r'\b(?:pool|swimming|sea|ocean|lake|river|bath ?tub|bathtub)\b.*\b(?:ghusl|ritual (?:bath|wash))\b', r'\bcan i (?:do|take|make) ghusl in (?:a|the) (?:pool|sea|ocean|lake|river|bath ?tub|bathtub)\b'],
  topic='ghusl in a pool or bath',
  text="""
Yes, ghusl is valid in a pool, the sea, a lake or a bathtub as long as the water is clean and pure and reaches your whole body, including the hair and skin, with the intention (niyyah) of purifying yourself.

What matters:
- The water must be pure. Water in a pool that has chlorine is still valid for purification according to most scholars.
- Rinse your mouth and nose and make sure water reaches your whole body, including under the arms and behind the ears.
- Do the washing of any impurity from your body first, and make sure nothing blocks the water, such as waterproof makeup or thick paint.
- Just swimming does not count unless you intend it as ghusl and have covered everything above.

The Ghusl guide in this app walks through the steps, in order.
""",
  go=['/huda/guide?id=huda-ghusl'],
  review='Standard rulings in general terms; schools differ on details such as the order. A scholar should check.')

E('holiday-party-invite',
  m=[r'\b(?:christmas|xmas|holiday|office|work|diwali|easter|halloween|new year|new year s|end of year|company) party\b', r'\b(?:invited|invite|invites|invitation)\b.*\b(?:christmas|xmas|diwali|easter|halloween|new year|wedding|party)\b.*\b(?:can i|should i|go|attend|join|allowed|ok|okay|haram)\b', r'\b(?:can|should|may) i (?:go to|attend|join|come to) (?:a |the |my )?(?:christmas|xmas|diwali|easter|halloween|new year|work|office|colleague s|coworker s|friend s)\b.*\b(?:party|dinner|celebration|gathering)\b'],
  topic='attending a non-Muslim holiday or work party',
  text="""
Many scholars say you may go to a work or family gathering of non-Muslim neighbours and colleagues, as long as you do not take part in anything forbidden. Allah does not forbid kindness and fairness to those who do not fight you over faith ({QR 60:8}), and believers are told to help one another in goodness and not in sin ({QR 5:2}).

What decides it:
- Is it a social meal or gathering, or a religious act? Sharing a table is one thing; taking part in a religious ritual or prayer is another and is not for a Muslim.
- Will there be alcohol, pork or free mixing that crosses your lines? You can attend and politely decline. Juice or water in your hand ends most questions, and you can say you are fasting or do not drink.
- Can you keep your prayer? Step out at prayer time, or arrive late and leave early.

If the party is a religious celebration, many scholars advise attending only briefly, or sending a kind note instead. A few say not to attend at all. If it is an important work event, keep to your values quietly and respectfully, and ask a scholar you trust about your own situation.
""",
  review='Scholars differ on attending; general guidance with two Qur\'an references. A scholar should check.')

E('quran-in-bathroom',
  m=[r'\b(?:read|reading|recite|reciting|listen|listening|say|saying)\b.*\b(?:quran|koran|surah|ayah|verses?|dhikr)\b.*\b(?:bathroom|toilet|restroom|washroom|shower|bath|bathtub)\b', r'\b(?:bathroom|toilet|restroom|washroom|shower)\b.*\b(?:read|reading|recite|reciting|listen|listening)\b.*\b(?:quran|koran|surah|ayah|verses?)\b', r'\b(?:take|bring|carry|carrying|taking)\b.*\b(?:quran|koran|mushaf|phone with (?:a )?quran)\b.*\b(?:bathroom|toilet|restroom|washroom)\b'],
  topic='the Qur\'an and the bathroom',
  text="""
Scholars say the Qur'an should be kept away from the toilet. The main points:

- Do not recite the Qur'an while you are relieving yourself in the toilet. It is also better not to speak of Allah aloud there. You can remember Allah silently in your heart, and say the short du'a taught for entering and leaving.
- Do not carry a printed copy of the Qur'an into the toilet. Leave it outside, in a clean place.
- A phone or tablet with a Qur'an app is treated more lightly by many scholars, because the verses are not written on it as a book. Still, avoid opening or reading the Qur'an on it while in the toilet. Many scholars also say to keep it out of sight or silent.
- A shower or bath area is different from the toilet itself. Scholars differ: some allow quiet recitation there if there is no impurity, and others prefer waiting until you are out.

If you are playing a recitation and need the toilet, pause it first. If you went in by mistake, there is no sin on you. Just stop and carry on afterwards.
""",
  review='Scholars differ on screens and shower areas; general guidance with no references. A scholar should check.')

E('rennet-cheese',
  m=[r'\brennet\b', r'\bcheese\b.*\b(?:halal|haram|allowed|permissible|enzymes?|animal|pork|vegetarian)\b', r'\b(?:halal|haram|allowed|permissible)\b.*\bcheese\b', r'\benzymes?\b.*\b(?:halal|haram|cheese)\b'],
  topic='cheese and rennet',
  text="""
Rennet is the enzyme used to set cheese, and its source decides the answer.

- Plant, microbial or "vegetarian" rennet is halal. Many cheeses use it, and the label often says so.
- Rennet from a calf or lamb slaughtered the Islamic way is halal.
- Rennet from a pig is haram, as pork is ({QR 2:173}).
- Rennet from an animal that was not slaughtered the Islamic way is where scholars differ. Some, including the Hanafi school, say the enzyme is changed so much in making cheese that the cheese is permitted (a view called istihala). Others say it stays impure and the cheese is not allowed. Many halal certifiers take the stricter view.

In practice: choose cheese labelled halal, vegetarian or microbial, and avoid it if the label only says "rennet" or "enzymes" and you cannot tell the source. Cheese from the countries and brands you trust is a matter of your scholar's view. If you ate it without knowing, there is no sin on you.
""",
  review='Scholars differ on istihala; stated with one Qur\'an reference. A scholar should check.')

E('mosque-entry-dua',
  m=[r'\b(?:dua|supplication|du a|what (?:do i|should i|to) (?:say|recite))\b.*\b(?:entering|enter|going into|going in|walking into|leaving|exit(?:ing)?|coming out of)\b.*\b(?:mosque|masjid)\b', r'\b(?:entering|enter|leaving)\b.*\b(?:mosque|masjid)\b.*\b(?:dua|supplication|du a|say|recite)\b', r'\bmosque\b.*\b(?:entry|entrance|exit) (?:dua|supplication)\b'],
  topic='the du\'a for entering and leaving the mosque',
  text="""
When you enter the mosque, enter with your right foot and say Bismillah, send blessings on the Prophet ﷺ, and say: Allahumma iftah li abwaba rahmatik, meaning "O Allah, open for me the doors of Your mercy."

When you leave, step out with your left foot, say Bismillah and blessings on the Prophet ﷺ, and say: Allahumma inni as'aluka min fadlik, meaning "O Allah, I ask You for Your bounty."

This is reported by Muslim. After you enter, pray two rak'ahs of greeting the mosque before you sit, as the Prophet ﷺ taught.

You can find more du'as in the Dhikr and Du'a screen.
""",
  review='Standard du\'a text from the shelf card (Muslim 713); the greeting-the-mosque sunnah is stated in general terms. A scholar should check.')

E('dua-any-language',
  m=[r'\b(?:make|making|say|saying|ask|asking|pray|praying)\b.*\bdu ?a\b.*\b(?:in )?(?:english|my own language|my language|urdu|punjabi|hindi|bengali|turkish|french|spanish|any language|own words|native language|arabic)\b', r'\bdo i (?:have to|need to|must) (?:make|say) (?:du ?a|dua) in arabic\b', r'\b(?:du ?a|dua) in (?:english|urdu|my own language|my language|any language|own words|other languages)\b', r'\b(?:allah|god) (?:understand|understands|hear|hears) (?:du ?a|dua|prayers?) in (?:english|any language|other languages)\b'],
  topic='making du\'a in your own language',
  text="""
Yes. You can make du'a in English or in any language you speak. Allah knows every language and every heart. He says He is near, and answers the caller when they call on Him ({QR 2:186}), and He invites you to call on Him ({QR 40:60}). Speaking from your heart in your own words is often when du'a is most sincere.

Arabic matters for the fixed words of the prayer: the Qur'an you recite in salah, the takbir, tashahhud and the adhan. For the du'as taught by the Prophet ﷺ, it is best to learn and say them in Arabic too, with their meaning, but you do not need to wait until you know Arabic to ask Allah for what you need.

Within the prayer itself, scholars differ about adding your own du'a in another language: many say to keep it to Arabic inside the prayer and to speak freely in your own language after the salam and in sujood outside the fixed words. Ask a scholar you trust about your situation.
""",
  review='Scholars differ about non-Arabic du\'a inside the prayer; two Qur\'an references. A scholar should check.')

E('gay-friend-treatment',
  m=[r'\b(?:friend|brother|sister|cousin|coworker|co worker|colleague|neighbou?r|classmate|roommate|son|daughter|uncle|aunt|boss|teacher)\b.*\b(?:is|are|was|came out as|turned) (?:gay|lesbian|bisexual|trans|transgender|lgbt\w*|queer)\b', r'\b(?:gay|lesbian|lgbt\w*|homosexual|transgender|queer) (?:friend|brother|sister|cousin|coworker|colleague|neighbou?r|classmate|roommate|son|daughter|people|person)\b', r'\bhow (?:should|do|can) i (?:treat|act with|behave with|talk to|respond to) (?:a |my )?(?:gay|lesbian|lgbt\w*|homosexual|trans\w*) (?:person|people|friend|colleague|coworker|neighbou?r|classmate|brother|sister|cousin|son|daughter)\b'],
  topic='treating a gay friend or relative',
  text="""
Islam holds two things together here, and you can hold both.

First, the classical Muslim position is that same-sex acts are not permitted. Scholars do not change that, and you do not have to pretend you believe otherwise.

Second, every person has dignity. Allah says He has honoured the children of Adam ({QR 17:70}), and He commands justice even toward people you disagree with ({QR 5:8}). Insulting, bullying, shaming or harming anyone is wrong. Cutting someone off is not required either.

In practice: be kind, polite and fair. Keep the friendship or the family tie, and keep your own values calmly if it comes up. Do not preach at them, and do not join in anything you believe is wrong. If they ask your view, you can say it gently and honestly. You can make du'a for them, as you would for anyone, that Allah guides us all and keeps us on the path.

If you are in a hard conversation, an imam or counsellor you trust can help you handle it well.
""",
  review='Standard position plus dignity and justice, two Qur\'an references; sensitive topic. A scholar should check.')

E('cousin-marriage',
  m=[r'\b(?:first )?cousins?\b.*\b(?:marry|marriage|married|marrying|halal|haram|allowed|permissible|nikah)\b', r'\b(?:marry|marriage|marrying)\b.*\bcousins?\b'],
  topic='marrying a cousin',
  text="""
Marrying a first cousin is permitted in Islam. The Qur'an lists the relatives a person may never marry ({QR 4:23}), and cousins are not among them. The Qur'an also mentions the Prophet's own cousins in the context of marriage ({QR 33:50}).

Permitted is not the same as right for you. Check the usual things: the person's faith and character, and whether you both want it freely, with no family pressure. Doctors also advise cousins who plan to marry, especially when a condition already runs in the family, to see a genetic counsellor first. That is care, not a religious objection.
""",
  review='General ruling with two Qur\'an references and a medical-counselling note. A scholar should check.')

E('wudu-cast',
  m=[r'\b(?:cast|plaster|splint|bandage|dressing|stitches|brace)\b.*\b(?:wudu|ablution|ghusl|wash|prayer|pray)\b', r'\b(?:wudu|ablution|ghusl)\b.*\b(?:cast|plaster|splint|bandage|dressing|stitches|brace)\b'],
  topic='wudu with a cast or bandage',
  text="""
If part of the body you wash for wudu is in a cast, splint or bandage, you do not have to remove it. Scholars say to wash the rest of the limb as usual and wipe once, with wet hands, over the cast or bandage. This is called wiping over a bandage (masah ala al-jabira). It rests on the principle that Allah has placed no hardship on you in the religion ({QR 22:78}).

Points scholars mention:
- Wipe over the whole cast, or most of it. You do not need to put it on after wudu.
- If wiping over it would harm the wound, or the wound cannot be wetted, wipe only what is safe, or use tayammum if a doctor says even that is unsafe. Ask a scholar which applies to you.
- It stays valid until you remove the cast, or until the injury heals. For a bath (ghusl), the same wiping applies.
""",
  review='General guidance with one Qur\'an reference. A scholar should check the details of your case.')

E('first-muslim',
  m=[r'\bwho (?:was|is) the first (?:muslim|convert|person to (?:accept|embrace|believe in) islam|believer|to (?:accept|embrace) islam)\b', r'\bfirst (?:person|man|woman|child|one) to (?:accept|embrace|believe in|become muslim|convert to) (?:islam|the prophet)\b'],
  topic='the first Muslims',
  text="""
Among the Prophet's people, the first to accept his message were these, and the sources record all of them:
- Khadijah bint Khuwaylid, the Prophet's wife. Most scholars say she was the first person to believe in him.
- Abu Bakr as-Siddiq, the first free adult man to accept Islam.
- Ali ibn Abi Talib, then a boy, the first child to accept it.
- Zayd ibn Haritha, the first freed slave to accept it.

Many scholars add that the first Muslim in the wider sense is far older. The Qur'an says Ibrahim gave his followers the name Muslim long before ({QR 22:78}), meaning those who submit to Allah. Every prophet called people to that same submission.
""",
  review='Historical summary of the early Muslims. A scholar should check.')

E('hajj-with-loan',
  m=[r'\b(?:hajj|umrah)\b.*\b(?:loan|debt|debts|borrow|borrowed|owe|in debt|credit)\b', r'\b(?:loan|debt|debts|borrow|borrowed|owe|in debt)\b.*\b(?:hajj|umrah)\b'],
  topic='Hajj and debt',
  text="""
Hajj is required only on someone who is able to make the journey ({QR 3:97}). Scholars say ability includes having the money for the trip and for the family you leave behind, beyond what you need for your debts.

- If you owe a debt that is due, most scholars say to pay it first. Hajj is not required on you while it stands.
- If the creditor agrees to wait, or the debt is not yet due and you can still meet it, some scholars allow Hajj. Ask the person you owe.
- Taking out a loan to pay for Hajj is not required, and a loan with interest is not allowed. Many scholars advise saving up and going when you can, instead.

Delaying Hajj for a valid reason is not a sin. Speak to a scholar about your own money and debts.
""",
  review='General guidance with one Qur\'an reference. A scholar should check.')

E('dog-wudu',
  m=[r'\b(?:touch|touched|touching|pet|petted|petting|lick|licked|licks|licking)\b.*\b(?:dog|puppy)\b.*\b(?:wudu|ablution|break|breaks|pray|prayer|najis|impure|clean)\b', r'\b(?:dog|puppy)\b.*\b(?:wudu|ablution)\b', r'\b(?:wudu|ablution)\b.*\b(?:dog|puppy)\b'],
  topic='dogs and wudu',
  text="""
Touching a dog does not break your wudu. The things that break wudu are the ones scholars list, such as relieving yourself, passing wind, and deep sleep, and a dog's touch is not one of them.

What scholars differ on is whether a dog's saliva is impure:
- Shafi'i and Hanbali scholars say yes. If a dog licks you or your clothes, wash the place; many follow the practice of washing it seven times, once with earth.
- Hanafi scholars also treat the saliva as impure but do not fix the number.
- Maliki scholars say a dog is pure, and the washing for a dog's licking is an act of worship, not a matter of impurity.

If you pet a dog with dry fur and your hands are clean, there is nothing to wash. If it was wet, wash what touched it, then pray. A guard or herding dog is allowed; scholars ask you not to keep a dog without need. Ask a scholar of your school for your case.
""",
  review='Schools differ on dog saliva; general guidance with no references. A scholar should check.')

E('forgive-father',
  m=[r'\b(?:cant|cannot|can not|hard to|unable to|struggle to|struggling to|wont|will not|how (?:do|can) i)\b.*\bforgive\b.*\b(?:father|dad|mother|mom|mum|parent|parents)\b', r'\bforgive\b.*\b(?:my )?(?:father|dad|mother|mom|mum|parent|parents)\b'],
  topic='forgiving a parent who hurt you',
  text="""
Being hurt by a parent is real pain, and being unable to forgive yet does not make you a bad Muslim. Forgiveness is a road, not a switch.

What the Qur'an says about it: the reward of one who forgives and makes things right is with Allah ({QR 42:40}). And believers are asked to forgive and overlook, because we hope Allah forgives us ({QR 24:22}).

Things scholars and counsellors point out:
- Forgiving does not mean saying it was fine, and it does not mean letting the harm carry on. You can forgive in your heart and still keep your distance.
- Honouring parents is a duty, but it never means putting yourself in danger. If a parent is abusing you, your safety comes first, and you may keep away from them.
- You can ask Allah to soften your heart and to heal it, and make du'a for them to be guided, even while you are hurting.
- Talking it through with a trusted counsellor, imam or friend often helps more than carrying it alone. If you are in danger now, please speak to someone you trust or the emergency line for your area.
""",
  review='Care-focused answer with two Qur\'an references and a safety note. A scholar should check.')

E('dating-non-muslim',
  m=[r'\b(?:girlfriend|boyfriend|dating|date|in love)\b.*\b(?:non muslim|nonmuslim|not muslim|christian|jewish|hindu|atheist|catholic|sikh|buddhist)\b', r'\b(?:non muslim|nonmuslim|not muslim|christian|jewish|hindu|atheist|catholic|sikh|buddhist)\b.*\b(?:girlfriend|boyfriend|dating|date|in love|relationship)\b'],
  topic='a relationship with a non-Muslim',
  text="""
Islam does not allow a romantic or physical relationship outside marriage, with a Muslim or a non-Muslim. The way for a couple is marriage, and so the first question is whether marriage is the aim.

On marriage between a Muslim and a non-Muslim, scholars say:
- A Muslim man may marry a chaste Jewish or Christian woman ({QR 5:5}). Some scholars advise against it in practice.
- A Muslim woman may not marry a non-Muslim man, and a Muslim man may not marry a woman who is a polytheist or has no faith ({QR 2:221}). If a partner accepts Islam freely and for real, that changes things.

Practical steps many scholars suggest: be honest with the person about where you stand, keep the relationship from becoming physical or secret, involve your family or a trusted imam early, and treat them with respect and kindness whatever happens. If you have already crossed a line, turn to Allah in repentance. His mercy is wide, and the door is open.
""",
  review='General guidance with two Qur\'an references. A scholar should check.')

E('cry-in-prayer',
  m=[r'\b(?:cry|cries|crying|cried|weep|weeping|wept|tears)\b.*\b(?:prayer|salah|salat|pray|praying|sujood|sajdah|sujud|dua|quran)\b', r'\b(?:prayer|salah|salat|pray|praying|sujood|sajdah)\b.*\b(?:cry|crying|weep|weeping|tears)\b'],
  topic='crying in prayer',
  text="""
Crying in prayer is allowed, and it is praised when it comes from fear or love of Allah, or from feeling His closeness. The Qur'an describes people who fall down in prostration weeping as the Qur'an is recited to them ({QR 17:109}), and it describes the prophets in the same way ({QR 19:58}).

Scholars say:
- Tears do not break your prayer.
- Quiet sobbing is fine. Loud wailing, or sobbing that forms clear words, is where some scholars say the prayer may need repeating. Ask a scholar afterwards if you are unsure.
- If crying in prayer comes with heavy sadness for a long time, it is also fine to talk to someone you trust about how you are.

Many people find prayer is where their heart is lightest. There is no shame in tears.
""",
  review='General ruling with two Qur\'an references. A scholar should check.')

E('islamic-will',
  m=[r'\b(?:write|writing|make|making|draw up|draft|leave|leaving) (?:a |my |an )?(?:islamic )?(?:will|wasiyyah|wasiya|wasiyat|wasiyyat)\b', r'\bwasiyy?ah?\b', r'\b(?:islamic|muslim|sharia|shariah) will\b', r'\b(?:can|should|do|must) i (?:write|make|have) (?:a |my )?will\b'],
  topic='writing a will',
  text="""
Yes, a Muslim may write a will, and it is encouraged to write one down. The Qur'an places inheritance after any bequest and any debt ({QR 4:11}).

The rules scholars give:
- A bequest may be up to one third of your estate, and no more, unless the heirs agree to it. The Prophet ﷺ limited it to a third.
- It is not for someone who is already an heir. The fixed shares of the Qur'an go to the heirs, and a will cannot change those. A will is for people who are not heirs, such as a grandchild whose parent has died, a friend, or a charity.
- Write your debts, what you owe in zakat, missed fasts and any amanah (things held for others), so that they are settled first.
- Name who should wash and bury you, and any wishes for your funeral.

In Canada, a will must also meet your province's law to be valid. A lawyer who knows Islamic inheritance can write one that satisfies both. A scholar can check the shares.
""",
  review='General guidance with one Qur\'an reference. A scholar and a local lawyer should check.')

E('baby-name-choosing',
  m=[r'\bwhat (?:should|shall|can|do) (?:we|i) (?:name|call) (?:the |my |our |this )?(?:baby|child|son|daughter|newborn)\b', r'\bname (?:the |my |our )?baby\b', r'\bchoos\w* (?:a )?(?:names?) for (?:the |my |our )?(?:baby|child|son|daughter)\b', r'\bbaby names?\b'],
  topic='choosing a name for a baby',
  text="""
Scholars give these points on naming a child:
- Choose a name with a good meaning. The Prophet ﷺ changed names that had a bad meaning.
- Names of servitude to Allah are the most loved, such as Abdullah and Abd al-Rahman. Any of the names of Allah with "Abd" in front works.
- Names of the prophets, the companions and the righteous are good: Ibrahim, Yusuf, Maryam, Khadijah, Aisha, Fatimah, Umar, Ali and many more.
- Do not give a name that claims what belongs to Allah alone, or one that praises yourself, or one with a bad or unclear meaning.
- Boys and girls should be given names that suit them. Many scholars advise against names copied from a different faith's worship.
- It is the father's right to choose, and it is kind to agree with the mother. The name is usually given on the seventh day, with the aqiqah, though it can be given earlier.

Check the meaning in Arabic before you decide, and ask your family what the name will sound like where you live.
""",
  review='General naming guidance. A scholar should check.')

E('birth-control',
  m=[r'\b(?:birth control|contraception|contraceptive|contraceptives|family planning|the pill|iud|condoms?|spacing (?:my |our )?(?:kids|children|pregnancies)|prevent (?:a )?pregnancy|avoid (?:a )?pregnancy)\b'],
  topic='birth control',
  text="""
Most scholars say that temporary birth control is permitted when husband and wife both agree. The companions practised withdrawal in the Prophet's time, and he did not forbid it, so scholars apply the same ruling to other temporary methods that do no harm.

Points scholars mention:
- Both spouses should agree. A wife has a right to children, and so does a husband.
- Methods that cause an early miscarriage, or that harm the woman's health, are not allowed.
- Permanent sterilisation is not allowed unless there is a serious medical need.
- Spacing children for the health of the mother or for a good reason is accepted by most scholars. Avoiding children out of fear of poverty is something the Qur'an warns against ({QR 17:31}).

A doctor can tell you which methods are safe for you. Ask a scholar about your own situation.
""",
  review='General ruling with one Qur\'an reference. A scholar and a doctor should check.')

E('ivf-islam',
  m=[r'\b(?:ivf|in vitro|test tube baby|fertility treatment|fertility treatments|egg donor|sperm donor|surrogate|surrogacy|artificial insemination|iui)\b'],
  topic='IVF and fertility treatment',
  text="""
Scholars generally say fertility treatment is allowed when it uses the husband's sperm and the wife's egg, within a valid marriage. This includes IVF, and the embryos must be put back into the wife while the marriage lasts.

What scholars say is not allowed:
- Sperm, eggs or embryos from a donor outside the marriage.
- Surrogacy, where another woman carries the child. Most contemporary councils do not allow it.

Other points raised: the number of embryos made, what happens to any left over, and that the treatment must be done by a doctor you trust and not expose the body more than needed. Seeking treatment for infertility is itself encouraged, since the Prophet ﷺ taught that Allah sent down a cure for every illness.

This is a general ruling. Ask a scholar who knows your case, and your doctor about the medical side.
""",
  review='General ruling from contemporary fiqh councils. A scholar and a doctor should check.')

E('organ-donation',
  m=[r'\borgan (?:donation|donor|donors|transplant|transplants)\b', r'\b(?:donate|donating|give|giving|sell|selling|receive|receiving) (?:a |my |an |one of my )?(?:organs?|kidney|kidneys|liver|cornea|corneas|heart)\b', r'\bdonat\w* (?:my )?(?:body|blood)\b'],
  topic='organ donation',
  text="""
Many contemporary scholars and fiqh councils allow organ donation and transplants. Saving a life is a great good ({QR 5:32}). The usual conditions:

- From a living person: you may give an organ or part you can live without, such as one kidney or part of the liver, if it does not put your own life at serious risk, and if you give freely and without pressure.
- From a deceased person: allowed by most councils with the person's earlier consent or the family's permission, and when it truly saves another life.
- Selling organs is not allowed. Giving one as a gift, or receiving a fair cover of costs, is not the same as buying and selling.
- An organ may not be taken from a person who is still alive in a way that ends his life.

Giving blood is allowed and rewarded by most scholars. Some scholars disagree on organs from the dead. If you are considering it, a scholar and your doctor can help you decide.
""",
  review='Summary of contemporary fiqh council views, with one Qur\'an reference. A scholar should check.')

E('abortion-islam',
  m=[r'\babortion\b', r'\babort (?:a |the |my )?(?:baby|pregnancy|child|fetus|foetus)\b', r'\bterminat\w* (?:a |the |my )?pregnancy\b'],
  topic='abortion',
  text="""
Most scholars treat abortion as a serious matter. A common summary of the views:

- After the soul is breathed into the child, taken by many scholars to be at 120 days, abortion is not allowed, except to save the mother's life.
- Before that, scholars differ. Some say it is not allowed without a valid reason. Others, including some Hanafi and Maliki scholars, allow it for a real reason in the early weeks. Most contemporary scholars say it is allowed in the early weeks only for a serious reason, such as a risk to the mother's health.
- If the pregnancy puts the mother's life in danger, scholars allow ending it, since the life of the mother takes priority.

If you or someone you know is facing this choice, please speak to a doctor and to a scholar you trust soon, since the time matters. If you are afraid or under pressure, you are not alone, and you can talk to a counsellor.
""",
  review='Views differ by school and time; sensitive topic. A scholar should check.')

E('wife-working-husband',
  m=[r'\b(?:my )?(?:husband|hubby)\b.*\b(?:quit|leave|stop|give up|forbid\w*|stop me|wants me)\b.*\b(?:job|work|working|career)\b', r'\b(?:can|may|is) (?:a |the )?(?:wife|woman|muslim woman|women)\b.*\b(?:work|working|job|career)\b', r'\b(?:husband|wife)\b.*\b(?:right|allowed|permission)\b.*\b(?:job|work|working)\b', r'\bwomen? (?:work|working|jobs|careers?) (?:in|and) islam\b'],
  topic='a wife working',
  text="""
Islam does not forbid a woman from working in halal work. The Qur'an and the early community mention women who traded and worked, and Khadijah, the Prophet's wife, was a businesswoman.

What scholars say about marriage and work:
- Her earnings are hers. A husband is responsible for maintaining the household, and a wife is not required to spend her own money on it, although she may if she wishes.
- Scholars differ on whether a husband may stop his wife from working. Many say he may ask her to stay home if the work harms the home or the marriage, or if it was not agreed. Many also say that if she worked when they married and he agreed, he cannot take it away without her consent.
- Both are told to consult each other ({QR 42:38}). The best result is a plan you both agree to, for the children, the home and the money.

If a decision is being forced on you, or you are afraid, you can talk to a trusted imam or a counsellor for help. This is general information, not a fatwa.
""",
  review='Scholars differ on a husband\'s right; general guidance with one Qur\'an reference. A scholar should check.')

E('prayer-clothing',
  m=[r'\b(?:pray|prayer|salah|salat|praying)\b.*\b(?:jeans|t ?shirt|shorts|trousers|pants|skirt|hoodie|pyjamas|pajamas|sweatpants|clothes|clothing|dress)\b', r'\b(?:jeans|t ?shirt|shorts|trousers|pants|skirt|hoodie|pyjamas|pajamas|sweatpants)\b.*\b(?:pray|prayer|salah|praying)\b', r'\bwhat (?:should|do) i wear (?:to|for|in) (?:pray|prayer|salah)\b', r'\bawrah\b.*\b(?:prayer|salah)\b'],
  topic='clothes for prayer',
  text="""
Ordinary clothes are fine for prayer if they meet these conditions:
- They cover the awrah. For a man, from the navel to the knees at the least. For a woman, the whole body except the face and hands.
- They stay covering in every position. Check that a shirt does not ride up and show your back when you bow or prostrate, and that trousers do not slip down.
- They are clean, and not see-through.
- They are not tight enough to show the shape of the awrah. Many scholars say this is disliked, and some say it makes the prayer invalid if the skin or the shape is clear.

A man in jeans and a T-shirt can pray, if the shirt is long enough to cover his back in prostration. Covering the shoulders is recommended for men. A woman prays in a loose long garment or a headscarf and a long top with trousers or a skirt, so that the whole body is covered.

If you have no covering clothes at hand, pray in what you have rather than miss the time, and make up what you can.
""",
  review='General guidance on the conditions of covering. A scholar should check.')

E('touch-private-part-wudu',
  m=[r'\b(?:touch|touched|touching|touches)\b.*\b(?:private part|private parts|genitals?|penis|vagina|awrah|my private)\b', r'\b(?:private part|private parts|genitals?|penis|vagina)\b.*\b(?:wudu|prayer|break|breaks|invalidate)\b'],
  topic='touching the private part and wudu',
  text="""
Scholars differ on whether touching your private part breaks wudu.

- The Maliki, Shafi'i and Hanbali schools say that touching the front private part directly with the palm of the hand breaks wudu.
- The Hanafi school says it does not break wudu.
- Touching over clothing does not break it in any school.

If it happened in prayer and you follow a school that says it breaks wudu, you leave the prayer, make wudu again, and start the prayer again. It is not a sin if it was a slip. If you follow the Hanafi view, you carry on.

If you often doubt whether you touched it, treat it as not having happened, since doubt does not cancel wudu. Ask a scholar of your school.
""",
  review='Schools differ; general guidance. A scholar should check.')

E('partner-cheated-business',
  m=[r'\b(?:business )?partner\b.*\b(?:cheat\w*|defraud\w*|stole|stolen|scam\w*|lied|took my money|swindl\w*)\b', r'\b(?:cheated|defrauded|scammed|swindled|robbed) (?:me|us)\b.*\b(?:business|money|deal|partner|contract)\b', r'\bsomeone (?:cheated|scammed|stole from) me\b'],
  topic='being cheated in business',
  text="""
Being cheated hurts, and you have a right to your money. The Qur'an forbids taking one another's wealth wrongfully ({QR 4:29}), so what was taken wrongly remains yours to claim.

Steps scholars suggest:
- Gather proof: contracts, messages, bank records and witnesses.
- Speak to him first, calmly, in writing. Many disputes end here.
- If that fails, use a trusted mediator or a Muslim arbitrator. Courts of the country are also a valid way to recover what is owed, and many scholars say you should use them when the matter is real.
- Do not cheat back. Wrong is not answered with wrong; you may only take what is yours.
- Forgiving brings a reward with Allah, but you are not asked to give up your money if it would harm you. The Qur'an allows a fair repayment for a wrong, and says forgiving and making things right has a reward with Allah ({QR 42:40}).

Make du'a for fairness, and ask a scholar or a lawyer for your case.
""",
  review='General guidance with two Qur\'an references; not legal advice. A scholar and a lawyer should check.')

E('slavery-islam',
  m=[r'\bslaver(?:y|ies)\b', r'\bslaves?\b.*\bislam\b', r'\bislam\b.*\bslaves?\b', r'\b(?:enslav\w+|owning (?:a )?slaves?)\b'],
  topic='slavery in Islam',
  text="""
Slavery existed in every society long before Islam. Islam did not start it. What the sources did was narrow it and push it toward its end.

What the Qur'an and Sunnah do:
- Freeing a person is praised as a great act of worship ({QR 90:13}).
- Freeing a slave is the penalty for several wrongs, such as breaking an oath or killing by mistake ({QR 4:92}), so that more people were freed.
- Slaves were to be treated as brothers and sisters. The Prophet ﷺ said to feed them from what you eat and clothe them from what you wear, and not to burden them beyond what they can bear.
- Hitting or harming a slave was a reason for freeing them.

Today: scholars across the schools say that taking a free person and making them a slave, trafficking people, forced labour and debt bondage are forbidden. The Prophet ﷺ warned that Allah will stand against the one who sells a free person. No Muslim may do any of this, and the old rules about owning a person do not give permission for any modern practice.

If you want to go deeper, a scholar of fiqh can walk through the history and the verses.
""",
  review='Sensitive topic. General summary with Qur\'an references only. A scholar should check.')

E('work-sell-alcohol-pork',
  m=[r'\b(?:sell|selling|serve|serving|stock|stocking|pour|pouring|deliver|delivering|carry|carrying)\b.*\b(?:alcohol|liquor|wine|beer|pork|bacon|ham)\b', r'\b(?:work|working|job|employed|cashier|waiter|waitress|bartender|server)\b.*\b(?:alcohol|liquor|bar|pork|bacon)\b', r'\b(?:alcohol|liquor|pork)\b.*\b(?:store|shop|business)\b.*\b(?:own|open|run|work)\b'],
  topic='working with or selling alcohol or pork',
  text="""
Scholars say that selling, serving, carrying or making alcohol or pork is forbidden, and so is earning from it. The Prophet ﷺ cursed ten who are involved with alcohol, including the one who sells it, the one who serves it and the one who earns from its price. The same reasoning is applied to pork.

The rulings scholars give:
- A job where your main work is to sell, serve or handle alcohol or pork (bartender, a liquor store clerk, a pork butcher) is not allowed.
- A job where it is only one part, such as a cashier in a shop that sells many things, is where scholars differ. Many say to leave it if you can and to avoid ringing it up or handling it yourself, and some are stricter.
- Working in a restaurant that serves it at the side: scholars advise finding another place, and if you have no other work for now, to limit your part, keep looking, and ask Allah for ease. Allah says whoever is mindful of Him, He makes a way out ({QR 65:2}).
- A need that truly leaves no other way is a question for a scholar who can hear your case.

Money you already earned this way is a question to ask a scholar about. In general, scholars say to give away the haram part without hoping for a reward.
""",
  review='General guidance with one Qur\'an reference. A scholar should check, especially the part about earlier earnings.')

E('movies-tv-islam',
  m=[r'\b(?:watch|watching|see|seeing)\b.*\b(?:movies?|films?|tv|television|netflix|series|shows?|cinema)\b', r'\b(?:movies?|films?|netflix|cinema|tv shows?)\b.*\b(?:haram|halal|allowed|permissible|permitted|sin)\b'],
  topic='watching films and TV',
  text="""
There is no single verdict on films and TV. Scholars look at what is in them rather than the screen itself.

What most scholars say:
- Content that is itself forbidden is not allowed to watch: nudity, sexual scenes, and mocking Allah, the Prophet ﷺ or the religion. Looking at what is forbidden is forbidden.
- Content that is clean, such as nature films, history, learning and clean comedy, is allowed in principle, as long as it does not take the time of your prayers, duties or family.
- Music in them is a point where scholars differ. Many say to avoid it, and some allow a little.
- Time matters too. The Prophet ﷺ said two blessings many people lose are health and free time.

A simple test scholars give: would you be happy for Allah to see it? Does it make you forget your prayer, or pull your heart toward what He dislikes? If so, leave it. If a show has a few bad scenes and you cannot skip them, many scholars say to turn it off.

This is general information, not a fatwa.
""",
  review='General guidance with no verses. A scholar should check.')

E('car-loan-finance',
  m=[r'\b(?:car|vehicle|auto|truck)\b.*\b(?:loan|finance|financing|lease|leasing|payments?)\b', r'\b(?:loan|finance|financing|lease|leasing)\b.*\b(?:car|vehicle|truck)\b'],
  topic='financing or leasing a car',
  text="""
A normal car loan from a bank charges interest (riba), and most scholars say it is not allowed. The Qur'an warns strongly about interest ({QR 2:275}).

What people do in practice:
- Buy it with cash or savings. This is the safest. Many people buy a cheaper car now and upgrade later.
- Use an Islamic car financing provider. These work as a sale or as a lease in which the provider owns the car and you pay for it, not as a loan with interest. Ask what contract it is and read it, because some are only interest with a new name. A scholar or the provider's own Shariah board can explain the contract.
- A lease from a dealer is where scholars differ and it depends on the exact terms, such as who bears the risk of the car and whether it ends in a fixed purchase.
- Some scholars allow a conventional loan only when there is real need and no other way, for example a car for work with no public transport. This is a question to ask a scholar who knows your situation.

Whatever you choose, do not sign a loan with a late-payment penalty that you plan to accept.
""",
  review='General guidance with one Qur\'an reference. A scholar should check, especially the part about need.')

E('school-choice-kids',
  m=[r'\b(?:public|secular|state|regular|non-?muslim|catholic|private) schools?\b', r'\b(?:islamic|muslim) schools?\b', r'\bhome ?school\w*\b', r'\bsend\w* (?:my |our )?(?:kids|children|son|daughter)\b.*\bschool\b'],
  topic='choosing a school for children',
  text="""
Scholars do not forbid a Muslim child from going to a public or non-Muslim school. Many Muslim families in Canada do it. What scholars ask is that parents keep their child's faith and character in view.

Points they give:
- Parents are responsible for teaching their children the faith and good character ({QR 66:6}). That is true whichever school they go to.
- An Islamic school can help with faith, Arabic and Qur'an, but it is not an alternative to the home. Check the quality of its teaching and the cost.
- A public school can work when you keep up prayer, the weekend or evening Qur'an study, good friends from the community, and talk with your child about what they see and hear.
- Watch for what you cannot accept in a subject, such as certain lessons, and talk with the school early. Many schools allow an opt-out or a prayer space.
- Homeschooling, a part-time Islamic school or both together are options some families choose.

The right choice depends on your child and where you live. A teacher or imam you trust can help weigh it.
""",
  review='General parenting guidance with one Qur\'an reference. A scholar should check.')

E('pig-non-food-use',
  m=[r'\b(?:pig|pigs|pork|swine|boar|hog|hogs)\b.*\b(?:brush|brushes|bristle|bristles|leather|wallet|belt|gloves?|cosmetics?|shampoo|makeup|soap|glue|paintbrush|shoes|jacket|medicines?|vaccines?|insulin|valve|valves|transplant|touch|touching|touched|handle|handling|wear|wearing|using|use|hairs?)\b', r'\b(?:brush|brushes|bristle|bristles|leather|wallet|belt|cosmetics?|shampoo|makeup|soap|glue|paintbrush|medicines?|vaccines?|insulin|valve|transplant)\b.*\b(?:pig|pigs|pork|swine|boar|hog|hogs)\b', r'\b(?:pig|pigs|boar|swine) (?:hairs?|bristles?|skin|leather|fat)\b', r'\b(?:touch|touched|touching|handle|handling|holding|held)\b.*\b(?:pork|pig|pigs|bacon|ham)\b'],
  topic='using or touching pig products that are not food',
  text="""
Your question is about using a pig product, not eating it, so here is that answer. The Qur'an names the flesh of the pig as forbidden to eat ({QR 2:173}, {QR 5:3}). Scholars then ask a second question: is the pig, or part of it, impure (najis), and may you use or sell it?

Pig hair and bristles (a hairbrush, a paintbrush):
- Most scholars treat the pig as impure, including its hair, so they say not to buy, sell or use a brush made from it. Touching it dry does not spoil your wudu, but if the brush or your hair is wet, wash what it touched before you pray.
- The Hanafi school had a view that pig bristles may be used for stitching shoes, because of need. Scholars apply that to a craftsman's need, not to a personal hairbrush.
- You have easy choices: wood, plastic, synthetic bristles, or other animal hair that is halal. Check the label, because some natural-bristle brushes are boar.

Pig skin and leather (wallets, belts, shoes, gloves):
- Most scholars say tanning does not make pig skin pure, so they say not to use it. A smaller group of scholars say tanning purifies hides, and some apply that to pig skin too. Ask a scholar you trust, and check labels for "pigskin".

Touching pork or a pig: you do not become impure by touching it dry, and the wudu stays. If something wet touched it, wash the place before prayer. Clothes with a small trace on them are washed.

Medicine, vaccines, insulin, heart valves and cosmetics with pig ingredients: many scholars and fiqh councils allow treatment from a pig source when there is truly no other option, because need makes it allowed in the measure of the need. For gelatin and other changed ingredients, scholars differ on whether complete change makes the thing pure. See the answer on gelatin. Cosmetics are easier: choose one without it, since there are many.

This is general information, not a fatwa. A scholar can apply it to your case.
""",
  review='Differences between the schools stated in general terms, with Qur\'an references only. A scholar should check, especially the tanning and bristle points.')

E('dog-saliva-clothes',
  m=[r'\b(?:dog|dogs|puppy)\b.*\b(?:saliva|drool|slobber|spit|licked|fur|hair|hairs|paw|paws|nose|wet)\b.*\b(?:clothes|clothing|shirt|thobe|abaya|hijab|prayer|pray|praying|carpet|rug|mat)\b', r'\b(?:saliva|drool|slobber|licked|fur|hairs?|paw|paws)\b.*\b(?:dog|dogs|puppy)\b.*\b(?:clothes|clothing|shirt|prayer|pray|praying|mat|rug)\b', r'\b(?:clothes|clothing|shirt|prayer mat|rug)\b.*\b(?:dog|dogs|puppy)\b.*\b(?:saliva|drool|slobber|licked|fur|hairs?|paw|paws)\b'],
  topic='dog saliva or fur on clothes and prayer',
  text="""
Short answer: if the dog contact was dry, there is nothing to wash. If a wet trace of saliva touched your clothes, scholars differ on what you do before you pray.

- Shafi'i and Hanbali scholars treat a dog's saliva as impure. They say wash the place on the clothes; many follow the practice of washing it seven times, once with earth.
- Hanafi scholars also treat the saliva as impure but do not fix a number. You wash until the trace is gone.
- Maliki scholars say a dog is pure, and the washing is an act of worship that applies to vessels, so your clothes are not made impure.

Fur and dry hair: most scholars say dry fur on dry clothes does not make them impure. Brush it off. Some Shafi'i scholars are stricter about hair that is wet.

If you find the trace only after you prayed, or in the middle of prayer: scholars say that if you did not know, your prayer stands. If you notice during prayer and can take the item off or move away from it quickly, do so and continue; otherwise ask a scholar of your school.

For a tiny wet trace, the easy and safe step is to wash that spot with water before you pray. Ask a scholar of your school about your case.
""",
  review='Schools differ on dog saliva; general guidance with no references. A scholar should check.')

E('lie-to-reconcile',
  m=[r'\b(?:lie|lies|lying|lied|white lie)\b.*\b(?:peace|reconcile|reconciling|make up|patch up|between (?:two|my|them)|family|friends|spouses?|wife|husband)\b', r'\b(?:peace|reconcile|reconciling|make up|patch up)\b.*\b(?:lie|lies|lying|white lie)\b', r'\bwhite lies?\b'],
  topic='lying to make peace between people',
  text="""
Lying is forbidden in Islam, and the Prophet (peace be upon him) told us to keep to truthfulness. Scholars then point to a few narrations that give a small room for words said for good.

- A narration recorded in Sahih al-Bukhari and Sahih Muslim says the person who reconciles between people, by saying something good or passing on something good, is not counted as a liar.
- A narration in Sahih Muslim, with a note from the narrator, says the Prophet allowed three cases of speech that is not fully true: in war, to reconcile between people, and between husband and wife to keep love.

How scholars apply it:
- It is for real reconciliation, not for gain, and never to take someone's right or cause harm.
- Many scholars say to prefer words that are true but gentle, for example "he spoke well of you" if he said anything good, or "he wants peace". This is called tawriya, speech that carries a true meaning. They say it is better than a plain lie where you can do it.
- Do not invent a quote, a promise or a fact. Pass on the good and keep silent about the hurtful.

If you want peace between two people, you can say: "He was upset, but I know he cares about you." That is kind and does not need a lie.

This is general information, not a fatwa. A scholar can help with your case.
""",
  review='Describes the reconciliation narrations without hadith numbers; scholars should check the wording and the tawriya point.')

E('found-wallet-lost-property',
  m=[r'\b(?:found|find|finds|picked up|pick up|come across)\b.*\b(?:wallet|purse|phone|money|cash|ring|watch|bag|keys?|lost property|lost item)\b', r'\b(?:lost property|lost and found|luqatah|lost item|lost money)\b', r'\b(?:wallet|purse|cash|money|phone)\b.*\b(?:found|on the (?:street|ground|road|floor))\b'],
  topic='finding lost property',
  text="""
A lost item you find is an amana (a trust). It is not yours to keep or spend. Scholars call this luqatah, and they agree on the main steps.

1. Do not leave it to be lost if you fear someone else will take it. Pick it up with the intention to return it.
2. Look for the owner. A wallet usually has an ID or a card, so contact the owner or hand it to the police or the place's lost-property desk, which is the safest route today.
3. If it is a valuable item and you cannot find the owner, scholars say to announce it publicly for a year, in the way people do now, for example at the mosque, the shop or online.
4. Keep it safe and do not use it during that time.
5. If the owner never comes, scholars differ. Many say you may keep it or give it as charity on the owner's behalf, but you must return it or its value if the owner appears later.

A trivial item, such as a few coins, scholars say you may keep after a short search, because the owner will not look for it.

Do not take cash from a found wallet and say nothing. That would be taking what is not yours.

This is general information, not a fatwa. A scholar can apply it to your case.
""",
  review='Standard luqatah steps in general terms with no hadith numbers; scholars should check the one-year and trivial-item points.')

E('non-muslims-in-mosque',
  m=[r'\bnon[- ]?muslims?\b.*\b(?:mosque|masjid)\b', r'\b(?:mosque|masjid)\b.*\bnon[- ]?muslims?\b', r'\b(?:christian|jew|jewish|hindu|sikh|atheist|friend|visitor|visitors|guest|guests)\b.*\b(?:enter|come|visit|allowed|go)\b.*\b(?:mosque|masjid)\b', r'\b(?:visit|visiting|enter|entering)\b.*\b(?:mosque|masjid)\b.*\b(?:not muslim|non muslim|non-muslim)\b'],
  topic='non-Muslims entering a mosque',
  text="""
Yes, in most mosques a non-Muslim may come in, with the permission of the mosque and with good manners. Many mosques hold open days and welcome visitors.

- Most scholars allow it, and they point to the Prophet (peace be upon him) hosting visiting delegations inside his mosque in Madinah.
- The main exception is the sacred area around the Ka'bah in Makkah. Most scholars say non-Muslims may not enter the Sacred Mosque ({QR 9:28}). The same rules do not apply to ordinary mosques elsewhere.
- Some scholars from the Maliki and Hanbali traditions held stricter views for other mosques. The common view today is that it is allowed.

Manners that visitors are usually asked to keep:
- Dress modestly and take off shoes at the prayer-hall door.
- Keep quiet and do not walk in front of people who are praying.
- Do not take photos of worshippers without asking.
- Ask the mosque staff first, because each mosque has its own rules for visitors and for times.

This is general information, not a fatwa. The mosque's imam can tell you the local rules.
""",
  review='General guidance with one Qur\'an reference; scholars should check the scope of the Sacred Mosque point.')

E('forced-cousin-marriage',
  m=[r'\bcousins?\b.*\b(?:dont want|do not want|dont like|dont love|forced|force|forcing|pressure|pressuring|pressured|refuse|against my will|say no|no choice)\b', r'\b(?:dont want|do not want|forced|force|forcing|pressure|pressuring|refuse|against my will|say no)\b.*\bcousins?\b'],
  topic='being pressed to marry a cousin',
  text="""
You are allowed to say no. Marrying a cousin is permitted in Islam, but permitted does not mean required, and no one may force you into it.

- A marriage needs the free consent of both the man and the woman. The Prophet (peace be upon him) taught that a woman is not given in marriage without her permission, and the scholars apply the same need for free agreement to a man. Many scholars say a marriage made by force, with no real consent, is not valid, or that the person may have it set aside. A scholar can tell you the ruling in your school.
- Pressure from parents, even out of love or custom, does not replace your consent. Honouring your parents does not mean marrying someone you do not want to marry.
- Culture and family expectation are not the same as the religion. Many families expect cousin marriage, and Islam does not command it.

Some steps that help:
- Tell your parents calmly and clearly that you are not ready or not willing, and why. Do it at a time when no one is angry.
- Ask a trusted relative, an aunt or uncle, or your imam to speak with your parents. Parents often listen to a respected elder.
- Pray istikhara, which is guidance in a decision. It does not mean you must accept.

If you feel unsafe, or you are threatened, tell a trusted adult or a local support service, and ask a scholar for help.

This is general information, not a fatwa. A scholar can help with your case.
""",
  review='Consent in marriage in general terms with no hadith numbers; scholars should check the validity point and the Hanafi differences.')

E('woman-travel-alone',
  m=[r'^(?!.*\b(?:hajj|umrah|umra)\b).*\b(?:woman|women|female|lady|wife|girl|sister|i am a woman|im a woman)\b.*\btravel\w*\b.*\b(?:alone|without|solo|by herself|by myself|on her own|on my own)\b', r'^(?!.*\b(?:hajj|umrah|umra)\b).*\b(?:travel\w*|trip|flight|flying|fly)\b.*\b(?:alone|solo|by herself|by myself|on her own|on my own)\b.*\b(?:woman|women|female|girl|sister|wife|muslim woman)\b', r'^(?!.*\b(?:hajj|umrah|umra)\b).*\bmahram\b.*\b(?:work|business|trip|flight|travel\w*)\b'],
  topic='a woman travelling alone',
  text="""
Scholars differ on this, so here are the views, not one ruling.

The basis is a narration recorded in Sahih al-Bukhari and Sahih Muslim in which the Prophet (peace be upon him) said a woman should not make a journey except with a mahram (a husband or a close male relative she can never marry). Different versions give different lengths of journey, from a day to three days.

How scholars apply it:
- Many Hanafi and Hanbali scholars say a long journey needs a mahram. Distance is counted differently, often the distance at which a traveller shortens prayer.
- Many Maliki and Shafi'i scholars say a woman may travel without a mahram when the road is safe and she is with trustworthy company, because the reason for the rule was safety.
- Many scholars today say that safe, scheduled air travel, where a family member sees her off and another meets her, is not the lonely journey the narration warns about. Others stay with the stricter view.
- A daily commute or a short trip within your town is not a journey in this sense.

For a work trip, practical options are to travel with a mahram, with a trusted colleague or a group, or on a flight where someone you trust sees you off and meets you. Your own school and a scholar you trust can tell you which view applies to you.

This is general information, not a fatwa.
""",
  review='States the schools\' views in general terms with no hadith numbers; scholars should check the modern air-travel point.')

E('why-five-prayers',
  m=[r'\bwhy\b.*\b(?:five|5)\b.*\b(?:prayers?|times)\b', r'\b(?:isnt|isn t|is not|wouldnt|couldnt)\b.*\bonce\b.*\b(?:enough|a day)\b', r'\bwhy (?:do|must|should|have to) (?:we|i|muslims) pray (?:so often|so many times|that often|every day|five times|5 times)\b', r'\bwisdom\b.*\b(?:five|5)\b.*\bprayers?\b'],
  topic='why five daily prayers',
  text="""
Muslims pray because Allah commanded it, and the number five is part of that command. The scholars also point to wisdom they see in it. It is their reflection, not a statement from Allah about why.

What the sources say:
- The five prayers are described in the Prophet's night journey, when fifty prayers were first prescribed and then reduced to five, with the reward of fifty. This is recorded in Sahih al-Bukhari and Sahih Muslim.
- The Qur'an says prayer keeps a person from shameful and wrong deeds ({QR 29:45}), and it tells believers to keep prayers at their times ({QR 4:103}).

What scholars and thoughtful Muslims say about the wisdom:
- The day is cut into five short stops, so you meet Allah at dawn, midday, afternoon, sunset and night, instead of forgetting Him for a whole day.
- Each prayer is a reset: a few minutes of stillness, wudu and focus, many times a day.
- It builds a habit of order and gratitude, and the prayers bring the community together.
- Many people find that the regular rhythm, more than a single long prayer, is what holds the heart steady.

If your question comes from doubt, it is fine to ask it openly. A scholar or a teacher you trust can talk it through with you.
""",
  review='Number of prayers from the Isra narration without numbers; wisdom stated as scholars\' reflection; two Qur\'an references only.')

E('anger-at-allah',
  m=[r'\b(?:angry|mad|furious|upset|resent\w*|bitter|frustrated)\b.*\b(?:at|with|towards?|toward|on)\b.*\ballah\b', r'\b(?:blame|blaming|blamed)\b.*\ballah\b', r'\ballah\b.*\b(?:unfair|not fair|doesnt care|does not care|abandoned me|ignoring me)\b', r'\bwhy (?:did|would|does|is) allah (?:let|allow|take|do this|put me)\b'],
  topic='anger or hurt toward Allah',
  text="""
Feeling hurt or angry in a hard time is human, and it is not the same as rejecting Allah. Scholars separate the feeling that comes by itself from what you say and do with it.

- The Prophet (peace be upon him) wept when his son Ibrahim died. He said the eyes weep and the heart grieves, and we say only what pleases our Lord. This is recorded in Sahih al-Bukhari and Sahih Muslim. So grief and tears are allowed.
- The line scholars warn about is objecting to Allah's decree in words or deeds: cursing Him, or saying He is unjust. If that has slipped out, they say to stop, seek forgiveness, and return, and Allah is forgiving ({QR 39:53}).
- The Qur'an records Prophet Ya'qub saying he took his sorrow and grief to Allah alone ({QR 12:86}). You can do the same: say it plainly to Allah in dua, even the hard parts. He knows it already.
- Anger often sits on top of pain. Name the pain. It may help to talk to someone you trust about what happened.

If this is heavy and has been for a while, please speak to someone who can sit with you, such as a trusted friend, a family member or a counsellor. This is general information, not a fatwa.
""",
  review='Grief versus objecting to the decree, with two Qur\'an references and no hadith numbers; scholars should check the wording. Not a ruling on belief.')

E('police-officer-muslim',
  m=[r'\b(?:police|policeman|policewoman|police officer|cop|cops|law enforcement|security guard|bailiff|detective)\b.*\b(?:muslim|islam|islamic|haram|halal|allowed|permissible|job|career|become|be a|work as)\b', r'\b(?:muslim|islam|islamic|haram|halal|allowed|permissible)\b.*\b(?:police|policeman|police officer|cop|cops|law enforcement)\b'],
  topic='working as a police officer',
  text="""
Yes, being a police officer is a permitted job, and many scholars see it as good work because it protects people and upholds justice. It is not forbidden in itself. How you do it is what matters.

- The Qur'an tells believers to give trusts to those they are due to and to judge with justice ({QR 4:58}). A fair officer who protects people is serving that.
- Scholars warn against two things: harming people who are innocent, and helping in injustice. The Prophet (peace be upon him) taught that there is no obedience to a creature in disobeying Allah. This is recorded in Sahih Muslim. So you may not follow an order to wrong someone or to do what Allah forbids.
- Some tasks you may meet, such as enforcing laws that touch alcohol, interest or other things Islam forbids, are discussed by scholars. Many say that keeping order and protecting people is permitted even when the law is imperfect, but that you should not take part in the forbidden act itself.
- In a non-Muslim country, many scholars encourage Muslims to serve in public safety, because honest officers are needed.

If a specific duty worries you, ask a scholar about that duty. This is general information, not a fatwa.
""",
  review='General guidance with one Qur\'an reference; scholars should check the enforcement-of-haram point.')

E('umrah-with-friends',
  m=[r'\b(?:umrah|umra)\b.*\b(?:friends?|group|classmates|colleagues|buddies|cousins|with my \w+ (?:friend|friends))\b', r'\b(?:friends?|group|classmates|colleagues|buddies)\b.*\b(?:umrah|umra)\b'],
  topic='going for Umrah with friends',
  text="""
Yes, Umrah with friends is fine for men, and many go in groups. Some points to settle first:

For men:
- Going with friends is allowed. A group with an experienced person who knows the rites helps a lot.
- Learn the steps before you go: ihram, tawaf, sa'i and cutting or shaving the hair. Do not rely on the group to remember.
- Keep the purpose in mind. It is worship, so agree on the schedule and avoid arguments and idle talk during ihram.

For women:
- Scholars differ. Many Hanafi and Hanbali scholars say a woman needs a husband or mahram for the journey. Many Maliki and Shafi'i scholars say a woman may go in a safe group of trustworthy women or a reliable travel group.
- The rules of the authorities of Saudi Arabia change, so check the current official rules and the rules of your tour company.
- You can read the answer on travelling without a mahram for the reasons behind these views.

Practical steps: pick a licensed agency, check dates and visa, book accommodation near the Haram if you can, and make sure someone in your group can help with the rites.

This is general information, not a fatwa. A scholar of your school can advise you.
""",
  review='General guidance with no references; mahram views stated by school, scholars should check. Rules of the authorities change, so check current rules.')

E('hawala-money-transfer',
  m=[r'\b(?:hawala|hawalah|hundi|remittances?|western union|moneygram|wire transfer|money transfer)\b', r'\bsend\w* money\b.*\b(?:home|abroad|overseas|back home|to my (?:family|parents|mother|father))\b', r'\b(?:transfer\w*|send\w*)\b.*\bmoney\b.*\b(?:another country|other country|overseas|abroad)\b'],
  topic='sending money abroad and hawala',
  text="""
Sending money to family abroad is allowed, and supporting your family is a good deed. What scholars look at is how the transfer is done.

Hawala itself is an old and recognised idea in fiqh: you hand money to one person, and another person pays it out to your family. A narration recorded in Sahih al-Bukhari and Sahih Muslim, about being referred to someone who can pay a debt, is the basis scholars give for it. So a hawala is not forbidden in itself.

Points scholars say to check:
- Honesty and clarity: a fixed fee for the service, agreed before you send, and no hidden charge.
- No interest: the transfer must not be a loan that returns more than was lent.
- Currency exchange: when one currency is exchanged for another, scholars ask that the exchange be settled at once at a clear rate and not left open and delayed. Most modern transfer services do this by fixing the rate at the time you send.
- The law of the land: use a registered or licensed provider. Moving money through unlicensed channels to avoid tax, hide income or launder money is wrong and harmful, and many scholars say to keep to the law where it protects people.
- The source: the money must be halal, and the person you send it to should use it for lawful things.

This is general information, not a fatwa. A scholar can advise on a particular service.
""",
  review='General guidance with no Qur\'an references and no hadith numbers; scholars should check the currency-exchange and licensing points.')

E('name-son-muhammad',
  m=[r'\b(?:name|naming|named|call|calling)\b.*\b(?:muhammad|mohammed|mohamed|mohammad|muhammed)\b', r'\b(?:muhammad|mohammed|mohamed|mohammad|muhammed)\b.*\b(?:name my|naming|as a name|disrespect\w*)\b'],
  topic='naming a child Muhammad',
  text="""
Yes, you may name your son Muhammad. It is one of the most loved names among Muslims, and it is not disrespectful to the Prophet (peace be upon him). Many companions and millions of Muslims since have carried it.

Points scholars mention:
- The name honours the Prophet, and parents usually hope the child will follow his example. Treat the name with respect: do not use it in jokes, in insults or in anger, and teach the child what it stands for.
- Scholars also like names that show servitude to Allah, such as Abdullah and Abdurrahman, and they like names of the prophets and the righteous. Ahmad is another name of the Prophet.
- One narration recorded in Sahih al-Bukhari and Sahih Muslim says to take his name but not his kunya, Abu al-Qasim. Scholars differ on how far that goes, so many avoid giving that kunya.
- Choose a good meaning, say it clearly, and do not give a name with a bad meaning.

If you want help with other names, ask me for names of the prophets or names with good meanings.

This is general information, not a fatwa.
""",
  review='General guidance with no references and no hadith numbers; scholars should check the kunya point.')

E('quran-while-sleeping',
  m=[r'\b(?:play|playing|listen\w*|put on|leave|left)\b.*\b(?:quran|qur an|surah|recitation|ayat al kursi)\b.*\b(?:sleep\w*|asleep|bed|overnight|all night)\b', r'\b(?:sleep\w*|asleep|bed|overnight)\b.*\b(?:quran|qur an|surah|recitation)\b.*\b(?:play\w*|listen\w*|on)\b'],
  topic='playing the Qur\'an while sleeping',
  text="""
Yes, you may play the Qur'an while you fall asleep. Many people do it for peace, and nothing in the sources forbids it. Scholars add a few points of respect.

- Listening is something you do with attention, and the reward is for the listening. If you fall asleep while it plays, you have done no wrong, but you cannot count the hours you were asleep as listening.
- The Qur'an should not be left as noise in a place where it is ignored, or where people are doing things that do not suit it. A bedroom at night is fine. Many scholars say to keep the volume low and use a timer so it stops after you sleep, instead of running all night.
- A recording on a phone is not a copy of the Qur'an in your hand, so you do not need wudu to play it.

What the Prophet (peace be upon him) did before sleep, as recorded in Sahih al-Bukhari: he recited Ayat al-Kursi, the last verses of Surah al-Baqarah, and Surahs al-Ikhlas, al-Falaq and an-Nas. You can recite them yourself first, then play the recitation as you rest.

This is general information, not a fatwa.
""",
  review='General guidance with no Qur\'an references and no hadith numbers; scholars should check the timer and attention points.')

E('sleep-after-fajr',
  m=[r'\bsleep\w*\b.*\bafter\b.*\bfajr\b', r'\bafter\b.*\bfajr\b.*\b(?:sleep\w*|nap|back to bed|go back to sleep)\b', r'\b(?:back to sleep|go back to bed)\b.*\bfajr\b'],
  topic='sleeping after Fajr',
  text="""
Sleeping after Fajr is not haram. Many scholars say it is better not to, but it is a matter of preference and need, not a sin.

- The early morning is a blessed time. A narration recorded in Sahih Muslim says the Prophet (peace be upon him) used to stay where he prayed Fajr until the sun rose. Scholars take from it that it is good to spend that time in remembrance and Qur'an, not sleep.
- He also made a du'a that Allah bless his community in their early mornings. A narration reports it, and scholars say to start the day's work early.
- Some scholars say that sleeping at that time is disliked (makruh) when it makes you late for work or study, or leads to missing other duties. Others say it is fine.
- If you are tired, ill or worked at night, sleeping is allowed. The body has a right too.
- Do not let it make you miss Duha or your daily duties. If it is a habit and you would like to change it, it may help to move bedtime earlier.

This is general information, not a fatwa. A scholar can advise on your case.
""",
  review='General guidance with no references and no hadith numbers; scholars should check the makruh point.')

E('debt-pay-off-islamic',
  m=[r'^(?!.*\b(?:hajj|umrah|zakat)\b).*\b(?:pay|paying|repay|repaying|clear|clearing|get out of|deal with|manage)\b.*\b(?:debt|debts|loan|loans|credit cards?|overdraft)\b.*\b(?:islam\w*|halal|muslim|sharia|shariah)\b', r'^(?!.*\b(?:hajj|umrah|zakat)\b).*\b(?:islam\w*|halal|muslim)\b.*\b(?:pay|repay|clear|get out of)\w*\b.*\b(?:debt|debts|loan|loans|credit cards?)\b', r'^(?!.*\b(?:hajj|umrah|zakat)\b).*\bhow (?:do|can|should) i (?:pay|repay|clear|get out of)\w*\b.*\b(?:debt|debts|credit cards?|loans?)\b', r'\bwhat does (?:islam|the quran)\b.*\b(?:debt|debts|borrowing|lending|loans?)\b', r'\bquran\b.*\b(?:say|says|about)\b.*\b(?:debt|debts|loan|loans|borrowing)\b'],
  topic='paying off debt',
  text="""
Paying what you owe is a serious duty in Islam, and it is also a kindness to yourself to make a plan. Here is a calm way to approach it.

- Intend to repay. The Prophet (peace be upon him) taught that a person who takes a debt meaning to repay it is helped by Allah. Make that intention firm, and tell the lender honestly where you stand.
- Ask for time if you need it. The Qur'an tells lenders to give a debtor in hardship more time, and says that to forgive the debt is better ({QR 2:280}). Writing to the lender and agreeing a payment plan is not a shame.
- Credit cards usually charge interest (riba), which is forbidden ({QR 2:275}). Pay back what you borrowed first. Ask whether the interest and fees can be waived, and avoid adding new interest-bearing debt. Many scholars say that when you are in real difficulty you repay the principal and stop the interest as soon as you are able.
- Practical order: keep essentials (food, rent, your family) safe, then clear the debts with the highest interest, and keep small regular payments going rather than none.
- Charity funds may help: those in debt are among the people who can receive zakat ({QR 9:60}). A trusted imam or local zakat committee can tell you whether you qualify.
- Make dua for relief from debt, and ask for a halal, steady income.

If the debt feels heavy on you, say so. I can stay with that too. This is general information, not a fatwa; a scholar can guide you on your exact loan.
""",
  go=['/zakat'],
  review='General guidance with Qur\'an references only; scholar should check the interest and zakat-for-debtors points.')

E('pray-in-work-uniform',
  m=[r'\b(?:pray|prayer|salah|salat|namaz)\b.*\b(?:uniform|scrubs?|work clothes|work clothing|lab coat|apron|overalls|hi vis|high vis|suit)\b', r'\b(?:uniform|scrubs?|work clothes|work clothing|lab coat|apron|overalls)\b.*\b(?:pray|prayer|salah|salat|namaz)\b'],
  topic='praying in work clothes',
  text="""
Yes, you can usually pray in your work uniform. What matters is that your clothes are clean (free of visible impurity such as blood or urine) and that they cover what must be covered.

- Scrubs, a uniform or a work suit are fine if they are loose enough and not see-through. Women cover all but the face and hands; men cover at least from the navel to the knees, and many also cover the shoulders.
- If you are not sure whether something on your clothes is impure, most scholars say you may rely on what you know: doubt alone does not spoil the prayer. If you can see blood or another impurity, change or clean that part if you can.
- If you work where clothes are often soiled, keep a clean top or a clean cover for prayer.
- You may shorten the wait by praying at the start of the time, and ask your manager for a few minutes at the times that fall in your shift.

This is general information, not a fatwa.
""",
  go=['/prayer'],
  review='General guidance with no references; scholars should check the doubt-about-impurity point.')

E('learn-to-pray-beginner',
  m=[r'\b(?:never|didn t|did not|don t|do not|dont)\b.*\b(?:learn\w*|know how)\b.*\bpray\w*\b', r'\b(?:where|how) (?:do|should|can|would) (?:i|we) (?:start|begin)\b.*\b(?:pray\w*|salah|salat|namaz)\b', r'\b(?:start|starting|begin|beginning|restart|restarting)\b.*\bpray(?:ing|ers?)?\b.*\b(?:again|first time|late in life|old age|years|never)\b', r'\btoo (?:late|old)\b.*\b(?:learn|start|begin)\b.*\bpray\w*\b'],
  topic='starting to pray as a beginner',
  text="""
It is never too late. Allah welcomes anyone who comes back to Him, at any age. Start small, and build.

1. Learn wudu first (the washing before prayer). The Wudu guide shows it step by step.
2. Learn the five prayers by name and time: Fajr, Dhuhr, Asr, Maghrib and Isha. Prayer Times in the app shows today's times where you are.
3. Learn Surat al-Fatiha and one or two short surahs by heart. Listening to a reciter, a few times a day, is the easiest way. You may say the prayer's words in your own language until you know the Arabic, and learn a little each week.
4. Begin with the prayers you can manage, for example one, then two, then all five. Do not wait until everything is perfect.
5. If you cannot stand, you may pray sitting, and lying down if you cannot sit. Allah does not burden you beyond what you can do.
6. Do not worry about the missed years. Turning back with sincere regret is the beginning. A scholar can advise you about making up past prayers in your school.

The How to Pray guide walks through each step with the words.

This is general information, not a fatwa.
""",
  go=['/huda/guide?id=huda-prayer','/prayer'],
  review='General beginner guidance with no references or rulings given; the make-up prayers point is handed to a scholar.')

E('non-alcoholic-beer',
  m=[r'\b(?:non|zero|no|free|less)[ \-]?alcohol\w*\b.*\b(?:beer|wine|lager|cider|champagne|spirits?|drink|drinks|beverage)\b', r'\b(?:alcohol|alcohol free)\b[ \-]?free\b.*\b(?:beer|wine|lager|cider|champagne|drink|drinks)\b', r'\b0\.?0 ?%?\b.*\b(?:beer|wine|lager|cider)\b', r'\b(?:beer|wine|lager|cider)\b.*\b(?:0\.0|0 0|zero)\b', r'\bhalal (?:beer|wine|lager|cider|champagne)\b', r'\bmalt (?:beverage|drink)\b', r'\bkombucha\b'],
  topic='non-alcoholic beer and wine',
  text="""
Scholars differ on this, and a scholar should guide you on your own case.

- Truly alcohol-free drinks (a label of 0.0% or under) contain no intoxicant, so some scholars permit them.
- Many scholars advise staying away from drinks sold as beer or wine, even at low strength. They look and taste like what is forbidden, they are often served where alcohol is served, and they can draw a person back towards it. This is a way of protecting yourself, and it is especially wise if you are trying to leave alcohol.
- Drinks at 0.5% or more alcohol by volume, or any that is brewed and not fully de-alcoholised, are treated by most scholars as not allowed. Read the label: "non-alcoholic" in some countries still means up to 0.5%.
- Kombucha and some malt drinks contain small traces of alcohol from fermentation. Scholars differ on the amount; many say to avoid it if it is measurable or if it could make someone intoxicated.

If you are unsure, a drink with no beer or wine name and no alcohol (juice, a soft drink, sparkling water) is clearly fine.

This is general information, not a fatwa.
""",
  review='Neutral description of the scholars\' differences; thresholds are as stated by scholars and should be checked.')

E('convert-christmas-tree-family',
  m=[r'\b(?:christmas|xmas) trees?\b', r'\b(?:decorat\w*|lights|put up|putting up)\b.*\b(?:christmas|xmas)\b', r'\b(?:christmas|xmas)\b.*\b(?:new muslim|convert|reverted|revert|my (?:family|parents|mum|mom|dad|kids|children))\b.*\b(?:keep|put up|decorat\w*|tree|gifts?|dinner|presents?)\b'],
  topic='Christmas tree and non-Muslim family',
  text="""
This is a common question for new Muslims, and a loving way through it is possible.

- Scholars generally advise Muslims not to put up a Christmas tree or decorate for Christmas themselves, because it is a religious festival of another faith, and Islam asks us not to take part in another faith's rites.
- At the same time, Islam tells us to stay kind and fair to family who are not Muslim, and to treat parents well ({QR 31:15}; {QR 60:8}). Being respectful, visiting, and sharing a meal is not the same as joining a religious act.
- You can tell your family warmly that you are not doing the religious parts, and that you love them and still want to see them. Many new Muslims find that gentle and clear words keep the peace.
- If the tree is in a family home that is not yours, or your children are with non-Muslim relatives, ask a scholar about the details. Bring your family gifts, cards and visits on other days if you like; your imam can help.

You do not have to work this out alone. The Huda guides on Islam and Christianity and on becoming Muslim may help.

This is general information, not a fatwa.
""",
  go=['/huda/guide?id=huda-islam-christianity'],
  review='General guidance with two Qur\'an references; a scholar should check the rulings on taking part in other faiths\' festivals.')

E('hajj-on-behalf-of-deceased',
  m=[r'\b(?:hajj|umrah|umra)\b.*\b(?:on (?:her|his|their|my (?:mum|mom|mother|father|dad|parents?)|behalf of)|for (?:her|him|them|my (?:mum|mom|mother|father|dad|parents?|late)))\b', r'\b(?:on behalf of|for)\b.*\b(?:mum|mom|mother|father|dad|parents?|deceased|someone who (?:died|passed))\b.*\b(?:hajj|umrah|umra)\b', r'\bhajj badal\b', r'\bproxy hajj\b'],
  topic='hajj or umrah on behalf of someone',
  text="""
Yes, in many cases you can. Most scholars allow Hajj or Umrah to be done on behalf of someone who has died, or who is too old or too ill to ever travel, if they did not perform it.

- The usual condition: you have already performed your own Hajj first. Scholars who allow this point to a hadith in Sahih al-Bukhari where a woman asked the Prophet (peace be upon him) about Hajj for her elderly father and he told her to perform it for him.
- Make the intention for that person at the start (the talbiyah is said for them), and do all the rites as normal.
- The person should have had the means to go. For someone who could not afford it and never had the means, many scholars say it was not obligatory on them, though doing it for them is still a kindness.
- It is not for someone who is alive and healthy; they must go themselves.
- If you cannot travel, some trustworthy organisations arrange this for a fee. Choose one that is known and accountable.
- Alongside this, keep making dua for her and giving charity in her name.

Schools differ on some details, so please check the exact case (her means, your own Hajj) with a scholar. This is general information, not a fatwa.
""",
  review='Hajj badal: condition that the doer performed own Hajj first; scholar should check school differences.')

E('child-where-is-allah',
  m=[r'\b(?:kid|kids|child|children|son|daughter|toddler|\d+ ?(?:year|yr)s? old|little one)\b.*\b(?:asks?|asking|keeps asking|wants to know)\b.*\bwhere (?:is|does) (?:allah|god)\b', r'\bwhere is allah\b.*\b(?:child|kid|son|daughter|my \d+|what do i say|how (?:do|to) (?:i )?(?:answer|explain|tell))\b', r'\bhow (?:do|can|should) i (?:explain|answer|tell|teach)\b.*\b(?:child|kids?|son|daughter)\b.*\b(?:where (?:is|does) (?:allah|god)|what (?:does|is) allah (?:look|like))\b', r'\bwhere (?:is|does) allah live\b', r'\bwhat does allah look like\b'],
  topic='answering a child asking where Allah is',
  text="""
Children ask this early, and a short, warm answer is best. Here are simple things you can say, in your own words:

- Tell them that Allah made everything, the sky, the trees, you and me, and that He is not like anything He made, so we cannot picture Him. (The Qur'an says nothing is like Him, {QR 42:11}.)
- Tell them that Allah is close to us, that He hears us and sees us, and that when we make dua, He hears. (The Qur'an says He is near and answers the one who calls on Him, {QR 2:186}.)
- Tell them we cannot see Allah in this life, but we can feel how kind He is: the food, the rain, our family.

What to avoid: do not describe Allah like a person or give Him a body, and do not frighten a child with Him watching. Keep it loving: He is the Kind, the Generous, the one who loves them.

If the child keeps asking, that is a good sign. Say "That is a great question, let us learn together" and read a short surah like Al-Ikhlas (112) with them. Scholars differ slightly on how to word Allah's being above His creation; for a young child the simple answers above are safe and enough.

This is general information, not a fatwa.
""",
  review='Parent guide for a young child; scholar should check the creed wording.')

E('mother-in-law-hard',
  m=[r'\b(?:mother in law|father in law|in laws|sister in law|mil)\b.*\b(?:mean|rude|cruel|hates?|unkind|difficult|hard|toxic|disrespect\w*|insults?|controlling|interfer\w*|treats? me)\b', r'\bmy (?:mother in law|in laws) (?:is|are) (?:mean|rude|cruel|difficult|hard|toxic|controlling)\b'],
  topic='a difficult mother-in-law',
  text="""
Living with a hard in-law is draining, and your feelings about it are real. Islam does not ask you to be a doormat, and it does ask you to keep your own character clean.

- Allah says the good deed and the bad deed are not equal, and to repel evil with what is better, so that the one you have a quarrel with may become like a close friend ({QR 41:34}). This is a long game, not a one-day fix.
- Be polite and short when she is unkind, and do not answer anger with anger. Keep your voice low and leave the room if it rises.
- Do not carry every word back to your spouse as a complaint. Choose one calm moment and tell him or her how it affects you, and ask for support. Your spouse is the right person to speak to their own parent.
- Set limits kindly: your own home, your own time, your own children. You do not owe anyone what harms your faith or your safety.
- Make dua for her and for your home. It softens your own heart even when it does not change hers.

If you are being insulted, controlled or harmed, that is not something to just endure. Speak to your spouse, a trusted elder or an imam you trust, and if you feel unsafe, to people who can protect you.
""",
  review='General family-conduct guidance with one Qur\'an reference; no ruling is claimed. A scholar or counsellor should check.')

E('oath-on-quran',
  m=[r'\b(?:swear|swearing|oath|vow|promise)\b.*\b(?:on|by|upon)\b.*\b(?:the )?(?:quran|koran|holy book)\b', r'\b(?:quran|koran)\b.*\b(?:oath|swear|swearing)\b', r'\bswear (?:by|on) (?:allah|god)\b'],
  topic='swearing an oath on the Qur\'an',
  text="""
An oath in Islam is taken by Allah, or by His names and attributes. Swearing by anything else, such as a person, a parent or an object, is not permitted. Many scholars treat an oath by the Qur'an as an oath by Allah's speech, so it counts and has the same weight.

- A false oath is a serious sin. Telling the truth matters most, in court and outside it.
- If you swear to do something and then break it, you owe an expiation: feeding or clothing ten poor people, or freeing a slave, and if you cannot, fasting three days ({QR 5:89}).
- A slip of the tongue that you did not mean is not counted, as the same verse says.
- In a court that asks for an oath on a book, many scholars say you can take it if you are telling the truth and you do not treat it as worship of anything but Allah. Some courts also allow a simple promise to tell the truth.

For your own case, such as a court or a promise already made, ask a scholar you trust.
""",
  review='Standard oath rulings with one Qur\'an reference; scholars differ on details. A scholar should check.')

E('pet-snake',
  m=[r'\b(?:keep|keeping|own|owning|buy|buying)\b.*\b(?:pet )?(?:snakes?|lizards?|spiders?|scorpions?|tarantulas?|reptiles?)\b', r'\b(?:pet|pets)\b.*\b(?:snakes?|lizards?|reptiles?|spiders?)\b', r'\b(?:snakes?|reptiles?) (?:as )?(?:a )?pets?\b'],
  topic='keeping a snake or reptile as a pet',
  text="""
Scholars differ, and many discourage it. Keeping a pet is allowed in general if you look after it well. The Prophet warned that a woman was punished for a cat she shut up and did not feed. A snake is another matter, because some are dangerous.

- A venomous snake, or any animal that can hurt you or your family, is the main concern. Many scholars say you should not keep an animal that is a real danger, in particular where there are children.
- Some scholars are stricter about snakes because the Prophet spoke of them among harmful creatures. Others allow a harmless, non-venomous reptile that is kept safely and cared for properly.
- Whatever you keep, feed it, give it space and care for it. Cruelty is forbidden.
- Do not feed it live animals in a way that is cruel. Do not sell or keep it only for show.

For your own case, ask a scholar you trust.
""",
  review='Scholars differ; stated in general terms with no hadith numbers. A scholar should check.')

E('friend-leaving-islam',
  m=[r'\b(?:my|a) (?:best )?(?:friend|brother|sister|son|daughter|husband|wife|cousin|mother|father|mom|dad|classmate|colleague|roommate)\b.*\b(?:stopped believing|lost (?:his|her|their) faith|not (?:a )?muslim anymore|no longer (?:a )?muslim|becoming (?:an )?(?:atheist|ex muslim)|ex muslim|apostate)\b', r'\b(?:friend|brother|sister|son|daughter|husband|wife|someone|mother|father|mom|dad|cousin)\b.*\b(?:leaving|left|leave|leaves|quit|quitting|abandon\w*) (?:islam|the deen|the religion|their religion|his religion|her religion|the faith)\b', r'\bwhat (?:do|should|can) i (?:say|do|tell)\b.*\b(?:leaving|left|leave) islam\b', r'\bhow (?:do|can|should) i (?:talk|speak|help|deal)\b.*\b(?:leaving|left|leave|lost (?:his|her|their) faith|atheist|ex muslim)\b'],
  topic='someone close is leaving Islam',
  text="""
That is painful, and it is good that you want to handle it with care. Here is how to approach it.

- Listen first. Ask why, without arguing. Often the reason is hurt, doubt, a bad experience with Muslims, or an unanswered question, and it is easier to help once you know which one.
- Stay kind and keep the relationship. Allah says there is no compulsion in religion ({QR 2:256}), and He tells us to invite with wisdom and good words ({QR 16:125}). Shouting, shaming or cutting them off pushes people further away.
- Remember that guidance is in Allah's hands: you convey, but you do not control the heart ({QR 28:56}). That takes some of the weight off you.
- Say something simple and true, for example: I care about you whatever you decide, I would like to understand, and my door is always open. Offer to look into their hardest question together, and say honestly when you do not know the answer.
- Make dua for them, and let your own character and prayer show what Islam gives.
- Do not do this alone: a trusted, calm teacher or imam can help with the real questions, and Hadi can help you find the Qur'an and Sunnah on a specific doubt.

If you want, tell me what they said their doubt is, and I will help you find an honest answer.
""",
  review='Pastoral advice with Qur\'an references only; a scholar should check the framing before launch.')

E('why-believe-islam',
  m=[r'^why should i (?:believe|follow|choose|convert|accept)(?: in)?(?: islam)?$|\bwhy should i become (?:a )?muslim\b', r'\bwhy (?:is|do you say|do muslims say|would you say) islam (?:is )?(?:the )?(?:true|truth|right|correct|the one true)\b', r'\b(?:prove|show me|convince me|how (?:do|can) (?:i|we|you) know) (?:that )?islam (?:is )?(?:true|the truth|right)\b', r'\bwhy do muslims (?:believe|think|say) (?:that )?islam is (?:the )?(?:true|truth|right|only)\b', r'\breasons? (?:to|for) (?:becom\w+|being|accept\w+) (?:a )?muslim\b', r'\bwhy (?:is )?islam\b.*\b(?:better|best|the answer)\b', r'\bconvince me (?:about |of )?islam\b'],
  go=['/new-muslim'],
  topic='why believe in Islam',
  text="""
Muslims hold with certainty that Islam is the one true religion with Allah ({QR 3:19}), the message every prophet brought, completed with Muhammad ﷺ. Here are the reasons Muslims give, and you are free to weigh them.

- One God, clearly: Islam asks you to worship the One Creator alone, with no partner, no intermediary and no confusion about who He is ({QR 112:1-4}).
- The Qur'an itself: it was preserved word for word, and Allah promised to protect it ({QR 15:9}). It challenges anyone who doubts it to bring something like it ({QR 2:23}), and it invites you to think: the heavens, the earth and the turning of night and day are signs for people who reason ({QR 3:190}).
- A complete way of life: worship, family, money, justice and mercy are all addressed, and the faith was completed for people ({QR 5:3}). The Prophet ﷺ was sent as a mercy to all the worlds ({QR 21:107}).
- Hearts find rest: remembering Allah brings calm ({QR 13:28}).
- No force: there is no compulsion in religion ({QR 2:256}). Allah invites with wisdom and good words ({QR 16:125}), so ask whatever you doubt.

Read a little of the Qur'an with its meaning, and ask your hardest question: I will answer from the sources. If your heart is moving toward Islam, the New Muslim path and the shahada are here whenever you are ready.
""",
  review='Standard reasons Muslims give, with Qur\'an references only; a scholar should check the framing before launch.')

E('pray-in-church',
  m=[r'\b(?:can|may|is it (?:ok|okay|allowed|permissible|halal|haram) (?:to|for me to)|am i allowed to) (?:i )?(?:pray|do salah|make salah|perform salah) (?:\w+ ){0,3}(?:in|inside|at) (?:a |the )?(?:church|synagogue|temple|chapel|cathedral)\b', r'\bpray(?:ing)? (?:\w+ ){0,3}(?:in|inside|at) (?:a |the )?(?:church|synagogue|chapel|cathedral)\b', r'\b(?:church|synagogue|chapel)\b.*\b(?:pray|salah|prayer)\b.*\b(?:muslim|islam|allowed|permissible|halal|haram)\b'],
  topic='praying in a church',
  text="""
Scholars differ, and the main views are these.

- Many scholars allow it: prayer is valid in any clean place, and a church or synagogue is a clean enclosed space in most cases. The condition is that the place is clean and you are not praying toward an image or statue.
- Some scholars dislike it when another place is available, because of the images and the worship of others that happens there, but still say your prayer is valid.
- While travelling, with no mosque or prayer room nearby, most scholars accept it, since missing the prayer time is worse. A park, a quiet corner or your hotel room is better if you have one.

Face the qibla, keep the place clean, and ask your local scholar if you want a ruling for your school. The Qibla screen in this app shows the direction from where you are.
""",
  go=['/qibla'],
  review='Summarises scholarly views without cited texts; a scholar should check each school.')

E('muslims-hate-jews',
  m=[r'\bwhy do muslims hate (?:the )?(?:jews|jewish people|christians|christianity|americans|the west|non muslims)\b', r'\b(?:do|does) (?:islam|muslims?) hate (?:the )?(?:jews|jewish people|christians|non muslims|kafirs?|disbelievers)\b', r'\bis islam (?:anti ?semitic|against (?:the )?(?:jews|christians))\b', r'\bwhy (?:are|is) muslims? (?:so )?(?:anti ?semitic|against jews)\b'],
  topic='islam and hatred',
  text="""
No. Islam does not teach hatred of Jews, Christians or anyone for their faith.

The Qur'an honours Musa, Ibrahim and Isa, calls Jews and Christians the People of the Book, and allows sharing their food and marrying their chaste women ({QR 5:5}). It commands justice even toward people we dislike ({QR 5:8}), and says that whoever takes one innocent life is as if he took the lives of all people ({QR 5:32}).

The Qur'an does disagree with some Jewish and Christian beliefs, as every faith disagrees with others on some points, and it criticises specific wrongdoing by specific people. That is not hatred of a people. Political conflicts today are political, not a teaching of the religion, and hating someone for being Jewish has no place in Islam.

Some individuals in every community are prejudiced. Muslims judge them by the Qur'an and the Prophet's character, not the other way round. If you have a particular verse or claim in mind, ask me and I will set out what the sources say.
""",
  review='Standard answer; a scholar should check the wording, especially on the political-conflict sentence.')

E('islam-spread-by-sword',
  m=[r'\bspread (?:by|with|through|using) (?:the )?(?:sword|force|violence|war)\b', r'\b(?:islam|muslims?)\b.*\b(?:forc\w*|compel\w*)\b.*\b(?:convert\w*|conversion|religion|believe)\b', r'\bdid (?:muslims|islam) (?:force|convert (?:people )?by force)\b', r'\bforced conversions?\b', r'\bconvert or die\b', r'\bis islam (?:a )?(?:violent|spread by)\b'],
  topic='islam and the sword',
  text="""
No. The Qur'an sets the rule: there is no compulsion in religion ({QR 2:256}), and people are invited with wisdom and good words ({QR 16:125}). Faith is a matter of the heart, and a belief that is forced is not accepted.

History is more careful than the slogan. Muslim armies did conquer lands, as every empire of the time did, but those were political conquests. People in those lands largely kept their own faiths for centuries: Christian, Jewish and other communities lived in Egypt, Syria, Iraq and Spain under Muslim rule long after the conquests. Some of the largest Muslim populations today, such as Indonesia and Malaysia, were never conquered by a Muslim army; Islam came through traders, teachers and Sufi preachers.

Fighting in the Qur'an is allowed to answer aggression, and even then without going beyond limits ({QR 2:190}).

Rulers in every age, Muslim or not, have sometimes done wrong, and Muslims judge them by the Qur'an and the Prophet's teaching, not the other way round. If you have a particular verse or event in mind, ask me and I will set out what the sources say.
""",
  review='Standard apologetic answer with a short historical summary; a scholar and a historian should check the historical claims before launch.')

E('same-sex-attraction-support',
  m=[r'\b(?:i|im|i m) (?:think |feel |believe |know |guess )?(?:i |that i )?(?:am |m |might be |may be |could be )?(?:an? )?(?:gay|lesbian|bisexual|queer|attracted to (?:men|women|boys|girls|the same (?:sex|gender)|my own (?:sex|gender)))\b', r'\b(?:i think|i feel|i might be|i may be|i am|im) (?:i )?(?:am )?(?:gay|lesbian|bisexual)\b', r'\bi (?:like|am attracted to|have feelings for) (?:other )?(?:men|boys|guys|women|girls) (?:and|but) (?:im|i am) (?:a )?(?:man|boy|guy|woman|girl)\b', r'\bsame sex attraction\b'],
  topic='same-sex attraction',
  text="""
Thank you for trusting me with that. You are not alone, and you are not beyond Allah's mercy.

Muslim scholars separate two things. A feeling or attraction you did not choose is not itself blamed. Acting on it outside a marriage between a man and a woman is what Islam does not permit, and Islam holds to that. Allah does not burden a soul beyond what it can bear ({QR 2:286}), and this is a test some people carry quietly, not a measure of your worth.

What can help:
- Do not hate yourself or hurt yourself. Shame makes this heavier.
- Speak to one person you trust: a gentle scholar or imam, or a Muslim counsellor. Choose carefully, because not everyone will respond with kindness.
- Hold on to your prayers, your du'a and the people who love you.

If you ever feel hopeless or unsafe, tell someone now: in Canada call or text 9-8-8.
""",
  review='Sensitive. States the mainstream scholarly position gently; a scholar and a Muslim counsellor should check the wording before launch.')

E('women-lead-prayer',
  m=[r'\b(?:can|may|is it allowed for|are) (?:a )?(?:women|woman|females?|ladies) (?:to )?(?:lead|be imams?|become imams?)\b', r'\bwomen\b.*\b(?:lead|leading)\b.*\bprayers?\b', r'\bfemale imams?\b', r'\bwoman imams?\b', r'\bwomen imams?\b', r'\bcan a woman (?:be|become) (?:an )?imam\b'],
  topic='women leading prayer',
  text="""
Scholars separate two questions.

Leading men: the great majority of scholars, across the four schools, say a woman does not lead men in the congregational prayer.

Leading women: this is where scholars differ. Some allow a woman to lead other women, standing in the middle of the row and not in front of it; others dislike it or do not allow it. Which view applies to you depends on the school you follow.

Whatever the school, a woman may teach, give talks, and lead her own family in du'a, and her prayer at home is complete. Ask a scholar you trust about your own situation.
""",
  review='Positions summarised by school without a cited text; a scholar should check the wording of each school.')

E('shift-work-prayer',
  m=[r'\b(?:night|late|rotating|graveyard|evening|early) shifts?\b.*\b(?:pray\w*|prayers?|fajr|salah|salat)\b', r'\bshift (?:work|job|worker)\b.*\b(?:pray\w*|prayers?|fajr|salah)\b', r'\b(?:work|job|boss|manager)\b.*\b(?:miss\w*|skip\w*|cant make) (?:fajr|dhuhr|asr|maghrib|isha|my prayers?|prayers?)\b'],
  topic='prayer and shift work',
  text="""
Prayer times follow the sun, not the clock, so night work changes when you are awake, not whether you pray. The Prayer Times page in this app shows today's window for where you are.

- Fajr runs from true dawn to sunrise. If you finish work before sunrise, pray Fajr first, even if you are about to sleep.
- If a shift runs through a prayer time, pray at work: a few minutes in a quiet corner, clothes clean, facing the qibla. Ask your manager for a short break; most workplaces agree to this.
- If you truly cannot leave your post, scholars say to do what you can when you can, and real need is taken into account; ask a scholar about your exact job.
- Do not let tiredness win: two alarms, the mat next to the bed, and a friend to text you.

Allah does not burden a soul beyond its capacity ({QR 2:286}).
""",
  review='Practical guidance; the point about a post that cannot be left is general and needs a scholar.')

E('child-death-explain',
  m=[r'\b(?:how|what) (?:do|should|can|to) (?:i|we)? ?(?:explain|tell|say|talk)\b.*\b(?:death|died|dying|passed away|dead)\b.*\b(?:child|children|kid|kids|toddler|son|daughter|\d+ ?(?:year|yr)s? ?old)\b', r'\b(?:explain|tell|talk)\w*\b.*\b(?:child|children|kid|kids|toddler|\d+ ?(?:year|yr)s? ?old)\b.*\b(?:death|died|dying|passed away|dead)\b', r'\b(?:my|our) (?:child|kid|son|daughter|toddler)\b.*\b(?:asks?|asking|wants to know)\b.*\b(?:death|die|dead|dying)\b', r'\bexplain death to\b'],
  x=[r'\b(?:my|our) (?:mom|mum|mother|dad|father|wife|husband|brother|sister|friend) (?:just |has |had )?(?:died|passed)\b'],
  go=['/huda/guide?id=huda-children-deen'],
  topic='explaining death to children',
  text="""
Children cope best with simple, true words, said gently and more than once.

- Say it plainly. For example: Grandma died. Her body stopped working. She cannot feel pain, cold or hunger any more. Avoid saying she went to sleep or that we lost her: these can make a small child afraid of bedtime or of getting lost.
- Say where she is, in faith: she is with Allah, who is more merciful to her than we can imagine. Every soul tastes death ({QR 3:185}), and we belong to Allah and return to Him ({QR 2:156}).
- Let them feel and ask. Crying is fine, and the same question again tomorrow is normal.
- Give them something to do: say Inna lillahi wa inna ilayhi raji'un together, make du'a, look at photos, give sadaqah on her behalf.
- Keep meals, bedtime and school as steady as you can. A child who seems fine and acts out later is grieving too.

If it goes on for weeks, with nightmares, not eating or fear of being alone, talk to your doctor or a counsellor.
""",
  review='Child-readable wording and the du\'a are standard; a scholar and a child counsellor should read it.')

E('missing-fajr-help',
  m=[r'\b(?:i|we) (?:keep|always|often|usually) (?:missing|oversleeping|sleeping through|sleep through|miss|oversleep) (?:my )?fajr\b', r'\b(?:how|tips) (?:do|can|to|should)?.{0,12}\b(?:wake up|get up|waking up|get up on time)\b.{0,15}\bfajr\b', r'\bcant (?:wake|get) up (?:for|to pray) fajr\b', r'\b(?:overslept|oversleep|slept through) fajr\b', r'\bmissed fajr\b.{0,20}\b(?:what|can|should|make up)\b'],
  topic='waking for fajr',
  text="""
This is one of the most common struggles, and the fix is usually practical.

- If you wake after sunrise, pray Fajr as soon as you wake; scholars agree a prayer missed through sleep is made up when you remember or wake. Do not carry guilt about it, but do not let it become a habit.
- Sleep earlier. Most missed Fajrs are decided the night before: phone away from the bed an hour before sleep, and Isha prayed, then bed.
- Two alarms, one across the room, so you have to stand up. Put the prayer mat and a glass of water where you will step.
- Ask someone to call you, or tell a friend you are aiming for Fajr every day.
- Make a short du'a as you fall asleep to wake for it, and pray Witr before bed if you may not wake in the night.

Allah has set the prayers at their times ({QR 4:103}) and loves the small steady deed more than the large one that is dropped. Start with one week of waking on time, not a lifetime.
""",
  review='Practical tips; the ruling on making up a missed prayer is the general view and needs a scholar.')

E('app-free-cost',
  m=[r'\bis (?:this |the |your )?(?:app|ar rayaan|arrayaan|hadi|everything|it) (?:really |completely |totally |actually |fully |all )?(?:free|paid|free to use|free of charge)\b',
     r'\bhow much (?:does|do|is) (?:the |this )?(?:app|hadi|it|ar rayaan|arrayaan) cost\b', r'\bhow much (?:is|does) (?:it|this) cost\b',
     r'\b(?:do|will|would|must|have) i (?:have to |need to |actually )?pay (?:for |to use )?(?:the |this |it |hadi |anything)\b',
     r'\b(?:is there|are there) (?:a |any )?(?:subscriptions?|premium|paywall|paid plans?|in app purchases?|hidden (?:fees|costs|charges)|charges?)\b',
     r'\b(?:subscription|premium|paywall|paid plan|pro version|in app purchases?|hidden (?:fees|costs|charges))\b',
     r'\bfree to use\b', r'\bcost anything\b', r'\bwill (?:it|the app|hadi) (?:stay|always be|remain|be) free\b', r'\bis there a free (?:version|plan)\b'],
  x=[r'\b(?:zakat|nisab|sadaqah|hajj|umrah|fidyah|kaffarah|fine|debt|loan)\b'],
  topic='privacy',
  text="""
Yes, it is free today. This is what the Settings screen says, under "What is free": "Everything in this app is free today, including Hādi, and nothing asks for a card. A paid plan for extra live answers is planned but not open yet. Connecting your own AI account is optional and advanced: it is under the More options menu (top right) on the Hādi screen."

So the prayer times, the Qur'an, the lessons, the games, the stories and I are all free to use now, with no account needed. There are no points, coins or ranks anywhere in the app, and the Privacy policy says: "We do not sell personal data or show advertising based on it."

What I cannot tell you is what will be paid for in future, or its price: I have no price list, and I will not guess. The Terms and Privacy screens in Settings are the place to read the exact words, and they are marked as drafts.
""",
  go=['/settings'],
  review='Quotes the Settings "What is free" card and the Privacy policy line; checked against the screens. The policy itself is still a draft awaiting a lawyer.')

E('app-tracking',
  m=[r'\b(?:does|is|do|are) (?:this |the |your )?(?:app|ar rayaan|arrayaan|hadi|you|it) (?:track|tracking|tracks|spy|spying|spies|watch|watching|watches|monitor|monitoring|monitors|record|recording|records|collect|collecting|collects|sell|selling|sells|listen|listening|listens|log|logging|logs|store|stores|storing|share|shares|sharing)\b.*\b(?:me|my|us|our|data|location|chats?|conversations?|information|activity|usage)\b',
     r'\bam i being (?:tracked|watched|monitored|recorded|spied on)\b', r'\bwhat (?:data|information) (?:does|do) (?:this |the )?(?:app|hadi|you) (?:collect|store|keep|save|have|take|gather|log|share)\b',
     r'\bis (?:this |the )?app (?:spyware|spying on me|watching me)\b', r'\b(?:any |is there |are there )(?:tracking|trackers|spyware|analytics|telemetry)\b', r'\bdoes (?:this |the )?app (?:have|use|contain|include) (?:tracking|trackers|analytics|telemetry)\b'],
  x=[r'\b(?:prayers?|streaks?|progress|fasts?|fasting|reading|points?|score|scores|habits?|kids?|children|child)\b'],
  topic='privacy',
  text="""
Here is what the app's own Privacy policy and screens say, without adding anything:
- Your settings, bookmarks, progress and reflections are stored on your device. Clearing the app's data erases them. My conversation with you is not saved: it stays on screen for this visit only.
- "We do not sell personal data or show advertising based on it."
- The Sources screen and the Support and wellbeing screen both say that nothing there is sent to analytics, and I know of no analytics or advertising service in the app.
- My answers come from a library built into the app. Only if you add your own AI key do your messages go to that provider. Messages that look like a personal crisis are answered on the device and are not sent or saved.
- A few features do reach outside services to work, and the policy lists them: prayer-time and map services, audio servers for recitation, and GitHub for updated content (which shows your IP address to that service). Location is used only if you give or allow it. If you play a YouTube or Spotify track in the Player, that service's player loads and may set cookies or show its own advertising.
- If you make an account, sign-in uses Firebase Authentication, and you can delete the account from Settings.
- A report about one of my answers is sent only when you press Send.
- The private log (totals of what you read and do) is off until you switch it on, and stays on your device.

The policy is marked as a draft and does not yet give a contact address, so please read it yourself in Settings.
""",
  go=['/settings'],
  review='Summarises the Privacy policy sections and screens; checked against the screens. The policy is a draft awaiting a lawyer, and has no contact address yet.')

E('app-notifications',
  m=[r'\b(?:turn|switch|stop|disable|enable|mute|silence|get rid of|remove|cancel|block|manage|change|set|set up|setup|control|configure|schedule)\b.*\b(?:notifications?|alerts?|reminders?)\b',
     r'\bnotifications?\b', r'\bhow (?:do|can) i get (?:prayer |adhan |azan )?(?:notifications?|alerts?|reminders?)\b', r'\b(?:prayer|adhan|azan) (?:alerts?|reminders?)\b', r'\bremind me\b.*\b(?:pray|prayer|prayers|adhan|fajr|dhuhr|asr|maghrib|isha)\b',
     r'\bwhy (?:am i getting|do i keep getting|does the app (?:send|keep sending))\b.*\b(?:alerts?|reminders?|notifications?|messages?)\b', r'\bstop (?:the )?(?:app )?(?:buzzing|pinging|beeping|bothering)\b'],
  x=[r'\b(?:zakat|hadith|ramadan|fasting|fast)\b.*\bhow (?:much|many)\b'],
  topic='notifications',
  text="""
The app has two kinds of reminders, and you control each one yourself:
- Prayer alerts: open Prayer Times. Each prayer has a bell next to it. Tap the bell to switch that prayer's alert on or off (when it is on the bell reads "Turn off the Fajr alert", for example). Lower on the same screen, the Phone notifications card has "Also remind me before", where you pick No or a number of minutes. On the Android and iPhone apps the notification arrives even when the app is closed; in a web browser, alerts only work while the page is open.
- Zakat reminders: each one has its own switch on the Zakat screen.

To stop notifications from the phone itself, use your phone's settings: Apps, then Ar-Rayaan, then Notifications. Nothing in this app sends a notification you have not switched on.
""",
  go=['/prayer', '/zakat'],
  review='Checked against the Prayer Times notification card and bell labels; the zakat reminder switches are described only in general terms.')

E('dua-toilet',
  m=[r'\b(?:dua|supplication)s?\b.*\b(?:toilet|bathroom|lavatory|restroom|washroom|latrine|call of nature|relieving)\b',
     r'\b(?:toilet|bathroom|lavatory|restroom|washroom|latrine)\b.*\b(?:dua|supplication)s?\b',
     r'\bwhat (?:do i|should i|to|do we|should we|is it that i should) (?:say|recite|read)\b.*\b(?:enter\w*|leav\w*|exit\w*|go\w* (?:in|to|into)|us\w*|coming out)\b.*\b(?:toilet|bathroom|lavatory|restroom|washroom|latrine)\b',
     r'\bghufranak\b', r'\bkhubuth\b', r'\bdua (?:for )?(?:entering|leaving|exiting) (?:the )?(?:khala|toilet)\b'],
  topic='toilet',
  text="""
On entering the toilet, the Prophet ﷺ used to say ({H bukhari:142|Anas reported that whenever the Prophet went into the toilet he said: O Allah, I seek refuge with You from the male and female evil spirits}):

{AR bukhari:142|اللهم إني أعوذ بك|والخبائث}

Allahumma inni a'udhu bika minal-khubuthi wal-khaba'ith.
Meaning: O Allah, I seek refuge in You from the male and female devils (and from filth and evil).

On coming out, he used to say ({H abudawud:30|Aisha reported that when the Prophet came out of the toilet he said: Ghufranaka, Your forgiveness}):

{AR abudawud:30|غف|رانك}

Ghufranaka. Meaning: I ask You for Your forgiveness.

Say the first before you go in (or before uncovering yourself, if you are outdoors), and the second when you come out. Many people begin with "Bismillah" first, and enter with the left foot and leave with the right; scholars differ on how firm the report for "Bismillah" is, and the du'a above is the part in Sahih al-Bukhari. These are said silently, in the heart or under the breath, not aloud inside the toilet. The rest of the manners are in the istinja answer: ask me "toilet etiquette".
""",
  review='Arabic is copied from the cited hadith by the build script; the transliteration is typed by hand and needs a reader to check it. The Bismillah, foot-order and silent-recitation points are standard teaching, not text-checked here.')

E('faith-doubt',
  m=[r'\b(?:losing|lost|lose|loosing) (?:my |the )?(?:faith|iman|belief|religion|deen)\b', r'\bmy (?:faith|iman|belief) (?:is|has|feels|got|was) (?:weak|weaker|gone|slipping|fading|dying|shaky|shaken|dead|low)\b',
     r'\bi (?:have|am having|keep having|got|ve got|feel) (?:some |many |a lot of |lots of )?doubts?\b', r'\bdoubts? (?:about|in|on|regarding) (?:islam|my faith|my religion|allah|god|the quran|the prophet|religion|everything)\b',
     r'\b(?:struggling|struggle|struggles) (?:with|in) (?:my )?(?:faith|iman|belief|believing)\b', r'\bi (?:am not|m not|am no longer|dont feel|do not feel|dont know if i am|do not know if i am) (?:sure|certain|convinced) (?:i |that i )?(?:believe|still believe|have faith)\b',
     r'\bi (?:dont|do not|cant|cannot|can t) (?:really )?(?:feel|find|have) (?:any |the |my )?(?:faith|iman|belief|connection to (?:allah|god))\b', r'\bquestioning (?:my |the )?(?:faith|islam|religion|iman|belief|everything)\b',
     r'\bi (?:dont|do not) know (?:if|whether|what) (?:i )?(?:believe|to believe)\b', r'\bwhat if (?:islam|it all|religion|everything) (?:is|isnt|is not) (?:true|real|false|wrong)\b'],
  x=[r'\b(?:increase|strengthen|boost|build|improve|renew|refresh|restore)\b', r'\b(?:leave|leaving|quit|quitting|abandon|renounce|exit)\b'],
  topic='faith',
  text="""
Thank you for telling me this. It is not easy to say, and I will not rush to fix you or lecture you.

Doubt is more common than people admit, and it is not the same as having left. Some of the Companions came to the Prophet ﷺ troubled by thoughts they felt were too terrible to say out loud. He did not shame them ({H muslim:132|some Companions told the Prophet they found in their minds thoughts too grave to speak of, and he said that this is the clear faith}). Ibrahim ﷺ asked Allah to show him how He gives life to the dead; when Allah asked "Have you not believed?" he said {Q 2:260|Yes, but [I ask] only that my heart may be satisfied}. Wanting the heart settled is not the same as denying.

Some things that often help:
- Say what the doubt is actually about. Is it a question (why is there suffering, how do I know the Qur'an is preserved, how do I know there is a God)? Is prayer feeling empty? Did someone in the community hurt you? Each needs a different answer. Tell me in your own words and I will answer from the sources where I can, and say plainly where I cannot.
- Do not carry it alone. A trusted teacher or imam who can listen without panicking, or a friend, is worth finding. A scholar can answer what I cannot.
- Keep the small things you can: a short prayer, a few ayat, a single honest sentence to Allah. Faith rises and falls; it is not always at the same height. Allah says: {Q 2:186|And when My servants ask you, [O Muhammad], concerning Me - indeed I am near}.
- If this comes with heaviness, hopelessness or thoughts of harming yourself, please tell me, and I will take that first. "Need help now" opens help lines for your country.

I am an app, not a person or a scholar, and I cannot see your heart. What I can do is stay with the question with you.
""",
  go=['/academy/aqeedah', '/feelings'],
  review='Pastoral wording, not a ruling. The two reports and verses are checked against their sources. Would benefit from a pastoral reader (an imam or counsellor) to check the tone.')

E('apostasy-ruling',
  m=[r'\bapostas\w*\b', r'\bapostates?\b', r'\bmurtad\w*\b', r'\briddah\b', r'\bridda\b',
     r'\b(?:leaving|leave|leaves|left|quit|quitting|abandon\w*|renounc\w*|exit\w*) (?:from )?(?:the )?(?:islam|religion of islam)\b.*\b(?:punish\w*|death|kill\w*|penalty|penalties|ruling|rulings|law|laws|sin|allowed|permitted|haram|consequences?|crime|executed|execution|hell|fire)\b',
     r'\b(?:punish\w*|death|kill\w*|penalty|penalties|ruling|rulings|law|laws|sin|allowed|permitted|haram|consequences?|crime|executed|execution)\b.*\b(?:leaving|leave|leaves|left|quit|quitting|abandon\w*|renounc\w*) (?:from )?(?:the )?islam\b',
     r'\bwhat happens (?:if|when) (?:a )?(?:muslim|someone|you|i|one|people) (?:leave|leaves|left|quit|quits|abandons?) islam\b', r'\bcan (?:a )?(?:muslim|someone|you) (?:leave|quit|abandon) islam\b', r'\bfreedom of (?:religion|belief|faith|conscience)\b', r'\bcompulsion in religion\b',
     r'\bis it (?:true|a fact) that (?:muslims|ex muslims|people who leave islam)\b.*\b(?:killed|executed|die|death)\b', r'\bex muslims?\b'],
  x=[r'\b(?:my|our) (?:son|daughter|child|children|husband|wife|friend|brother|sister|father|mother)\b',
     # A person asking about leaving Islam for themselves is met with the
     # personal answer below, not a summary of the legal positions.
     r'\bi (?:want|wanna|wish|am|m|have|plan|think|thinking|considering|will|would like)\b'],
  topic='apostasy',
  text="""
This is one of the most argued-over questions about Islam, so here is a straight answer with the texts and the disagreement, not a dodge.

What the texts say:
- The Qur'an protects freedom of belief: {Q 2:256|There shall be no compulsion in [acceptance of] the religion}, and {Q 18:29|whoever wills - let him believe; and whoever wills - let him disbelieve}. It warns of the loss in the Hereafter for one who turns back and dies in disbelief ({QR 2:217}). It does not name a punishment for this in the world.
- Hadith: {HS bukhari:3017|Ibn Abbas reported that the Prophet said if somebody discards his religion, kill him}, and {HS bukhari:6878|Abdullah reported the Prophet said the blood of a Muslim who confesses that none has the right to be worshipped but Allah cannot be shed except in three cases: a life for a life, a married person who commits illegal sexual intercourse, and the one who leaves Islam and separates from the community}.

How scholars have read them:
- The majority of classical jurists held that someone who openly leaves Islam is first called to repent, and that if he does not, a court may punish it with death. The schools differ on details, such as the time given to repent and whether a woman is treated the same (the Hanafi school does not put a woman to death for it).
- Other scholars, early and today, read the reports as a penalty for treason, deserting to an enemy or fighting the community (note the words "and separates from the community"), not for a private change of belief. They point to the verses above, and to the bedouin who asked the Prophet to cancel his pledge to Islam and left Madinah: he refused to cancel it, but did not punish him ({H bukhari:7211|Jabir reported that a bedouin pledged himself to Islam, then asked the Prophet three times to cancel his pledge, was refused, and left Madinah}).
- On one point there is wide agreement: this belongs to a lawful court, never to a family, a neighbour or a crowd. A person who hurts someone for leaving Islam is acting against Islam, and breaks the law in most countries.

I do not give a legal ruling, and this is not a verdict. A qualified scholar can tell you the position of a school in detail.
""",
  go=['/sources'],
  review='Balanced summary of a contested question: the classical majority position, the restricted-to-treason reading, and the agreement that no private person may act. Needs a scholar to confirm the attributions (including the Hanafi position on women) and the wording.')

E('leaving-islam-personal',
  m=[r'\b(?:thinking (?:of|about)|want(?:ed)? to|going to|wanna|planning to|considering|should i|about to|ready to|i want out and)\s+(?:be\s+)?(?:leave|leaving|quit|quitting|abandon\w*|renounc\w*|exit\w*|stop being)\b.*\b(?:islam|muslim|religion|faith|deen)\b',
     r'\bwhat do you think (?:about|of) (?:me )?(?:leaving|quitting|abandoning|renouncing)\b.*\b(?:islam|religion|faith)\b', r'\bi (?:dont|do not|no longer|cant|cannot) want to be (?:a )?muslim( anymore| any more| now)?\b',
     r'\bi (?:left|have left|am leaving|am done with|quit|have quit|am quitting|gave up) (?:on )?(?:islam|the religion|my religion|being muslim|my faith)\b', r'\bi (?:no longer|dont|do not|stopped|stop) believ\w* (?:in )?(?:islam|allah|god|the quran|religion)\b',
     r'\bi (?:want|wish) (?:to )?(?:leave|get out of|be out of) islam\b', r'\bi am (?:an? )?(?:ex muslim|exmuslim|atheist|agnostic|apostate)\b', r'\bi (?:became|have become|am becoming) (?:an? )?(?:atheist|agnostic|ex muslim)\b',
     r'\bi (?:hate|am sick of|am tired of|cant stand) (?:being (?:a )?muslim|islam|my religion)\b'],
  x=[r'\b(?:my|our) (?:son|daughter|child|children|husband|wife|friend|brother|sister|father|mother)\b'],
  topic='faith',
  text="""
I am glad you told me, and did not just go quiet with it. I will be honest with you: I will not pretend to be neutral about what Islam teaches, and I will not pressure you either.

What the Qur'an says first is that belief cannot be forced: {Q 2:256|There shall be no compulsion in [acceptance of] the religion}. No person, family or app is meant to frighten you into faith. Muslims also believe that turning away from the truth is serious before Allah ({QR 3:85}), and I would not be honest if I hid that. But the judgment on any heart belongs to Allah, not to me and not to anyone around you.

What I would rather do is hear what is behind it. People step away for very different reasons: honest questions nobody answered well, being hurt by Muslims or by a harsh family or community, grief, a faith that went numb, a new life or relationship, or simply not believing. Those are not the same, and I would speak differently to each. If you want to tell me, I will listen and answer from the sources where I can, and say so where I cannot.

A few things that may matter right now:
- You do not have to decide today, or alone. A teacher or imam who listens without shouting, or a friend, is worth talking to, and so is anyone you trust outside Islam.
- If you are afraid of how your family or community would react, your safety comes first. "Need help now" opens help lines for your country. By default, what you type to me stays on your device.
- Whatever you decide, you are still a person with dignity. No private individual has the right to harm or punish you for it.

Tell me what is behind it, if you like, and I will start there.
""",
  go=['/academy/aqeedah', '/feelings'],
  review='Pastoral wording, not a ruling. It states the Islamic position honestly (no compulsion; turning away is serious before Allah) without threatening. Needs a pastoral reader to check the tone.')

E('nine-five-sword',
  m=[r'\b9 ?:? ?5\b', r'\b(?:surah |sura )?(?:at )?(?:tawbah|taubah|tawba|bara.?ah|baraat)\b.*\b(?:5|five|kill|sword|polytheists|idolaters)\b', r'\bsword verses?\b', r'\bayat? (?:as )?sayf\b',
     r'\bkill (?:the )?(?:polytheists|idolaters|mushrikin|mushrikeen|pagans|disbelievers|unbelievers|infidels|kafirs?|non muslims?)\b', r'\b(?:quran|koran|islam|muslims?)\b.*\b(?:say|says|tell|tells|command|commands|order|orders|teach|teaches|allow|allows)\b.*\bkill\b.*\b(?:non muslims?|disbelievers|infidels|kafirs?|unbelievers|polytheists|idolaters|pagans|christians|jews)\b',
     r'\bfight (?:them|the polytheists|the disbelievers) wherever you find\b', r'\bwherever you find them\b'],
  topic='peace',
  text="""
Surah at-Tawbah 9:5 is often quoted on its own. Read in order, it belongs to a passage about a specific war: the idolaters of Makkah who had broken their treaties with the Muslims.

- The passage opens by ending the treaties with those idolaters who had broken them ({QR 9:1}). In the same breath it protects those who had not: {Q 9:4|Excepted are those with whom you made a treaty among the polytheists and then they have not been deficient toward you in anything or supported anyone against you; so complete for them their treaty until their term [has ended]}.
- Verse 5 then says: {Q 9:5|And when the sacred months have passed, then kill the polytheists wherever you find them and capture them and besiege them and sit in wait for them at every place of ambush. But if they should repent, establish prayer, and give zakah, let them [go] on their way}.
- The very next verse commands protection, not killing: {Q 9:6|And if any one of the polytheists seeks your protection, then grant him protection so that he may hear the words of Allah. Then deliver him to his place of safety}.
- And the reason is given a few verses on: {Q 9:13|Would you not fight a people who broke their oaths and determined to expel the Messenger, and they had begun [the attack upon] you the first time}.

How scholars read it: most take it as addressed to those particular hostile idolaters, at that time and in a state of war, and not as a standing order to kill anyone for not being Muslim. The same book says {Q 60:8|Allah does not forbid you from those who do not fight you because of religion and do not expel you from your homes - from being righteous toward them and acting justly toward them}, and the Prophet ﷺ warned: {HS bukhari:3166|Abdullah ibn Amr reported the Prophet said whoever killed a person having a treaty with the Muslims shall not smell the smell of Paradise}. Some classical commentators did say this verse cancelled the gentler verses on tolerance (the "sword verse" idea); many scholars, early and modern, reject that and keep 9:5 tied to its context of war. Scholars differ, and I am not the one to settle it.

If you want the wider teaching on fighting and peace, ask me "what is jihad?". For a ruling, ask a qualified scholar.
""",
  go=['/quran'],
  review='Reads 9:5 in its context (9:1-13) from the cited verses; the account of the commentators on abrogation is a summary of a disagreement and needs a scholar to confirm. Flagged for scholar review.')

E('app-maker-tradition',
  m=[r'\bwho (?:made|makes|built|builds|created|creates|develops?|developed|owns?|owned|runs?|funds?|funded|is behind|are behind) (?:this|the|your) (?:app|application|company|project)\b.*\b(?:sunni|shia|shiite|sect|madhhab|tradition|school)\b',
     r'\b(?:sunni|shia|shiite|sect|madhhab|tradition|school)\b.*\bwho (?:made|makes|built|builds|created|creates|develops?|developed|owns?|owned|runs?|funds?|funded|is behind|are behind) (?:this|the|your) (?:app|application|company|project)\b',
     r'\bis (?:this|the|your) (?:app|hadi)\b.*\b(?:sunni|shia|shiite|salafi|sufi|barelvi|deobandi|ahmadi|wahhabi|sect)\b', r'\bwhich (?:sect|tradition|madhhab|school|group|branch) (?:is |does )?(?:this |the |your )?(?:app|hadi|ar rayaan)\b',
     r'\bwhat (?:sect|tradition|madhhab|school|branch) (?:is|does) (?:this |the |your )?(?:app|hadi)\b', r'\bare you (?:sunni|shia|shiite|salafi|sufi)\b'],
  topic='about hadi',
  text="""
Two questions, answered plainly.

Who made it: Ar-Rayaan is an app of RHW Technologies, and the owner is Abdul G Khokhar. That is what the app states. It gives no funder, address or company details on any screen I can read from, so I have none to give you, and I will not guess any. What it does say: the Terms of Service (in Settings) describe Ar-Rayaan as a study and reflection companion, not a religious authority, and Our Sources says no named scholar has reviewed the app yet.

Sunni or Shia: I answer from the Sunni tradition, from the Qur'an and the Sunnah as the Sunni scholars transmit them, and where schools of law differ I name the Hanafi, Maliki, Shafi'i and Hanbali views. The hadith collections the app cites are the six main Sunni books (Sahih al-Bukhari, Sahih Muslim, and the four Sunan). It does not teach Shia law, and it does not rank or attack any Muslim group; where a question divides Sunni and Shia I say so rather than choose for you. Ask me "what is the difference between Sunni and Shia?" for the neutral account.

On cost: everything in this app, including me, is free today, and nothing asks for a card.
""",
  go=['/sources', '/settings'],
  review='States the tradition the app answers from (Sunni, with the four schools) as the Hadi about-screen already says. The maker is named as the owner stated it (Oct 2026): RHW Technologies, owner Abdul G Khokhar. No funder, address or company status is given because none has been stated.')

E('companion-friend',
  m=[r'\b(?:be|become) my (?:friend|companion|buddy|bestie|mate|best friend)\b', r'\b(?:are|r) you my (?:friend|companion|buddy)\b', r'\bcan (?:we|you and i) be (?:friends|best friends|buddies)\b', r'\bi (?:want|need) (?:a |you as a )?(?:friend|someone to talk to|somebody to talk to)\b',
     r'\bi have no (?:friends?|one to talk to|body to talk to)\b', r'\b(?:will|would) you be my friend\b', r'\bdo you (?:like|love|care about|miss) me\b', r'\bcan i (?:talk|vent) to you\b', r'\bcan we (?:just )?(?:talk|chat)\b'],
  topic='about hadi',
  text="""
I would like to be useful to you, and I will be honest about what I am: an app. I am not a person. I do not remember you the way a friend does, I cannot sit with you in a hard hour, and I will not notice if you go quiet. A friend should be a real person, and I do not want to stand in the place of one.

What I can do is talk about Islam and about this app, give you a du'a or a story, think a question through with you, and listen to what is on your mind. You are welcome to do that here, any time.

For the rest, real people: a relative or an old friend you have lost touch with; someone at your local masjid, or a class or halaqah there; a neighbour or colleague; and in a hard season, an imam or counsellor you can see in person. The Prophet ﷺ said {HS tirmidhi:2378|Abu Hurairah reported the Prophet said a man is upon the religion of his friend, so let one of you look at whom he befriends}. I would like you to have good ones.

If you are feeling very alone or low, tell me, and I will stay with that. "Need help now" opens help lines for your country.
""",
  go=['/feelings', '/search'],
  review='Honest-companion wording (what the app is not) and a pointer to real people; the one hadith is cited with its grade. No ruling.')

E('bored',
  m=[r'^(?:im |i am |i m )?(?:so |really |very |just )?bored$', r'\b(?:im|i am|i m|i feel) (?:so |really |very |just )?bored\b', r'\bentertain me\b'],
  topic='about hadi',
  text="""
Let us fix that. A few ideas:
- A story: the Stories section has the prophets, the companions, the Prophet's life and short tales, each with its sources.
- A game: Games has Qur'an knowledge, Stories trivia, the 99 Names, a word search, Ludo and chess. They keep no points, coins or ranks.
- A question: something you have always wondered about Islam. Ask me, and I will answer from the sources or say plainly that I cannot.
- Something small that is good for you: a short du'a, or a few ayat read slowly.

I am an app, so I cannot play or chat like a friend, but I am glad to help you find something worth your time.
""",
  go=['/stories', '/games'],
  review='')

E('evolution',
  m=[r'\bevolution\b', r'\bevolve\w*\b', r'\bdarwin\w*\b', r'\bnatural selection\b', r'\b(?:did|do|were) (?:humans?|we|men|people|adam) (?:come|descend|evolve|created)\w* (?:from|out of) (?:apes?|monkeys?|animals?|primates?)\b', r'\bhuman origins?\b.*\b(?:science|islam)\b'],
  topic='evolution',
  text="""
Short, honest answer: Muslims do not all agree on this, and it is a question for a scholar who also understands the science. I do not have a scholar-reviewed position to give you.

What nearly all scholars agree on: Allah is the Creator of everything, and the Qur'an teaches that Adam was created by Allah from clay and given a soul breathed from Him, and that the angels were told to prostrate to him ({Q 38:71-72|Indeed, I am going to create a human being from clay. So when I have proportioned him and breathed into him of My [created] soul, then fall down to him in prostration}). It also says: {Q 3:59|Indeed, the example of Jesus to Allah is like that of Adam. He created Him from dust}.

Where views divide:
- Many scholars, early and recent, say Adam was created directly and was not descended from earlier creatures, so they reject the evolution of human beings, while some accept change over time in other living things.
- Some contemporary Muslim scholars and scientists accept that the sciences describe how life developed, and read the Qur'an's account of Adam as a special act of Allah within that history.
- Others reject evolutionary theory as a whole, on religious or on scientific grounds.

I will not pick one for you. If it worries your belief, that is a fair question: ask a qualified scholar, ideally one who has studied the science, and keep asking.
""",
  go=['/academy/aqeedah'],
  review='A map of the positions, not a ruling: needs a scholar (ideally one trained in the sciences) to check that each position is fairly described.')

E('women-equality',
  m=[r'\b(?:does|is|do) (?:islam|the quran|muslims?|the religion)\b.*\b(?:women|woman|females?)\b.*\b(?:unequal|inferior|equal|oppress\w*|second class|less than|lower|subordinate|respect\w*|rights|treated)\b',
     r'\bwomen(?:s)? rights (?:in|under) islam\b', r'\bis (?:islam|the quran) (?:sexist|misogynist\w*|patriarchal|oppressive to women)\b', r'\bequality (?:of|between) (?:men and women|women and men|the sexes|genders?)\b', r'\bstatus of (?:women|woman) in islam\b',
     r'\bwhy (?:does|is) islam (?:oppress|mistreat|hate|degrade|discriminate against)\b.*\b(?:women|woman|females?)\b', r'\bislam (?:and|on) (?:women|gender equality|feminism)\b', r'\bare (?:women|men) equal in islam\b', r'\bdoes islam (?:treat|view|see|consider) women\b'],
  x=[r'\b(?:hijab|veil|niqab|burqa|dress|inherit\w*|beat\w*|hit\w*|polygam\w*|testimony|witness\w*|lead\w* prayer|imam)\b'],
  topic='women',
  text="""
A fair answer has two parts: what the texts give women, and where Muslims still argue.

Equal in worth before Allah: {Q 33:35|Indeed, the Muslim men and Muslim women, the believing men and believing women, the obedient men and obedient women, the truthful men and truthful women}, "for them Allah has prepared forgiveness and a great reward". And {Q 16:97|Whoever does righteousness, whether male or female, while he is a believer - We will surely cause him to live a good life}. Both come from one soul ({QR 4:1}), and no one is above another except in righteousness ({QR 49:13}).

Rights the texts give a woman: a share of inheritance of her own ({QR 4:7}), her own earnings and property ({QR 4:32}), the mahr that is hers, and a say in her marriage: {HS bukhari:5136|The Prophet said a matron should not be given in marriage without consulting her, and a virgin not without her permission, which is her silence}. The Prophet ﷺ also said {HS ibnmajah:1978|Abdullah ibn Amr reported the Prophet said the best of you are those who are best to their womenfolk}.

Where there are differences in the rules, which people notice: in most inheritance cases a son's share is twice a daughter's ({QR 4:11}), and in a written debt contract two women may stand in for one male witness ({QR 2:282}). Scholars explain these by the different financial duties the two carry; others, Muslim and not, feel they are unequal, and there is a living debate about how they apply today. Many customs that harm women in Muslim countries come from culture, not from the texts, and Islam does not excuse them.

I cannot settle the debate, and this is not a ruling. If you tell me which rule troubles you, I will take it by itself and give the sources.
""",
  go=['/academy/womens'],
  review='Balanced summary of rights and differences; the explanation of the inheritance and witness rules is the usual scholarly one but contested. Needs a scholar to check, ideally including a woman scholar.')

E('inheritance-half',
  m=[r'\bwhy (?:does|do|is|are|should) (?:a |the )?(?:women|woman|daughters?|sisters?|females?|girls?)\b.*\b(?:inherit\w*|half|share|less)\b', r'\b(?:women|woman|female|daughters?)\b.*\binherit\w*\b.*\b(?:half|less|unfair|unequal|two|2)\b',
     r'\binherit\w*\b.*\b(?:women|woman|female|daughters?)\b.*\b(?:half|less|unfair|unequal)\b', r'\bmale (?:gets|get|receives?|inherits?) (?:double|twice|two)\b', r'\bdouble (?:share|portion)\b.*\b(?:men|male|sons?|brothers?)\b', r'\bwhy do (?:men|sons|brothers) (?:get|inherit|receive) (?:more|double|twice)\b', r'\b4 ?11\b'],
  topic='inheritance',
  text="""
The rule comes from the Qur'an: {Q 4:11|Allah instructs you concerning your children: for the male, what is equal to the share of two females}. It sits alongside the verse that gave women a fixed, obligatory share of their own: {Q 4:7|For men is a share of what the parents and close relatives leave, and for women is a share of what the parents and close relatives leave, be it little or much - an obligatory share}.

It is not "women always get half". The doubling applies to a son and a daughter inheriting from the same parent. In other cases they are equal or the woman receives as much: both parents get a sixth if the deceased left children ({Q 4:11|And for one's parents, to each one of them is a sixth of his estate if he left children}), and brothers and sisters through the mother share equally ({QR 4:12}).

The reasons scholars give (this is explanation, not part of the verse): the man carries financial duties the woman does not. He must pay the mahr, and maintain his wife and children, and often other relatives, whatever his wife owns. A woman's inheritance, mahr and earnings stay hers, and she is not required to spend them on the household. So, they say, the two shares are not the same weight in practice.

Some people still find it unfair, especially in families where women also support the household; Muslim scholars and writers discuss it, and I cannot settle it. The share itself is fixed by the Qur'an. For a real estate, a qualified scholar must work out each person's share, because it depends on who survives.
""",
  go=['/academy/transactions'],
  review='The verse is quoted exactly; the stated reasons are the usual scholarly explanation and are contested. Needs a scholar to check.')

E('handshake-opposite-gender',
  m=[r'\b(?:shak\w*|handshakes?|hand ?shakes?) (?:hands?)?\b.*\b(?:wom[ae]n|girls?|females?|ladies|lady|opposite|non ?mahram|ajnabi|ajnabiyyah|men|man|males?|boys?|coworkers?|colleagues?|boss|teacher|doctor|sister|brother in law)\b',
     r'\b(?:wom[ae]n|girls?|females?|ladies|lady|opposite (?:sex|gender)|non ?mahram|men|man|males?|boys?)\b.*\b(?:shak\w* hands?|hand ?shakes?|handshakes?)\b', r'\b(?:hand ?shake|handshakes)\b.*\b(?:islam|haram|allowed|permissible|halal)\b'],
  topic='etiquette',
  text="""
Scholars differ on this, so I will give you the views and the texts rather than one verdict.

The texts: Aisha reported that when women pledged themselves to the Prophet ﷺ he took the pledge by words alone ({H muslim:1866|Aisha reported that when believing women migrated to Madinah they were tested by the verse of allegiance, and whoever agreed to it, the Messenger said to her: I have accepted your pledge, by words only}), and that his hand never touched the hand of a woman other than one he was permitted to ({H bukhari:7214|Aisha reported that the Prophet used to take the pledge from women by words only, and his hand did not touch any woman's hand except the one his right hand possessed}).

Views:
- Most scholars of the four schools say a man and a woman who are not close relatives (not mahram) should not shake hands, and that this is forbidden, with some allowing it with an old person where desire is not a concern.
- Some contemporary scholars allow it when there is no desire and no other way to be polite, such as at work or in a society where refusing causes real hurt, while saying that not shaking is better.
- Many Muslims politely avoid it either way. A smile, a hand on the chest and a warm greeting ("peace be upon you", or "good to meet you") is accepted by almost everyone, and you can say, kindly, "I do not shake hands, nothing personal".

For your own situation, follow your school or ask a scholar you trust. This is not a ruling.
""",
  go=['/huda'],
  review='A fair summary of a contested point; the hadith are cited with their numbers. The count and attribution of the permissive view need a scholar to check.')

E('wudu-mistakes',
  m=[r'\b(?:common |usual |frequent |typical |big |biggest )(?:mistakes?|errors?)\b.*\bwudu\b', r'\bwudu\b.*\b(?:mistakes?|errors?|wrong|incorrect|invalid|not valid|valid)\b', r'\bwhat (?:do|can|did) (?:i|people|we) (?:do )?wrong\b.*\bwudu\b', r'\bam i doing wudu (?:right|correctly|wrong)\b', r'\bhow (?:do|can) i know (?:if )?my wudu is (?:valid|right|correct|complete)\b'],
  x=[r'\bwhat breaks\b', r'\bwhat nullif\w*\b', r'\bwhat invalidat\w*\b'],
  topic='wudu',
  text="""
Mistakes people often make in wudu, and the points they miss:
- Missing the heels or part of the feet. The Prophet ﷺ saw people hurrying and rubbing wet hands over their feet and called out: {HS muslim:241|Abdullah ibn Amr reported that some people performed ablution hurriedly on a journey and their heels were dry, and the Prophet said woe to dry heels, because of Hell-fire, and told them to make their ablution thorough}.
- Rushing, or wiping instead of washing. The face, the arms to the elbows and the feet must be washed, and the head wiped ({QR 5:6}).
- Skipping the elbows, the area under the chin, or between the fingers and toes, or not wiping the whole head (the schools differ on how much of the head must be wiped).
- Anything on the skin that keeps water from reaching it, such as paint, thick nail polish or wax. Water must touch the skin.
- Wasting water. The Prophet ﷺ made wudu with about a mudd of water ({H bukhari:201|Anas reported that the Prophet used to perform ablution with one mudd of water}). Being careful with water is part of the sunnah.
- Doubting again and again. If you are not sure whether you broke wudu, you stay in wudu until you are certain.

For the exact order of the steps, ask me "how do I make wudu" and I will list them.
""",
  go=['/huda/guide?id=huda-wudu'],
  review='Which points need the whole head wiped, and nail polish, differ by school and are standard teaching, not text-checked here. The two hadith are cited with their numbers.')

E('intentions-hadith-grade',
  m=[r'\b(?:grade|graded|authentic|authenticity|sahih|saheeh|hasan|daif|weak|fabricated|real|true|genuine|source|reference|where is|number|reliable)\b.*\b(?:actions|deeds|works) (?:are|is) (?:only |judged )?(?:by|according to|with) (?:the )?intentions?\b',
     r'\b(?:actions|deeds|works) (?:are|is) (?:only |judged )?(?:by|according to|with) (?:the )?intentions?\b.*\b(?:grade|graded|authentic|authenticity|sahih|saheeh|hasan|daif|weak|fabricated|real|true|genuine|source|reference|number|reliable)\b',
     r'\binnama\w*\b.*\b(?:grade|authentic|sahih|source|number)\b'],
  topic='hadith',
  text="""
"Actions are by intentions" is among the most firmly established of all hadith. It is reported by Umar ibn al-Khattab, and it is the very first hadith in Sahih al-Bukhari ({H bukhari:1}), and also in Sahih Muslim ({H muslim:1907}). Because both Sahih collections include it, scholars call it agreed upon, and neither gives it a separate grade: inclusion in the two Sahihs is the highest level of acceptance. It is also the first of the Forty Hadith of Imam an-Nawawi.

Its meaning, in short: a deed is judged by what the person meant by it, so the same act can be worship or nothing depending on the intention. Look at the source card under this answer, or open the Hadith screen to see it with its number.
""",
  go=['/hadith'],
  review='Collection numbers verified in the hadith corpus; the statement about acceptance of the two Sahihs is the standard view.')

E('pray-in-english',
  m=[r'\b(?:pray|prayer|prayers|recite|read|say|salah)\b.*\bin english\b', r'\bin english\b.*\b(?:pray|prayer|prayers|recite|dua|salah|fatiha|quran)\b',
     r'\b(?:pray|prayer|recite|read|say)\b.*\b(?:in my own language|in my language|in urdu|in bengali|in bangla|in turkish|in any language|in another language|in a language other than arabic|in my mother tongue|in translation)\b',
     r'\bdo i (?:have to|need to|must|really need to) (?:pray|recite|say|read|learn).*\barabic\b', r'\bcan i (?:pray|recite|say|read) .*\b(?:own language|my language|translation)\b', r'\bpray without (?:knowing|learning|memori\w+|speaking|understanding) arabic\b',
     r'\barabic (?:required|necessary|needed|mandatory|compulsory) (?:for|in) (?:the )?prayers?\b', r'\bi (?:dont|do not|cant|cannot) (?:speak|know|read) arabic\b.*\bpray\b', r'\bis it (?:okay|ok|allowed|permissible|valid) to pray in (?:english|another language|my language)\b'],
  topic='prayer words',
  text="""
Scholars differ, so here is the honest picture, then what to do now.

- The Prophet ﷺ taught the prayer in Arabic, and the Qur'an recited in it is Arabic. Most scholars (the Maliki, Shafi'i and Hanbali schools, and the two companions of Abu Hanifa) say the Qur'an and the words of the prayer must be said in Arabic, and that a person who really cannot yet say them says what they can and keeps learning.
- A narrower opinion attributed to Abu Hanifa allowed the Fatihah in another language for someone who cannot recite Arabic; the later Hanafi scholars took the other view. Ask an imam of your school which applies to you.
- Du'as in your own language: outside the prayer, you can ask Allah in any language, right after the salam. Inside the obligatory prayer, scholars differ on whether you may make a du'a in your own words.

What to do now, as a new learner: do not wait to be perfect. If you cannot yet say al-Fatihah, the Prophet ﷺ taught a man who could not memorise any of it to say "Subhanallah, walhamdulillah, wa la ilaha illallah, wallahu akbar, wa la hawla wa la quwwata illa billah" in its place while he learned ({H abudawud:832|A man who could not learn the Qur'an was told to say glory be to Allah, praise be to Allah, there is no god but Allah, Allah is most great, and there is no might nor strength but in Allah}). The New Muslim Path teaches the words step by step: Day 5 for the movements, Day 11 for the Fatihah and this fallback, and Day 13 for this very question.

I am not giving a ruling; ask an imam about your own case.
""",
  go=['/new-muslim', '/huda/guide?id=huda-prayer'],
  review='States the difference among the schools and the Abu Hanifa narration in general terms; needs a scholar to confirm the attributions. The fallback phrase is cited from Abu Dawud 832 (graded hasan by al-Albani).')

E('forgot-prayer-words',
  m=[r'\b(?:what if|if) i (?:forget|forgot|cant remember|cannot remember|dont remember|do not remember|dont know|do not know|mess up|make a mistake in|get stuck in|go blank in)\b.*\b(?:words?|prayers?|recit\w+|fatiha|surah|dua|ayat|verses?|arabic|what to say)\b',
     r'\bi (?:forgot|forget|cant remember|dont remember|dont know|do not know|cannot remember) (?:the |some of the |what to say in |what to recite in )?(?:words|prayers?|recitation|fatiha|surah|what to say|what to recite)\b', r'\bi (?:dont|do not) (?:know|have) (?:any |the )?(?:words|surahs?|fatiha|quran|arabic) (?:to pray|for prayer|for the prayer|yet|memorised|memorized)\b',
     r'\bi cant (?:memorise|memorize|learn|remember) (?:the |any )?(?:fatiha|surahs?|quran|prayers?|words)\b', r'\bnot memori[sz]ed (?:the )?(?:fatiha|prayers?)\b', r'\bwhat (?:do|should) i (?:say|do) (?:if|when) i (?:cannot|cant|dont|do not) (?:know|remember|recite|say) (?:the )?(?:fatiha|words|surah|quran)\b'],
  x=[r'\b(?:rakah|raka|sujud|ruku|forgot (?:the |an )?extra|tashahhud|sit)\b'],
  topic='prayer words',
  text="""
First: do not be afraid, and do not stop praying. Everyone who learns the prayer goes blank at times, and Allah sees the effort.

- If you are in the prayer and cannot recall a word, say what you can, stay still, and carry on. A slip does not need you to start again.
- If you have not yet learned al-Fatihah, the Prophet ﷺ taught a man who could not memorise any of the Qur'an to say "Subhanallah, walhamdulillah, wa la ilaha illallah, wallahu akbar, wa la hawla wa la quwwata illa billah" in its place until he learned it ({H abudawud:832|A man who could not learn the Qur'an was told to say glory be to Allah, praise be to Allah, there is no god but Allah, Allah is most great, and there is no might nor strength but in Allah}). The Path (Day 11) has these words in Arabic with the sound and the meaning.
- Use the New Muslim Path to learn a little each day, and keep a card with the words beside you at first. Listen to a reciter for the sound.
- If you forget a whole act (a bow, a prostration, a sitting) or are unsure how many rak'ahs you prayed, there is a remedy: ask me "what is sujud as-sahw?".

If the question is about a prayer you already prayed and you are worried about whether it counts, a teacher can tell you; I cannot rule on it.
""",
  go=['/new-muslim', '/huda/guide?id=huda-sujud-sahw'],
  review='The fallback phrase is cited from Abu Dawud 832 (graded hasan by al-Albani); the encouragement not to restart after a slip in recitation is general advice, not text-checked.')

E('sitting-in-prayer-words',
  m=[r'\bwhat (?:do|should|can|to) (?:i |we |you )?(?:say|recite|read|do)\b.*\b(?:sit|sitting|sat|sit down|sit in|between the two|in the middle|after the second)\b.*\b(?:prayers?|rakah)\b',
     r'\bwhat (?:do|should|to) (?:i |we )?(?:say|recite|read)\b.*\b(?:when|while) (?:i )?(?:sit|sitting|sat)\b', r'\bwhat (?:to|do i|should i) (?:say|recite|read) (?:in|during) (?:the )?(?:last |second |final |first )?(?:sitting|sit)\b',
     r'\bwords (?:of|for) (?:the )?(?:sitting|sit)\b', r'\bwhat (?:comes|do i say|do we say) after (?:the )?(?:second |last )?(?:rakah|sujud|prostration)\b'],
  topic='tashahhud',
  text="""
There are two sittings, with different words.

Sitting between the two prostrations (in every rak'ah): say "Rabbighfir li", meaning "My Lord, forgive me" ({H abudawud:874|Hudhayfah described the Prophet's night prayer: between the two prostrations he said, My Lord, forgive me, My Lord, forgive me}).

The sitting at the end of the second rak'ah (and the last sitting of every prayer): say the tashahhud. The Prophet ﷺ taught Ibn Mas'ud its words ({H bukhari:831|Ibn Mas'ud reported that the Prophet taught the tashahhud: greetings, prayers and good words are for Allah; peace be on you O Prophet; peace on us and on Allah's righteous servants; I bear witness there is no god but Allah and Muhammad is His servant and messenger}):

{AR bukhari:831|التحيات لله|الصالحين} {AR bukhari:831|أشهد أن لا|ورسوله}

At-tahiyyatu lillahi was-salawatu wat-tayyibat. As-salamu 'alayka ayyuhan-nabiyyu wa rahmatullahi wa barakatuh. As-salamu 'alayna wa 'ala 'ibadillahis-salihin. Ash-hadu an la ilaha illallah, wa ash-hadu anna Muhammadan 'abduhu wa rasuluh.

Meaning: all greetings, prayers and good things are for Allah. Peace be upon you, O Prophet, and the mercy of Allah and His blessings. Peace be upon us and upon the righteous servants of Allah. I bear witness that there is no god but Allah, and I bear witness that Muhammad is His servant and messenger.

In the last sitting, after this, you also send blessings on the Prophet ﷺ and then give the salam (ask me "salawat in prayer" for those words). The New Muslim Path teaches all of this on Days 5, 13 and 21.
""",
  go=['/new-muslim', '/huda/guide?id=huda-prayer'],
  review='The transliteration is typed by hand from the Arabic shown; please have a reader check it. The second sitting of a three- or four-rak\'ah prayer differs by school (some stop at the tashahhud).')
