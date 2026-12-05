/// The addresses of the Body, Mind and Soul screens. One place, so the
/// router, the titles, the search entry and the tests agree.
library;

abstract final class BmsRoutes {
  static const String hub = '/body-mind-soul';
  static const String topics = '/body-mind-soul/topics';
  static const String topic = '/body-mind-soul/topic';
  static const String ask = '/body-mind-soul/ask';
  static const String course = '/body-mind-soul/course';
  static const String myths = '/body-mind-soul/myths';
  static const String habits = '/body-mind-soul/habits';
  static const String review = '/body-mind-soul/review';
  static const String kids = '/body-mind-soul/kids';
  static const String timeline = '/body-mind-soul/timeline';
  static const String khutbahs = '/body-mind-soul/khutbahs';
  static const String khutbah = '/body-mind-soul/khutbah';

  /// Every address with no query, for the router and the tests.
  static const List<String> all = <String>[
    hub, topics, topic, ask, course, myths, habits, review, kids, timeline,
    khutbahs, khutbah,
  ];

  static String topicOf(String id) => '$topic?id=${Uri.encodeQueryComponent(id)}';

  static String khutbahOf(String id) =>
      '$khutbah?id=${Uri.encodeQueryComponent(id)}';

  static String askOf(String query) =>
      '$ask?q=${Uri.encodeQueryComponent(query)}';

  static String courseDay(int day) => '$course?day=$day';

  static String topicsOf({String? pillar, String? evidence, bool elder = false}) {
    final List<String> q = <String>[
      if (pillar != null) 'pillar=$pillar',
      if (evidence != null) 'evidence=$evidence',
      if (elder) 'elder=1',
    ];
    return q.isEmpty ? topics : '$topics?${q.join('&')}';
  }
}
