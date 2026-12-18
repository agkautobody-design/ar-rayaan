import 'package:ar_rayaan/features/masjid/domain/finder_intent.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('halal food near me uses the current place on the food tab', () {
    final FinderIntent i = parseFinderIntent('halal food near me');
    expect(i.tab, 1);
    expect(i.useCurrent, isTrue);
  });
  test('mosques nearby', () {
    final FinderIntent i = parseFinderIntent('Find mosques nearby');
    expect(i.tab, 0);
    expect(i.useCurrent, isTrue);
  });
  test('restaurants in a city', () {
    final FinderIntent i = parseFinderIntent('halal restaurants in Oakville');
    expect(i.tab, 1);
    expect(i.query, 'oakville');
    expect(i.useCurrent, isFalse);
  });
  test('plain city or name is untouched', () {
    expect(parseFinderIntent('Cafe Zauq').tab, isNull);
    expect(parseFinderIntent('Milton').query, 'Milton');
  });
}
