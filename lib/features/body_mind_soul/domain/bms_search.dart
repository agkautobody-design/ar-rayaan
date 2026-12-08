/// "Ask": a keyword matcher over the topic cards. No AI is used, no text
/// leaves the device, and nothing is made up: it only ever points at a card
/// that exists.
///
/// Routing, in this order:
///  1. Nothing typed: empty.
///  2. A crisis phrase (self-harm, abuse, an eating disorder…): the words are
///     never matched to a topic card. The screen shows the support route.
///  3. A personal medical question (a dose, a diagnosis, "should I stop my
///     medicine"): the screen says to ask a doctor or pharmacist, and shows
///     the closest topic cards as general reading only.
///  4. Otherwise ranked cards, or "none" with a few suggestions.
library;

import '../../sakina/domain/crisis_detector.dart';
import 'bms_models.dart';
import 'bms_search_terms.dart';

enum BmsSearchKind { empty, crisis, personal, results, none }

class BmsSearchOutcome {
  const BmsSearchOutcome(this.kind, {this.crisis, this.topics = const <BmsTopic>[]});

  final BmsSearchKind kind;
  final CrisisKind? crisis;
  final List<BmsTopic> topics;
}

abstract final class BmsSearch {
  static const int maxResults = 5;

  /// Lowercase words made of letters and digits.
  static List<String> words(String input) {
    final String cleaned = input
        .toLowerCase()
        .replaceAll(RegExp(r"['‘’`]"), '')
        .replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), ' ');
    return <String>[
      for (final String w in cleaned.split(RegExp(r'\s+')))
        if (w.isNotEmpty) w,
    ];
  }

  static const Set<String> _stop = <String>{
    'a', 'an', 'and', 'are', 'as', 'at', 'be', 'by', 'can', 'do', 'does',
    'for', 'from', 'good', 'how', 'i', 'in', 'is', 'it', 'me', 'my', 'of',
    'on', 'or', 'should', 'so', 'that', 'the', 'to', 'what', 'when', 'why',
    'with', 'you', 'your', 'about', 'tell', 'islam', 'islamic', 'help',
  };

  /// Words and phrases that make a question personal and medical.
  static const List<String> _personalPhrases = <String>[
    'my doctor', 'my medicine', 'my medication', 'my pills', 'my tablets',
    'should i stop', 'can i stop', 'can i take', 'how much should i take',
    'i have been diagnosed', 'am i sick', 'my blood sugar', 'my insulin',
    'my blood pressure', 'my symptoms', 'i am pregnant', 'im pregnant',
    'my baby has', 'my child has', 'my son has', 'my daughter has',
    'stop eating', 'starve myself', 'starving myself', 'lose weight fast',
    'lose weight quickly', 'fast for days', 'eating for days',
    'with diabetes', 'have diabetes', 'has diabetes', 'i have high',
  ];
  static const Set<String> _personalWords = <String>{
    'dose', 'dosage', 'diagnose', 'diagnosed', 'diagnosis', 'symptom',
    'symptoms', 'prescription', 'prescribed', 'overdose', 'insulin',
    'chemo', 'chemotherapy', 'dialysis', 'cancer', 'tumor', 'tumour',
    'leukemia', 'leukaemia', 'pregnant', 'pregnancy', 'miscarriage', 'epilepsy',
    'diabetic',
  };

  /// A question about whether something is allowed. The cards say what the
  /// faith teaches and what research found; they do not give rulings, so
  /// such a question is only matched to a card on a strong, direct hit.
  static const Set<String> _rulingWords = <String>{
    'haram', 'halal', 'permissible', 'allowed', 'forbidden', 'ruling',
    'fatwa', 'makruh', 'sin', 'sinful', 'mubah',
  };

  static bool isRulingQuestion(String query) {
    for (final String w in words(query)) {
      if (_rulingWords.contains(w)) return true;
    }
    return false;
  }

  /// The least score a card needs to answer a ruling question.
  static const int rulingMinScore = 9;

  static bool isPersonalMedical(String query) {
    final List<String> ws = words(query);
    final String joined = ws.join(' ');
    for (final String p in _personalPhrases) {
      if (joined.contains(p)) return true;
    }
    for (final String w in ws) {
      if (_personalWords.contains(w)) return true;
    }
    return false;
  }

  /// Relevance of [t] to the typed words. 0 means unrelated.
  static int score(BmsTopic t, List<String> queryWords, String joinedQuery) {
    int s = 0;
    final List<String> content = <String>[
      for (final String w in queryWords)
        if (!_stop.contains(w)) w,
    ];
    if (content.isEmpty) return 0;

    final Set<String> titleWords = words(t.title).toSet();
    final Set<String> summaryWords = words(t.summary).toSet();

    for (final String tag in t.tags) {
      final String tagNorm = words(tag).join(' ');
      if (tagNorm.length >= 3 && joinedQuery.contains(tagNorm)) {
        // A whole tag phrase is the strongest signal.
        s += tagNorm.contains(' ') ? 8 : 6;
        continue;
      }
      for (final String tw in words(tag)) {
        if (tw.length >= 3 && content.contains(tw)) s += 3;
      }
    }
    for (final String w in content) {
      if (titleWords.contains(w)) s += 4;
      if (summaryWords.contains(w)) s += 1;
      // A stem match: "washing" finds "wash", "fasts" finds "fast".
      if (w.length >= 4) {
        for (final String tag in t.tags) {
          for (final String tw in words(tag)) {
            if (tw.length >= 4 && tw != w && (tw.startsWith(w) || w.startsWith(tw))) {
              s += 2;
            }
          }
        }
      }
    }
    return s;
  }

  /// Ranked topics for [query] with at least [minScore] relevance.
  static List<BmsTopic> rank(
    String query,
    List<BmsTopic> topics, {
    int minScore = 3,
    int limit = maxResults,
  }) {
    final List<String> ws = words(query);
    final String joined = ws.join(' ');
    final List<MapEntry<BmsTopic, int>> scored = <MapEntry<BmsTopic, int>>[
      for (final BmsTopic t in topics)
        MapEntry<BmsTopic, int>(t, score(t, ws, joined)),
    ];
    scored.removeWhere((MapEntry<BmsTopic, int> e) => e.value < minScore);
    scored.sort((MapEntry<BmsTopic, int> a, MapEntry<BmsTopic, int> b) {
      final int c = b.value.compareTo(a.value);
      return c != 0 ? c : a.key.title.compareTo(b.key.title);
    });
    return <BmsTopic>[for (final MapEntry<BmsTopic, int> e in scored.take(limit)) e.key];
  }

  static BmsSearchOutcome run(String query, List<BmsTopic> topics) {
    if (query.trim().isEmpty) {
      return const BmsSearchOutcome(BmsSearchKind.empty);
    }
    // Distress comes first, and is never matched to a card.
    final CrisisKind? crisis = CrisisDetector.detect(query);
    if (crisis != null) {
      return BmsSearchOutcome(BmsSearchKind.crisis, crisis: crisis);
    }
    // A word typed in another language adds its English tag words; the
    // crisis check above always saw the person's own words.
    final String q = BmsSearchTerms.expand(query);
    final bool ruling = isRulingQuestion(q);
    final List<BmsTopic> found =
        rank(q, topics, minScore: ruling ? rulingMinScore : 3);
    if (isPersonalMedical(q)) {
      return BmsSearchOutcome(BmsSearchKind.personal, topics: found);
    }
    if (found.isNotEmpty) {
      return BmsSearchOutcome(BmsSearchKind.results, topics: found);
    }
    // No match: offer a few close-ish cards from a weaker pass.
    final List<BmsTopic> weak = rank(q, topics, minScore: 1, limit: 3);
    return BmsSearchOutcome(BmsSearchKind.none, topics: weak);
  }
}
