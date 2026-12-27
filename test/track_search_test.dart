import 'package:ar_rayaan/features/academy/domain/track_search.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const List<String> junaid = <String>['Mere Nabi', 'Junaid Jamshed', 'Urdu'];

  test('a different spelling of the name still finds the artist', () {
    expect(trackMatchesQuery('junaid jamshaid', junaid), isTrue);
    expect(trackMatchesQuery('Junaid Jamshed', junaid), isTrue);
    expect(trackMatchesQuery('junaid jamshad', junaid), isTrue);
    expect(trackMatchesQuery('jamshaid', junaid), isTrue);
  });

  test('filler words are ignored', () {
    expect(trackMatchesQuery('naats by junaid jamshaid', junaid), isTrue);
    expect(trackMatchesQuery('find nasheeds by junaid', junaid), isTrue);
    expect(searchWords('naats by junaid jamshaid'), <String>['junaid', 'jamshaid']);
    expect(searchWords('naats'), <String>['naats']);
  });

  test('a title word matches, and unrelated words do not', () {
    expect(trackMatchesQuery('mere nabi', junaid), isTrue);
    expect(trackMatchesQuery('sami yusuf', junaid), isFalse);
    expect(trackMatchesQuery('zzzz', junaid), isFalse);
    expect(trackMatchesQuery('', junaid), isTrue);
  });

  test('accents in the catalogue do not get in the way', () {
    expect(trackMatchesQuery('hasbi rabbi', <String>['Ḥasbī Rabbī']), isTrue);
    expect(trackMatchesQuery('tala al badru', <String>['Ṭalaʿa al-Badru']), isTrue);
  });

  test('outside search uses fixed hosts and the cleaned words', () {
    final Uri y = youtubeSearchUri('naats by junaid jamshaid');
    expect(y.host, 'www.youtube.com');
    expect(y.queryParameters['search_query'], 'junaid jamshaid naat');
    final Uri s = spotifySearchUri('junaid jamshaid');
    expect(s.host, 'open.spotify.com');
    expect(s.pathSegments, <String>['search', 'junaid jamshaid']);
    expect(youtubeSearchUri('x' * 300).queryParameters['search_query']!.length,
        lessThan(90));
  });

  test('spelling variants of a name meet at one sound', () {
    expect(phoneticKey('tajdar'), phoneticKey('tajdaar'));
    expect(phoneticKey('rehmat'), phoneticKey('rahmat'));
    expect(phoneticKey('muhammad'), phoneticKey('mohammed'));
    expect(phoneticKey('qasida'), phoneticKey('kasida'));
    expect(trackMatchesQuery('tajdaar e haram', <String>['Tajdar-e-Haram']),
        isTrue);
    expect(trackMatchesQuery('rahmat', <String>['Rehmat-e-Alam']), isTrue);
    expect(trackMatchesQuery('mohammed', <String>['Muhammad ﷺ']), isTrue);
  });

  test('the sound match does not make unrelated names match', () {
    expect(trackMatchesQuery('tajdar', <String>['Mere Nabi']), isFalse);
    expect(trackMatchesQuery('sami yusuf', junaid), isFalse);
    expect(phoneticKey('ali').length < 3, isTrue);
  });

  test('an occasion and "for kids" are searchable words', () {
    const List<String> fields = <String>[
      'Some Title', 'Some Artist', 'theme', 'mawlid', 'kids children family',
    ];
    expect(trackMatchesQuery('mawlid for kids', fields), isTrue);
    expect(trackMatchesQuery('ramadan nasheeds', fields), isFalse);
  });
}
