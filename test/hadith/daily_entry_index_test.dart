import 'package:flutter_test/flutter_test.dart';
import 'package:ar_rayaan/features/hadith/domain/daily_hadith.dart';

void main() {
  final List<String> ids = <String>[
    'mh-a', 'mh-jumuah-1', 'mh-b', 'mh-c', 'mh-jumuah-2', 'mh-d',
  ];

  test('Jumu‘ah entries are served on Fridays only', () {
    for (int d = 0; d < 70; d++) {
      final DateTime day = DateTime(2026, 11, 1).add(Duration(days: d));
      final String id = ids[dailyEntryIndex(ids, day)];
      expect(id.contains('jumuah'), day.weekday == DateTime.friday,
          reason: '$day -> $id');
    }
  });

  test('a Monday never repeats the previous Friday entry', () {
    final DateTime friday = DateTime(2026, 11, 27);
    final DateTime monday = DateTime(2026, 11, 30);
    expect(dailyEntryIndex(ids, monday), isNot(dailyEntryIndex(ids, friday)));
  });

  test('other days walk the library one entry at a time', () {
    final Set<int> seen = <int>{
      for (int d = 0; d < 4; d++)
        dailyEntryIndex(ids, DateTime(2026, 11, 30).add(Duration(days: d))),
    };
    expect(seen.length, 4);
  });

  test('falls back safely with no Jumu‘ah entries or an empty list', () {
    expect(dailyEntryIndex(<String>[], DateTime(2026, 11, 30)), 0);
    expect(dailyEntryIndex(<String>['a', 'b', 'c'], DateTime(2026, 11, 30)),
        inInclusiveRange(0, 2));
  });
}
