import 'package:ar_rayaan/features/academy/data/offline_wasia_provider.dart';
import 'package:ar_rayaan/features/hadi/application/hadi_provider.dart';
import 'package:flutter_test/flutter_test.dart';

Future<List<String>> _talk(List<String> questions) async {
  final List<HadiMessage> history = <HadiMessage>[];
  final List<String> replies = <String>[];
  for (final String q in questions) {
    final String a = await const OfflineWasiaProvider().ask(
      q,
      List<HadiMessage>.of(history),
    );
    replies.add(a);
    history
      ..add(HadiMessage(fromHadi: false, text: q))
      ..add(HadiMessage(fromHadi: true, text: a));
  }
  return replies;
}

void main() {
  group('Wasia and a lonely child', () {
    test('feeling unloved or wanting to run away goes to a trusted adult',
        () async {
      for (final String q in <String>[
        'nobody loves me',
        'i want to run away from home',
        'everyone hates me',
        'i have no friends',
      ]) {
        final List<String> r = await _talk(<String>[q]);
        expect(r.single, startsWith('Thank you for telling me'), reason: q);
        expect(r.single, contains('grown-up'), reason: q);
      }
    });
  });

  group('Wasia round three', () {
    test('dots, boat, two kinds of h, last letter, praise, skip', () async {
      final Map<String, String> want = <String, String>{
        'which letter has three dots on top': 'Thaa',
        'whats the letter with one dot below': 'Baa',
        'which letter has two dots below': 'Yaa',
        'which letter looks like a boat': 'little boat',
        'why are there two kinds of h': 'Haa (deep)',
        'what is the last letter': 'The last letter is Yaa',
        'i got it right!!': 'well done',
        'can i take a break': 'take a break',
        'what is a sukun': 'small circle',
        'what is shaddah': 'doubled',
        'what are the vowels': 'fatha',
        'fatha kasra damma': 'short \'a\'',
        'what is tanween': 'tanween',
        'what is a kasra': 'short \'i\'',
        'are you a boy or a girl': 'computer program',
        'tell me about ba': 'Baa',
        'what is ta': 'Taa',
        'how do i say sin': 'Seen',
        'how do i remember them all': 'one letter a day',
        'wasia you are the best': 'very kind of you',
      };
      for (final MapEntry<String, String> e in want.entries) {
        final List<String> r = await _talk(<String>[e.key]);
        expect(r.single, contains(e.value), reason: e.key);
      }
    });
  });

  group('Wasia remembers where the child is', () {
    test('what comes before it uses the last letter taught', () async {
      final List<String> r =
          await _talk(<String>['what is thaa', 'what comes before it']);
      expect(r.last, contains('The letter before'), reason: r.last);
    });
    test('before the first letter there is none', () async {
      final List<String> r =
          await _talk(<String>['what is alef', 'the letter before']);
      expect(r.last, contains('none'), reason: r.last);
    });
    test('"is it a sin to be late" stays out of the letters', () async {
      final List<String> r = await _talk(<String>['is it a sin to be late']);
      expect(r.single, isNot(contains('Seen')), reason: r.single);
    });
  });

  group('Wasia answers plainly', () {
    test('"how many letters" says 28 first', () async {
      final List<String> r =
          await _talk(<String>['how many letters are there in arabic']);
      expect(r.single, startsWith('The Arabic alphabet has 28 letters'));
    });

    test('"is arabic hard" gets an honest, encouraging answer', () async {
      for (final String q in <String>[
        'is arabic hard',
        'is arabic difficult',
      ]) {
        final List<String> r = await _talk(<String>[q]);
        expect(r.single, startsWith('Arabic is new'), reason: q);
      }
    });

    test('"I dont like arabic" is met kindly', () async {
      for (final String q in <String>[
        'i dont like arabic',
        "I don't want to learn this",
      ]) {
        final List<String> r = await _talk(<String>[q]);
        expect(r.single, startsWith('That is okay. Learning something new'),
            reason: q);
      }
    });
  });

  group('Wasia knows common spellings', () {
    test('alef, saad, daad, thaa and Arabic names find their letter', () async {
      final Map<String, String> want = <String, String>{
        'wat is alef': 'Alif',
        'WHAT IS BAA': 'Baa',
        'what is saad': 'Saad',
        'tell me about daad': 'Daad',
        'what is thaa': 'Thaa',
        'ما هو حرف الباء': 'Baa',
        'what is the letter noon': 'Noon',
      };
      for (final MapEntry<String, String> e in want.entries) {
        final List<String> r = await _talk(<String>[e.key]);
        expect(r.single, contains(e.value), reason: e.key);
        expect(r.single, isNot(contains('To tell them apart')), reason: e.key);
      }
    });

    test('"ta heavy" is Taa (deep) alone, not a comparison with Taa', () async {
      final List<String> r = await _talk(<String>['what is ta heavy']);
      expect(r.single, contains('Taa (deep)'));
      expect(r.single, isNot(contains('To tell them apart')));
    });
  });

  group('Wasia and a child who wants to play', () {
    test('a game request is met kindly, not with the shelf decline', () async {
      for (final String q in <String>[
        'can we play a game',
        'tell me a joke',
        'I am bored',
      ]) {
        final List<String> r = await _talk(<String>[q]);
        expect(r.single, startsWith('I am a computer program'), reason: q);
        expect(r.single, isNot(contains('beyond what I can teach')));
      }
    });

    test('a letter question that mentions play still gets the letter',
        () async {
      final List<String> r =
          await _talk(<String>['alif and can we play a game']);
      expect(r.single, contains('Alif'));
      expect(r.single, isNot(startsWith('I am a computer program')));
    });
  });

  group('Wasia and a discouraged learner', () {
    test('feeling slow gets a kind word, not the shelf decline', () async {
      for (final String q in <String>[
        'i feel stupid everyone is faster than me',
        'I give up',
        "I can't learn this",
        'i want to quit',
      ]) {
        final List<String> r = await _talk(<String>[q]);
        expect(r.single, startsWith('Feeling that way is hard'), reason: q);
        expect(r.single, isNot(contains('beyond what I can teach')));
      }
    });

    test('a plain letter question is not mistaken for discouragement',
        () async {
      final List<String> r = await _talk(<String>['what is alif']);
      expect(r.single, isNot(startsWith('Feeling that way')));
    });
  });

  group('Wasia compares letters named together', () {
    test('ba, ta and tha are all answered, in the order asked', () async {
      final List<String> r =
          await _talk(<String>['how do I tell ba ta and tha apart']);
      final String a = r.single;
      expect(a, contains('Baa'));
      expect(a, contains('Taa'));
      expect(a, contains('Thaa'));
      expect(a.indexOf('Baa'), lessThan(a.indexOf('Taa')));
      expect(a.indexOf('Taa'), lessThan(a.indexOf('Thaa')));
      expect(a, contains('Letters school in the Academy'));
    });

    test('"difference between sin and shin" names both letters', () async {
      final List<String> r =
          await _talk(<String>['what is the difference between sin and shin']);
      expect(r.single, contains('To tell them apart'));
    });

    test('"is it a sin" is still not a letter question', () async {
      final List<String> r = await _talk(<String>['is it a sin to be late']);
      expect(r.single, isNot(contains('To tell them apart')));
    });

    test('one named letter still gets its single answer', () async {
      final List<String> r = await _talk(<String>['what is alif']);
      expect(r.single, contains('Alif'));
      expect(r.single, isNot(contains('To tell them apart')));
    });
  });

  group('Wasia keeps the thread', () {
    test('"say it again" repeats the letter just taught', () async {
      final List<String> r =
          await _talk(<String>['what is alif', 'how do I say it?']);
      expect(r[1], startsWith('Of course!'));
      expect(r[1], contains('Alif'));
    });

    test('a child who does not understand is not sent away', () async {
      final List<String> r =
          await _talk(<String>['what is baa', 'I dont understand']);
      expect(r[1], contains('That is okay'));
      expect(r[1], contains('Baa'));
      expect(r[1], isNot(contains('beyond what I can teach')));
    });

    test('"next" goes to the following letter, in order', () async {
      final List<String> r =
          await _talk(<String>['what is alif', 'next', 'next']);
      expect(r[1], contains('The next letter is Baa'));
      expect(r[2], contains('The next letter is Taa'));
    });

    test('"teach me something" starts at the first letter', () async {
      final List<String> r = await _talk(<String>['teach me something']);
      expect(r.single, contains('very beginning'));
      expect(r.single, contains('Alif'));
    });

    test('"how are you" is answered honestly: Wasia is a program', () async {
      final List<String> r = await _talk(<String>['how are you']);
      expect(r.single, contains('computer program'));
    });

    test('a letter named in the question still wins over the thread', () async {
      final List<String> r =
          await _talk(<String>['what is alif', 'what is kaf']);
      expect(r[1], contains('Kaaf'));
    });

    test('a question outside the shelf is still declined honestly', () async {
      final List<String> r = await _talk(<String>['what is the capital of france']);
      expect(r.single, equals(OfflineWasiaProvider.decline));
    });

    test('vowel marks: compared, explained, with an example', () async {
      final List<String> r = await _talk(<String>[
        'what is the difference between fatha and damma',
        'why do we need these marks',
        'can you give me an example',
      ]);
      expect(r[0], contains('The three marks differ'));
      expect(r[0], contains('damma is a small curl'));
      expect(r[1], contains('tell you which vowel sound'));
      expect(r[2], contains('Ba. With a fatha it is'));
    });

    test('"do i have to learn this to read the quran" gets a real answer',
        () async {
      final List<String> r = await _talk(
          <String>['do i have to learn this to read the quran']);
      expect(r.single, contains('learn the letters'));
      expect(r.single, isNot(equals(OfflineWasiaProvider.decline)));
    });

    test('"what comes before it" does not end by asking the same thing',
        () async {
      final List<String> r =
          await _talk(<String>['what is thaa', 'what comes before it']);
      expect(r[1], contains('The letter before Thaa is Taa'));
      expect(r[1], isNot(contains('just before this one')));
    });

    test('"is this the same as sheen" says each letter is its own', () async {
      final List<String> r =
          await _talk(<String>['is this the same as sheen']);
      expect(r.single, startsWith('Each letter is its own letter: Sheen has'));
    });

    test('"can i skip this lesson" is answered, not met with a break', () async {
      final List<String> r = await _talk(<String>['can i skip this lesson']);
      expect(r.single, contains('each letter helps with the next one'));
    });

    test('"this one" means the letter on the page', () async {
      final String a = await const OfflineWasiaProvider().ask(
        'how many dots does this one have',
        <HadiMessage>[],
        hereLesson: 3,
      );
      expect(a, startsWith('Taa has two dots above.'));
      expect(a, isNot(equals(OfflineWasiaProvider.decline)));
      expect(a, isNot(contains('Open the Letters school')));
    });

    test('"after this one" and "before this one" name the neighbour letter',
        () async {
      Future<String> ask(String q, int lesson) =>
          const OfflineWasiaProvider()
              .ask(q, <HadiMessage>[], hereLesson: lesson);
      expect(await ask('what letter comes after this one', 12),
          startsWith('After Seen comes Sheen.'));
      expect(await ask('what comes before this one', 3),
          startsWith('Before Taa comes Baa.'));
      expect(await ask('what comes before this one', 1),
          contains('very first letter'));
      expect(await ask('what letter comes after this one', 28),
          contains('last letter'));
      expect(await ask('what is the next letter', 5),
          startsWith('After '));
    });

    test('"say it again slowly" in a lesson repeats the letter on the page',
        () async {
      final String a = await const OfflineWasiaProvider().ask(
        'can you say it again slowly',
        <HadiMessage>[],
        hereLesson: 3,
      );
      expect(a, startsWith('Of course! Taa'));
      expect(a, isNot(contains('Which letter')));
    });

    test('"this one" with no lesson on the page is still declined kindly',
        () async {
      final List<String> r =
          await _talk(<String>['how many dots does this one have']);
      expect(r.single, isNotEmpty);
    });

    test('a direct question about a letter does not end with a quiz question',
        () async {
      final List<String> r = await _talk(<String>['what is ta']);
      expect(r.single, startsWith('Taa'));
      expect(r.single, isNot(contains('just before this one')));
    });
  });
}
