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

E('dua-for-deceased-loved-one',
  m=[r'\b(?:dua|duas|pray|prayer|supplicat\w*)\b.*\b(?:for|to help)\b.*\b(?:her|him|them|my (?:mum|mom|mother|father|dad|parents?|husband|wife|son|daughter|brother|sister|grandmother|grandfather|nan|nani|nana|dada|dadi))\b.*\b(?:passed|died|deceased|gone|death)\b', r'\b(?:my|our) (?:mum|mom|mother|father|dad|parents?|husband|wife|son|daughter|brother|sister|grandmother|grandfather|nan|nani|nana|dada|dadi|friend)\b.*\b(?:passed away|passed on|died|has died|is dead|just died)\b.*\b(?:dua|duas|pray|prayer|what can i do|how can i help)\b', r'\b(?:dua|duas)\b.*\b(?:for the dead|for the deceased|for someone who (?:died|passed)|for a loved one who (?:died|passed))\b', r'\bwhat can i do for (?:my (?:mum|mom|mother|father|dad|parents?|husband|wife|son|daughter|brother|sister)|someone) who (?:died|passed)\b'],
  topic='dua and deeds for someone who has died',
  text="""
I am sorry for your loss. May Allah have mercy on her and make her grave wide and full of light. Grief this fresh is heavy, and it is fine to grieve.

There is a lot you can still do for her, and it reaches her:
- Make dua for her often. A short one: Allahumma ighfir laha warhamha wa 'afiha wa'fu 'anha (O Allah, forgive her, have mercy on her, keep her safe and pardon her). Use "lahu" and "warhamhu" for a man. The Prophet (peace be upon him) taught a dua like this in the funeral prayer (Sahih Muslim).
- Ongoing charity (sadaqah jariyah) in her name: water for people, a tree, helping to feed someone, sponsoring a child's learning, a copy of the Qur'an. A hadith in Sahih Muslim says that when a person dies their deeds stop except three: ongoing charity, knowledge that benefits others, and a righteous child who prays for them.
- Pay any debts she left, and keep any good promise she made, if you can.
- Give sadaqah on her behalf. Scholars agree it reaches the one who has died.
- Keep her good relations going: be kind to her friends and relatives.
- The Qur'an says every soul will taste death, and that to Allah we return ({QR 3:185}). Your patience and your dua are rewarded.

If a scholar or local imam can sit with you, that helps too. This is general information, not a fatwa.
""",
  review='Condolence plus dua and sadaqah jariyah; scholar should check the wording.')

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

- "Allah made everything: the sky, the trees, you and me. He is not like anything He made, so we cannot picture Him." (The Qur'an says nothing is like Him, {QR 42:11}.)
- "Allah is close to us. He hears us and sees us. When we make dua, He hears." (The Qur'an: "I am near, I answer the call of the one who calls", {QR 2:186}.)
- "We cannot see Allah in this life, but we can feel how kind He is: the food, the rain, our family."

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
