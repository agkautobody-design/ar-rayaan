/// Lets a person who writes in Arabic or Urdu script ask the basic questions
/// (wudu, prayer, zakat, fasting, hajj...) and get the built-in answer.
///
/// Hadi's shelf is matched in English words. Without this, "كيف أتوضأ" was
/// told to type English. The bridge turns a recognised topic word plus an
/// optional "how" word into the English question the shelf already answers.
/// A message it does not recognise returns null and keeps the old reply.
class HadiScriptBridge {
  const HadiScriptBridge._();

  /// Words that ask for a ruling ("hukm", "is it allowed").
  static const List<String> _ruling = <String>[
    'حكم', 'حکم', 'يجوز', 'یجوز', 'جائز', 'جایز', 'حلال', 'حرام', //
  ];

  /// Arabic and Urdu words that mean "how" or "method".
  static const List<String> _how = <String>[
    'كيف', 'كيفيه', 'طريقه', 'کیسے', 'کس طرح', 'طریقہ', 'طریقه', //
  ];

  /// Topic stems (already normalised: no vowel marks, one form of alef,
  /// final taa marbuta as haa) -> [how question, what-is question].
  static const List<_Topic> _topics = <_Topic>[
    _Topic(<String>['وضوء', 'وضو', 'اتوضا', 'توضا', 'وضوع'],
        'how do i make wudu', 'what is wudu'),
    _Topic(<String>['تيمم', 'تیمم'], 'how do i do tayammum',
        'what is tayammum'),
    _Topic(<String>['غسل'], 'how do i perform ghusl', 'what is ghusl'),
    _Topic(<String>['صلاه', 'الصلاه', 'اصلي', 'نماز', 'نمازیں'],
        'how do i pray', 'what is salah'),
    _Topic(<String>['زكاه', 'الزكاه', 'زکوٰۃ', 'زکوۃ', 'زکات', 'زکوة'],
        'how is zakat calculated', 'what is zakat'),
    _Topic(<String>['صيام', 'صوم', 'اصوم', 'روزه', 'روزہ', 'روزے'],
        'how do i fast', 'what is fasting'),
    _Topic(<String>['عمره', 'عمرہ'], 'how do i perform umrah',
        'what is umrah'),
    _Topic(<String>['حج'], 'how do i perform hajj', 'what is hajj'),
    _Topic(<String>['قبله', 'قبلہ'], 'what is the qibla direction',
        'what is the qibla'),
    _Topic(<String>['شهاده', 'شہادہ', 'شہادت', 'كلمه', 'کلمہ'],
        'how do i say the shahada', 'what is the shahada'),
    _Topic(<String>['دعاء', 'دعا', 'ادعيه', 'دعائیں'], 'what is dua',
        'what is dua'),
    _Topic(<String>['قران', 'القران', 'قرآن'], 'how do i read the quran',
        'tell me about the quran'),
    _Topic(<String>['رمضان', 'رمضان'], 'what is ramadan', 'what is ramadan'),
    _Topic(<String>['عيد', 'عید'], 'what is eid', 'what is eid'),
    _Topic(<String>['اذان', 'الاذان'], 'what is the adhan', 'what is the adhan'),
  ];

  /// [s] with vowel marks and tatweel removed and look-alike letters folded
  /// to one form, so "أتوضأ" and "اتوضا" compare equal.
  static String normalize(String s) {
    final StringBuffer b = StringBuffer();
    for (final int r in s.runes) {
      if ((r >= 0x064B && r <= 0x065F) || r == 0x0670 || r == 0x0640) {
        continue;
      }
      switch (r) {
        case 0x0623: // أ
        case 0x0625: // إ
        case 0x0622: // آ
          b.write('ا');
        case 0x0629: // ة
          b.write('ه');
        case 0x0649: // ى
        case 0x06CC: // ی
          b.write('ي');
        case 0x06A9: // ک
          b.write('ك');
        case 0x06C1: // ہ
        case 0x06BE: // ھ
          b.write('ه');
        case 0x0624: // ؤ
          b.write('و');
        case 0x0626: // ئ
          b.write('ي');
        default:
          b.writeCharCode(r);
      }
    }
    return b.toString();
  }

  /// The English question for [question], or null when no topic is known.
  static String? toEnglish(String question) {
    final String n = normalize(question);
    // A ruling question ("what is the ruling on...") is a fiqh question the
    // shelf cannot answer from one topic word, so it stays honestly unmatched.
    if (_ruling.any((String w) => n.contains(normalize(w)))) return null;
    final bool how = _how.any((String w) => n.contains(normalize(w)));
    final List<String> words = n
        .split(RegExp(r'[\s\u060C\u061F?.,!:;]+'))
        .where((String w) => w.isNotEmpty)
        .toList();
    for (final _Topic t in _topics) {
      for (final String raw in t.stems) {
        final String stem = normalize(raw);
        // A short stem ("حج" hajj) also sits inside other words ("الحجاب"
        // hijab), so it must be a whole word, with or without "al-".
        final bool hit = stem.runes.length <= 3
            ? words.any((String w) => w == stem || w == 'ال$stem')
            : n.contains(stem);
        if (hit) return how ? t.how : t.what;
      }
    }
    return null;
  }
}

class _Topic {
  const _Topic(this.stems, this.how, this.what);
  final List<String> stems;
  final String how;
  final String what;
}
