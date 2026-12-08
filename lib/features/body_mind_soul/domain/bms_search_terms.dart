/// Ask matches the English tags of the topic cards. This file lets a person
/// type in Arabic, Urdu, Bangla, Turkish, Indonesian, Malay or French: each
/// known word or phrase adds its English tag words to the query, and the
/// normal matcher does the rest. Nothing is guessed: a word that is not in
/// the list adds nothing, and the original words are always kept.
///
/// Every entry is a machine-drafted term list that a native speaker still has
/// to read (docs/OWNER_ACTIONS.md). Pure Dart.
library;

abstract final class BmsSearchTerms {
  /// [query] with the English tag words of every known foreign word or phrase
  /// added at the end. Returns [query] unchanged when nothing is recognised.
  static String expand(String query) {
    final List<String> tokens = _tokens(query);
    if (tokens.isEmpty) return query;
    final String joined = ' ${tokens.join(' ')} ';
    final Set<String> single = tokens.toSet();
    final List<String> extra = <String>[];
    for (final MapEntry<String, String> e in _table.entries) {
      final String k = e.key;
      final bool hit = k.contains(' ') ? joined.contains(' $k ') : single.contains(k);
      if (hit) extra.add(e.value);
    }
    if (extra.isEmpty) return query;
    return '$query ${extra.join(' ')}';
  }

  /// Lowercase, accents and Arabic marks removed, Arabic "al-" and common
  /// one-letter prefixes taken off.
  static List<String> _tokens(String input) {
    final String cleaned = _fold(input)
        .replaceAll(RegExp(r"['‘’`]"), '')
        .replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), ' ');
    final List<String> out = <String>[];
    for (final String w in cleaned.split(RegExp(r'\s+'))) {
      if (w.isEmpty) continue;
      out.add(_stripAl(w));
    }
    return out;
  }

  static String _stripAl(String w) {
    for (final String p in const <String>['وال', 'بال', 'فال', 'لل', 'ال']) {
      if (w.startsWith(p) && w.length > p.length + 1) return w.substring(p.length);
    }
    return w;
  }

  static String _fold(String s) {
    String t = s.toLowerCase();
    const Map<String, String> m = <String, String>{
      'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
      'à': 'a', 'â': 'a', 'ä': 'a', 'î': 'i', 'ï': 'i',
      'ı': 'i', 'ô': 'o', 'ö': 'o', 'û': 'u', 'ù': 'u',
      'ü': 'u', 'ç': 'c', 'ş': 's', 'ğ': 'g', 'œ': 'oe',
      'أ': 'ا', 'إ': 'ا', 'آ': 'ا',
      'ى': 'ي', 'ة': 'ه', 'ؤ': 'و', 'ئ': 'ي',
      'ی': 'ي', 'ک': 'ك', 'ہ': 'ه', 'ھ': 'ه',
      'ے': 'ي', 'ۓ': 'ي', 'ك': 'ك',
    };
    final StringBuffer b = StringBuffer();
    for (final int r in t.runes) {
      final String c = String.fromCharCode(r);
      // Arabic marks (harakat, shadda, dagger alef) and tatweel.
      if ((r >= 0x064b && r <= 0x065f) || r == 0x0670 || r == 0x0640) continue;
      b.write(m[c] ?? c);
    }
    t = b.toString();
    return t;
  }

  static String _k(String s) => _tokens(s).join(' ');

  /// Folded keys (no accents, no Arabic "al-") to English tag words.
  static final Map<String, String> _table = <String, String>{
    for (final MapEntry<String, String> e in _raw.entries) _k(e.key): e.value,
  };

  static const Map<String, String> _raw = <String, String>{
    // ── Arabic ──
    'الصيام': 'fasting ramadan', 'صيام': 'fasting ramadan', 'صوم': 'fasting ramadan',
    'رمضان': 'fasting ramadan', 'ضغط الدم': 'blood pressure', 'ضغط': 'pressure',
    'الوضوء': 'wudu ablution', 'وضوء': 'wudu ablution', 'غسل اليدين': 'hands wash',
    'اليدين': 'hands', 'الايدي': 'hands', 'السواك': 'miswak', 'مسواك': 'miswak',
    'سواك': 'miswak', 'الاسنان': 'teeth', 'اسنان': 'teeth', 'الاظافر': 'nails',
    'اظافر': 'nails', 'الغسل': 'ghusl', 'الكحول': 'alcohol', 'الخمر': 'alcohol',
    'خمر': 'alcohol', 'المسكرات': 'alcohol', 'الخنزير': 'pork', 'خنزير': 'pork',
    'العسل': 'honey', 'عسل': 'honey', 'الحبه السوداء': 'black seed',
    'حبه البركه': 'black seed', 'الشعير': 'barley', 'التلبينه': 'talbina',
    'التمر': 'dates', 'تمر': 'dates', 'التمور': 'dates', 'تمور': 'dates',
    'الاكل': 'eating', 'طعام': 'eating', 'الطعام': 'eating', 'اثلاث': 'thirds',
    'النوم': 'sleep', 'نوم': 'sleep', 'الفجر': 'fajr', 'فجر': 'fajr',
    'الرضاعه': 'breastfeeding', 'رضاعه': 'breastfeeding', 'الحجامه': 'cupping',
    'حجامه': 'cupping', 'القران': 'quran listening', 'قران': 'quran listening',
    'الذكر': 'dhikr', 'ذكر': 'dhikr', 'الاستغفار': 'dhikr forgiveness',
    'الشكر': 'gratitude', 'شكر': 'gratitude', 'العفو': 'forgiveness',
    'المسامحه': 'forgiveness', 'المزاج': 'mood', 'مزاج': 'mood',
    'الاكتئاب': 'depression mood', 'اكتئاب': 'depression mood', 'القلق': 'anxiety',
    'قلق': 'anxiety', 'الشاشات': 'screens', 'الهاتف': 'phone screens',
    'غض البصر': 'gaze lowering the gaze', 'الجماعه': 'congregation',
    'المسجد': 'masjid mosque', 'مسجد': 'masjid mosque', 'الاسره': 'family',
    'الاصدقاء': 'friends', 'صله الرحم': 'family ties', 'الصدقه': 'charity',
    'صدقه': 'charity', 'الزكاه': 'zakat charity', 'زكاه': 'zakat charity',
    'الروح': 'soul', 'روح': 'soul', 'النفس': 'soul nafs', 'القلب': 'heart',
    'الانف': 'nose', 'انف': 'nose', 'الاستنشاق': 'nose', 'الجلد': 'skin',
    'القدم': 'feet', 'الاقدام': 'feet', 'السجود': 'sujood prostration',
    'سجود': 'sujood prostration', 'الصلاه': 'salah prayer', 'صلاه': 'salah prayer',
    'الركبه': 'knees', 'الركب': 'knees', 'الظهر': 'back', 'السكري': 'diabetes',
    'سكري': 'diabetes', 'سرطان': 'cancer', 'حامل': 'pregnant', 'الحمل': 'pregnant',
    'حمل': 'pregnant', 'جرعه': 'dose', 'الجرعه': 'dose', 'صحه': 'health',
    // ── Urdu ──
    'روزہ': 'fasting ramadan', 'روزه': 'fasting ramadan', 'روزے': 'fasting ramadan',
    'روزوں': 'fasting ramadan', 'بلڈ پریشر': 'blood pressure', 'پریشر': 'pressure',
    'فشار خون': 'blood pressure', 'وضو': 'wudu ablution', 'ہاتھ': 'hands',
    'هاتهوں': 'hands', 'مسواک': 'miswak', 'دانت': 'teeth', 'ناخن': 'nails',
    'غسل': 'ghusl', 'شراب': 'alcohol', 'سور': 'pork', 'شہد': 'honey',
    'شهد': 'honey', 'کلونجی': 'black seed', 'كلونجي': 'black seed', 'جو': 'barley',
    'تلبینہ': 'talbina', 'کھجور': 'dates', 'كهجور': 'dates', 'کھجوریں': 'dates',
    'کھانا': 'eating', 'كهانا': 'eating', 'کھانے': 'eating', 'نیند': 'sleep',
    'رضاعت': 'breastfeeding', 'دودھ پلانا': 'breastfeeding',
    'حجامہ': 'cupping', 'قرآن': 'quran listening', 'ذکر': 'dhikr',
    'استغفار': 'dhikr forgiveness', 'شکر': 'gratitude', 'معافی': 'forgiveness',
    'عفو': 'forgiveness', 'موڈ': 'mood', 'ڈپریشن': 'depression mood',
    'پریشانی': 'anxiety worry', 'فکر': 'worry', 'موبائل': 'phone screens',
    'نظر': 'gaze', 'جماعت': 'congregation',     'خاندان': 'family', 'دوست': 'friends', 'دوستوں': 'friends', 'صدقہ': 'charity',
    'زکوٰۃ': 'zakat charity', 'زکوہ': 'zakat charity', 'نفس': 'soul nafs',
    'دل': 'heart', 'ناک': 'nose', 'جلد': 'skin', 'پاؤں': 'feet', 'پاوں': 'feet',
    'سجدہ': 'sujood prostration', 'نماز': 'salah prayer', 'گھٹنے': 'knees',
    'کمر': 'back', 'ذیابیطس': 'diabetes', 'شوگر': 'diabetes',     'حاملہ': 'pregnant', 'کینسر': 'cancer', 'خوراک': 'dose',
    // ── Bangla ──
    'রোজা': 'fasting ramadan', 'রোযা': 'fasting ramadan', 'সিয়াম': 'fasting ramadan',
    'রমজান': 'fasting ramadan', 'রক্তচাপ': 'blood pressure', 'ওযু': 'wudu ablution',
    'ওজু': 'wudu ablution', 'অজু': 'wudu ablution', 'ওযূ': 'wudu ablution',
    'হাত': 'hands', 'মিসওয়াক': 'miswak', 'দাঁত': 'teeth', 'নখ': 'nails',
    'গোসল': 'ghusl', 'মদ': 'alcohol', 'শূকর': 'pork', 'মধু': 'honey',
    'কালোজিরা': 'black seed', 'যব': 'barley', 'তালবিনা': 'talbina', 'খেজুর': 'dates',
    'খাবার': 'eating', 'খাওয়া': 'eating', 'ঘুম': 'sleep', 'ফজর': 'fajr',
    'বুকের দুধ': 'breastfeeding', 'হিজামা': 'cupping', 'কুরআন': 'quran listening',
    'কোরআন': 'quran listening', 'যিকির': 'dhikr', 'জিকির': 'dhikr',
    'ইস্তিগফার': 'dhikr forgiveness', 'কৃতজ্ঞতা': 'gratitude', 'শুকরিয়া': 'gratitude',
    'ক্ষমা': 'forgiveness', 'মেজাজ': 'mood', 'বিষণ্নতা': 'depression mood',
    'উদ্বেগ': 'anxiety', 'ফোন': 'phone screens', 'দৃষ্টি': 'gaze',
    'জামাত': 'congregation', 'জামাআত': 'congregation', 'মসজিদ': 'masjid mosque',
    'পরিবার': 'family', 'বন্ধু': 'friends', 'সদকা': 'charity', 'দান': 'charity',
    'যাকাত': 'zakat charity', 'রুহ': 'soul', 'আত্মা': 'soul', 'নফস': 'soul nafs',
    'অন্তর': 'heart', 'নাক': 'nose', 'ত্বক': 'skin', 'পা': 'feet',
    'সিজদা': 'sujood prostration', 'সেজদা': 'sujood prostration', 'নামাজ': 'salah prayer',
    'সালাত': 'salah prayer', 'হাঁটু': 'knees', 'পিঠ': 'back', 'ডায়াবেটিস': 'diabetes',
    'গর্ভবতী': 'pregnant', 'গর্ভাবস্থা': 'pregnant', 'ক্যানসার': 'cancer',
    'ক্যান্সার': 'cancer', 'ডোজ': 'dose',
    // ── Turkish ──
    'oruc': 'fasting ramadan', 'ramazan': 'fasting ramadan', 'tansiyon': 'blood pressure',
    'abdest': 'wudu ablution', 'el': 'hands', 'eller': 'hands', 'misvak': 'miswak',
    'dis': 'teeth', 'disler': 'teeth', 'tirnak': 'nails', 'gusul': 'ghusl',
    'alkol': 'alcohol', 'domuz': 'pork', 'bal': 'honey', 'corek otu': 'black seed',
    'arpa': 'barley', 'telbine': 'talbina', 'hurma': 'dates', 'yemek': 'eating',
    'beslenme': 'eating', 'uyku': 'sleep', 'sabah namazi': 'fajr', 'emzirme': 'breastfeeding',
    'hacamat': 'cupping', 'kuran': 'quran listening', 'zikir': 'dhikr', 'sukur': 'gratitude',
    'af': 'forgiveness', 'bagislama': 'forgiveness', 'ruh': 'soul', 'nefs': 'soul nafs',
    'kalp': 'heart', 'burun': 'nose', 'cilt': 'skin', 'ayak': 'feet', 'ayaklar': 'feet',
    'secde': 'sujood prostration', 'namaz': 'salah prayer', 'diz': 'knees', 'sirt': 'back',
    'seker hastaligi': 'diabetes', 'diyabet': 'diabetes', 'hamile': 'pregnant',
    'hamilelik': 'pregnant', 'kanser': 'cancer', 'doz': 'dose', 'ruh sagligi': 'mood',
    'depresyon': 'depression mood', 'kaygi': 'anxiety', 'ekran': 'screens',
    'cemaat': 'congregation', 'cami': 'masjid mosque', 'aile': 'family', 'arkadas': 'friends',
    'sadaka': 'charity', 'zekat': 'zakat charity', 'telefon': 'phone screens',
    // ── Indonesian and Malay ──
    'puasa': 'fasting ramadan', 'tekanan darah': 'blood pressure', 'wudhu': 'wudu ablution',
    'wuduk': 'wudu ablution', 'tangan': 'hands', 'siwak': 'miswak', 'gigi': 'teeth',
    'kuku': 'nails', 'mandi wajib': 'ghusl', 'mandi junub': 'ghusl', 'arak': 'alcohol',
    'khamar': 'alcohol', 'babi': 'pork', 'madu': 'honey', 'jintan hitam': 'black seed',
    'habbatussauda': 'black seed', 'gandum': 'barley', 'barli': 'barley', 'kurma': 'dates',
    'makan': 'eating', 'makanan': 'eating', 'tidur': 'sleep', 'subuh': 'fajr',
    'menyusui': 'breastfeeding', 'bekam': 'cupping', 'alquran': 'quran listening',
    'al quran': 'quran listening', 'dzikir': 'dhikr', 'syukur': 'gratitude',
    'maaf': 'forgiveness', 'pemaaf': 'forgiveness', 'suasana hati': 'mood',
    'depresi': 'depression mood', 'kemurungan': 'depression mood', 'cemas': 'anxiety',
    'kebimbangan': 'anxiety', 'gawai': 'phone screens', 'telefon bimbit': 'phone screens',
    'jemaah': 'congregation', 'berjemaah': 'congregation', 'masjid': 'masjid mosque',
    'keluarga': 'family', 'kawan': 'friends', 'teman': 'friends', 'sedekah': 'charity',
    'zakat': 'zakat charity', 'roh': 'soul', 'jiwa': 'soul', 'nafsu': 'soul nafs',
    'hati': 'heart', 'hidung': 'nose', 'kulit': 'skin', 'kaki': 'feet', 'sujud': 'sujood prostration',
    'solat': 'salah prayer', 'sholat': 'salah prayer', 'shalat': 'salah prayer', 'lutut': 'knees',
    'belakang': 'back', 'punggung': 'back', 'kencing manis': 'diabetes', 'kanker': 'cancer',
    'hamil': 'pregnant', 'mengandung': 'pregnant', 'dos': 'dose',
    // ── French ──
    'jeune': 'fasting ramadan', 'jeuner': 'fasting ramadan', 'tension arterielle': 'blood pressure',
    'ablutions': 'wudu ablution', 'woudou': 'wudu ablution', 'mains': 'hands',
    'dents': 'teeth', 'ongles': 'nails', 'alcool': 'alcohol', 'porc': 'pork',
    'miel': 'honey', 'nigelle': 'black seed', 'cumin noir': 'black seed', 'orge': 'barley',
    'dattes': 'dates', 'datte': 'dates', 'manger': 'eating', 'alimentation': 'eating',
    'sommeil': 'sleep', 'dormir': 'sleep', 'allaitement': 'breastfeeding',
    'ventouses': 'cupping', 'coran': 'quran listening', 'invocation': 'dhikr',
    'gratitude': 'gratitude', 'remerciement': 'gratitude', 'pardon': 'forgiveness',
    'humeur': 'mood', 'depression': 'depression mood', 'anxiete': 'anxiety',
    'ecrans': 'screens', 'telephone': 'phone screens', 'priere en groupe': 'congregation',
    'mosquee': 'masjid mosque', 'famille': 'family', 'amis': 'friends', 'charite': 'charity',
    'aumone': 'charity', 'ame': 'soul', 'coeur': 'heart', 'nez': 'nose', 'peau': 'skin',
    'pieds': 'feet', 'prosternation': 'sujood prostration', 'priere': 'salah prayer',
    'genoux': 'knees', 'diabete': 'diabetes', 'enceinte': 'pregnant',
    'grossesse': 'pregnant', 'cancer': 'cancer', 'posologie': 'dose',   };
}
