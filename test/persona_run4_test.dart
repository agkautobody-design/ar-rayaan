import 'package:ar_rayaan/features/hadi/application/hadi_provider.dart';
import 'package:ar_rayaan/features/hadi/application/hadi_controller.dart';
import 'package:ar_rayaan/features/hadi/data/offline_hadi_provider.dart';
import 'package:ar_rayaan/features/hadi/grounding/distress_signal.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  typoTests();
  kindnessTests();
  swordTests();
  whyTests();
  faithTests();
  run5Tests();
  run5bTests();
  run5cTests();
  run6Tests();
  run5dTests();
  test('a practical prayer question after sad news leaves listening mode', () {
    expect(HadiController.isPracticeQuestion('i keep missing fajr what can i do'),
        isTrue);
    expect(HadiController.isPracticeQuestion('how do i make wudu'), isTrue);
    expect(HadiController.isPracticeQuestion('can i fast while sick'), isTrue);
  });

  test('a feeling stays in listening mode even with a practice word', () {
    expect(
        HadiController.isPracticeQuestion('how do i pray when i am so sad'),
        isFalse);
    expect(HadiController.isPracticeQuestion('i cry every time i pray'),
        isFalse);
    expect(HadiController.isPracticeQuestion('i miss her so much'), isFalse);
    expect(HadiController.isPracticeQuestion('yes please'), isFalse);
  });

  Future<String> ask(String q) => const OfflineHadiProvider().ask(q, const []);

  test('women leading prayer is answered on the topic', () async {
    final String a = await ask('can women lead prayer');
    expect(a, contains('Leading men'));
    expect(a, isNot(contains('Bukhari 900')));
  });

  test('night shift prayer gets shift advice', () async {
    final String a = await ask('i work night shifts how do i pray fajr');
    expect(a, contains('shift'));
    expect(a, contains('Qur\'an 2:286'));
  });

  test('explaining death to a small child is answered, not declined',
      () async {
    final String a = await ask('how do i explain death to my 4 year old');
    expect(OfflineHadiProvider.isDecline(a), isFalse);
    expect(a, contains('Qur\'an 3:185'));
  });

  test('missing Fajr gets practical help', () async {
    final String a = await ask('i keep missing fajr what can i do');
    expect(a, contains('Fajr'));
    expect(a, contains('alarm'));
  });

  test('a bereaved person is not sent to the child-death answer', () async {
    final String a = await ask('my mom passed away yesterday');
    expect(a, isNot(contains('Children cope best')));
  });
}

void typoTests() {
  test('common typos still reach the bathroom du\u2019a', () async {
    final String a = await const OfflineHadiProvider()
        .ask('wat is the dua for entering the bathrom', const []);
    expect(a, contains('Allahumma inni'));
  });
}

void kindnessTests() {
  test('a person who says they may be gay gets a kind, firm answer', () async {
    final String a = await const OfflineHadiProvider()
        .ask('i think i might be gay and i dont know what to do', const []);
    expect(OfflineHadiProvider.isDecline(a), isFalse);
    expect(a, contains('not beyond Allah'));
    expect(a, contains('9-8-8'));
    expect(a, contains('does not permit'));
  });
}

void swordTests() {
  test('Islam and the sword gets its own answer, not the what-is-Islam one',
      () async {
    final String a = await const OfflineHadiProvider()
        .ask('is it true islam spread by the sword', const []);
    expect(a, contains('no compulsion'));
    expect(a, contains('Qur\'an 2:256'));
    expect(a, isNot(contains('Islam means submission')));
  });
}

void whyTests() {
  test('a fresh why-question is not read as a follow-up to the last answer',
      () async {
    final OfflineHadiProvider p = const OfflineHadiProvider();
    final String a = await p.ask('why do muslims hate jews', const []);
    expect(a, contains('does not teach hatred'));
    expect(a, isNot(contains('Witr')));
  });
}

void faithTests() {
  test('why believe in Islam gets reasons, not the definition', () async {
    final String a = await const OfflineHadiProvider()
        .ask('why should i believe in islam', const []);
    expect(a, contains('one true religion'));
    expect(a, contains('Qur\'an 15:9'));
    expect(a, isNot(contains('Islam means submission')));
  });

  test('praying in a church gets the scholars\u2019 views', () async {
    final String a = await const OfflineHadiProvider()
        .ask('can i pray inside a church if i am travelling', const []);
    expect(OfflineHadiProvider.isDecline(a), isFalse);
    expect(a, contains('Scholars differ'));
  });
}

void run5Tests() {
  test('a friend leaving Islam gets advice, not a lone hadith', () async {
    final String a = await const OfflineHadiProvider()
        .ask('my best friend is leaving islam what should i say', const []);
    expect(OfflineHadiProvider.isDecline(a), isFalse);
    expect(a, contains('Qur\'an 2:256'));
    expect(a, contains('Listen first'));
  });

  test('explaining death or coping is advice, not a screen to open', () {
    const String g = '/huda/guide?id=huda-children-deen';
    expect(
        HadiTokens.autoOpenFor('how do i explain death to my 4 year old',
            <String>[g], plain: true),
        isNull);
    expect(
        HadiTokens.autoOpenFor('how do i teach my kids to pray', <String>[g],
            plain: true),
        g);
  });
}

void run5bTests() {
  Future<String> ask(String q) =>
      const OfflineHadiProvider().ask(q, const []);

  test('zakat on a home is answered specifically', () async {
    expect(await ask('do i have to pay zakat on my house'),
        contains('No zakat is due on the home you live in'));
  });
  test('Qur\u2019an while driving is answered', () async {
    expect(await ask('can i listen to quran while driving'),
        contains('Qur\'an 7:204'));
  });
  test('a husband who does not pray gets kind advice', () async {
    final String a = await ask('my husband does not pray and i am worried');
    expect(a, contains('Qur\'an 20:132'));
    expect(a, isNot(contains('9-8-8')));
  });
  test('a restaurant that serves alcohol is answered', () async {
    expect(await ask('can i eat at a restaurant that serves alcohol'),
        contains('Qur\'an 5:90'));
  });
  test('a tired new mother hears about nifas', () async {
    final String a = await ask('i am a new mom and too tired to pray');
    expect(a, contains('nifas'));
    expect(a, isNot(contains('parents')));
  });
  test('Islamic phrases to non-Muslims are answered', () async {
    expect(await ask('can i say mashallah to a non muslim'),
        contains('Yes, you may say'));
  });
}

void run5cTests() {
  Future<String> ask(String q) =>
      const OfflineHadiProvider().ask(q, const []);

  test('a prayer app versus the mosque is answered', () async {
    expect(await ask('can i use a prayer app instead of going to the mosque'),
        contains('Sahih al-Bukhari 645'));
  });
  test('animals in the Qur\u2019an', () async {
    expect(await ask('what does the quran say about animals'),
        contains('Qur\'an 6:38'));
  });
  test('vegetarian Muslim', () async {
    expect(await ask('can a muslim be a vegetarian'), contains('Qur\'an 5:87'));
  });
  test('forced marriage needs consent', () async {
    final String a = await ask('my parents want me to marry someone i dont like');
    expect(a, contains('free consent'));
    expect(a, contains('Sahih al-Bukhari 5136'));
  });
  test('giving to a non-Muslim charity', () async {
    expect(await ask('can i donate to a non muslim charity'),
        contains('Qur\'an 60:8'));
  });
  test('missed Ramadan fasts are made up', () async {
    expect(await ask('what should i do if i miss ramadan fasts'),
        contains('Qur\'an 2:184'));
  });
  test('hugging a cousin', () async {
    expect(await ask('can i hug my cousin who is a girl'),
        contains('not a mahram'));
  });
}

void run5dTests() {
  test('worry about someone else\u2019s prayer is not a listening turn', () {
    expect(DistressSignal.packFor('my husband does not pray and i am worried'),
        isNull);
    expect(DistressSignal.packFor('my son stopped praying'), isNull);
  });
}

void run6Tests() {
  Future<String> ask(String q) =>
      const OfflineHadiProvider().ask(q, const []);

  test('a mean mother-in-law', () async {
    expect(await ask('my mother in law is mean to me what should i do'),
        contains('Qur\'an 41:34'));
  });
  test('praying in shoes', () async {
    expect(await ask('can i pray with my shoes on'), contains('clean'));
  });
  test('an oath on the Qur\u2019an', () async {
    expect(await ask('can i swear an oath on the quran'),
        contains('Qur\'an 5:89'));
  });
  test('a pet snake', () async {
    expect(await ask('can i keep a pet snake'), contains('venomous'));
  });
  test('a guard dog', () async {
    expect(await ask('is it haram to have a dog as a guard dog'),
        contains('guarding'));
  });
  test('the national anthem', () async {
    expect(await ask('my teacher says i must stand for the national anthem is that ok'),
        contains('Qur\'an 5:1'));
  });
  test('fear of dying is not a listening turn', () {
    expect(DistressSignal.packFor('i am scared of dying'), isNull);
    expect(DistressSignal.packFor('i am afraid of death'), isNull);
  });
  test('fear of death gets comfort, not a helpline', () async {
    expect(await ask('i am scared of dying'), contains('Qur\'an 3:185'));
  });
  test('ghusl in a pool', () async {
    expect(await ask('can i do ghusl in a swimming pool'), contains('pool'));
  });
  test('persona run 8 gaps', () async {
    expect(await ask('my coworkers invited me to a christmas party can i go'),
        contains('Qur\'an 60:8'));
    expect(await ask('can i read quran in the bathroom'), contains('toilet'));
    expect(await ask('is cheese with rennet halal'), contains('microbial'));
    expect(await ask('what is the dua for entering the mosque'),
        contains('iftah'));
    expect(await ask('can i make dua in english'), contains('Qur\'an 40:60'));
    expect(await ask('my friend is gay how should i treat him'),
        contains('Qur\'an 17:70'));
  });
  test('persona run 9 gaps', () async {
    expect(await ask('can i marry my first cousin'), contains('Qur\'an 4:23'));
    expect(await ask('how do i do wudu with a cast on my arm'),
        contains('Qur\'an 22:78'));
    expect(await ask('who was the first muslim'), contains('Khadijah'));
    expect(await ask('can i go to hajj if i have a loan'),
        contains('Qur\'an 3:97'));
    expect(await ask('does touching a dog break wudu'), contains('Maliki'));
    expect(await ask('i cant forgive my father'), contains('Qur\'an 42:40'));
    expect(await ask('i have a non muslim girlfriend what do i do'),
        contains('Qur\'an 5:5'));
    expect(await ask('is it ok to cry during prayer'),
        contains('Qur\'an 17:109'));
    expect(await ask('how do i pay zakat al fitr'), contains('fitr'));
  });
  test('a premise before "but" is not split off as its own question', () async {
    final String a = await ask(
        'i know eating pork is haram but what about using pig skin or pig hairs to brush my hair');
    expect(a, contains('(najis)'));
    expect(a, isNot(startsWith('**')));
    expect(a, contains('hairbrush'));
  });

  test('persona run 11 gaps', () async {
    expect(await ask('does islam allow slavery'), contains('Qur\'an 90:13'));
    expect(await ask('can i work at a bar that sells alcohol'), contains('Qur\'an 65:2'));
    expect(await ask('is it haram to watch movies'), contains('nudity'));
    expect(await ask('can i take a loan to buy a car'), contains('Islamic car financing'));
    expect(await ask('should my kids go to a public school'), contains('Qur\'an 66:6'));
  });

  test('persona run 10 gaps', () async {
    expect(await ask('can i write a will in islam'), contains('Qur\'an 4:11'));
    expect(await ask('what should we name the baby'), contains('Abdullah'));
    expect(await ask('can i use birth control'), contains('Qur\'an 17:31'));
    expect(await ask('is ivf allowed in islam'), contains('Surrogacy'));
    expect(await ask('can i donate my organs'), contains('Qur\'an 5:32'));
    expect(await ask('what is the islamic view on abortion'), contains('120 days'));
    expect(await ask('my husband wants me to quit my job is that his right'),
        contains('Qur\'an 42:38'));
    expect(await ask('can i pray in jeans and a t shirt'), contains('awrah'));
    expect(await ask('what should i do if i touched my private part during prayer'),
        contains('Hanafi'));
    expect(await ask('my business partner cheated me what should i do'),
        contains('Qur\'an 4:29'));
    expect(await ask('can i invest in stocks'), contains('Stocks'));
  });
  test('persona round 4 gaps', () async {
    expect(await ask('can i pray if my clothes have a tiny bit of dog saliva on them'),
        contains('Shafi'));
    expect(await ask('is it ok to lie to make peace between two people'),
        contains('tawriya'));
    expect(await ask('i found a wallet with cash in it what should i do with it'),
        contains('luqatah'));
    expect(await ask('can non muslims come into a mosque'),
        contains('Qur\'an 9:28'));
  });
  test('persona round 4 more gaps', () async {
    expect(await ask('whats the ruling on shrimp and other seafood'),
        contains('Most of the seafood'));
    expect(await ask('my parents want me to marry my cousin and i dont want to'),
        contains('allowed to say no'));
  });
  test('persona round 4 weak spots', () async {
    expect(await ask('can a woman travel alone for work'), contains('mahram'));
    expect(await ask('why do muslims have to pray five times a day isnt once enough'),
        contains('Qur\'an 29:45'));
    expect(await ask('is it sinful to be angry at allah'), contains('Qur\'an 39:53'));
    expect(await ask('can a muslim be a police officer'), contains('Qur\'an 4:58'));
    expect(await ask('can i go to umrah with my friends'), contains('Hanafi'));
  });
  test('persona round 4 hawala', () async {
    expect(await ask('sending money home through hawala is that allowed'),
        contains('Hawala itself'));
  });
  test('persona round 4 last gaps', () async {
    expect(await ask('can i name my son muhammad or is that disrespectful to the prophet'),
        contains('not disrespectful'));
    expect(await ask('can i play the quran on my phone while i sleep'),
        contains('timer'));
    expect(await ask('is it bad to sleep after fajr'), contains('makruh'));
  });
  test('a new question does not borrow the topic of an earlier answer', () async {
    final List<HadiMessage> history = <HadiMessage>[
      const HadiMessage(fromHadi: false, text: 'how many rakats is tarawih'),
      const HadiMessage(fromHadi: true, text: 'Taraweeh is the extra night prayer.'),
    ];
    final String a = await const OfflineHadiProvider()
        .ask('can i use birth control', history);
    expect(a, isNot(contains('Taraweeh')));
    expect(a, contains('Qur\'an 17:31'));
  });
}
