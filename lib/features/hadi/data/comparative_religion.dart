/// Questions about other faiths. Hādi's own faith is Islam, and it says so;
/// it is also asked what other religions teach, what their words mean, and
/// how their scriptures differ between versions. Those go to the live model
/// under their own rules (backend: mode `comparative`), because the library
/// holds Islamic sources only.
library;

/// True when [question] is about another religion, its scripture, its terms
/// or its history. Deliberately about the subject and not about a verdict:
/// a question that asks what is allowed or forbidden is still turned away by
/// `isRulingShaped`, in any faith.
bool isComparativeReligion(String question) => _subject.hasMatch(question);

final RegExp _subject = RegExp(
  r'\b(?:'
  // Judaism
  r'jew(?:s|ish)?|judaism|torah|tanakh|tanach|talmud|mishnah|midrash|rabbi\w*|'
  r'synagogue|shabbat|sabbath|adonai|yahweh|jehovah|elohim|hashem|kabbalah|'
  r'masoretic|septuagint|samaritan|pentateuch|'
  // Christianity
  r'christian\w*|christ|bible|biblical|gospels?|testament|apostles?|epistles?|'
  r'trinity|trinitarian|catholic\w*|protestant\w*|orthodox|church|churches|'
  r'pope|baptis\w*|eucharist|communion|pauline|nicaea|nicene|vulgate|'
  r'king\s+james|kjv|niv|esv|nrsv|new\s+testament|old\s+testament|'
  r'dead\s+sea\s+scrolls?|apocrypha|deuterocanonical|gnostic\w*|'
  // Other faiths
  r'hindu\w*|vedas?|vedic|upanishads?|bhagavad|gita|buddh\w*|dharma|karma|'
  r'nirvana|sikh\w*|guru\s+granth|zoroastrian\w*|baha.?i|jain\w*|taoism|'
  r'taoist|confucian\w*|shinto|pagan\w*|atheis\w*|agnostic\w*|'
  r'mormon\w*|latter.?day|jehovah.?s\s+witnesses?|'
  // The subject itself
  r'comparative\s+religion|other\s+religions?|world\s+religions?|'
  r'interfaith|tahrif|tahreef'
  r')\b',
  caseSensitive: false,
);
