/// The last real screen a person was on, so a message sent from Help improve
/// can say where they were ("/prayer") instead of making them describe it.
/// Only the path is kept: never the query, which can hold what they typed.
/// Help improve, Suggest, Settings and Menu are skipped, since they are where
/// the person went to send the message, not where the problem was.
class LastScreen {
  LastScreen._();

  static const List<String> _skip = <String>[
    '/help-improve',
    '/feedback',
    '/settings',
    '/menu',
  ];

  static String? value;

  static void note(String path) {
    final String p = path.trim();
    if (p.isEmpty) return;
    for (final String s in _skip) {
      if (p == s || p.startsWith('$s/')) return;
    }
    value = p.length > 80 ? p.substring(0, 80) : p;
  }
}
