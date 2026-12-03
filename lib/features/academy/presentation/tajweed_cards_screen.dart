/// Tajweed rule cards — taught, not just listed. Every card names its
/// rule, gives colored examples, cites its classical source, and frames
/// the error honestly: Lahn Jali (major — meaning-changing) vs Lahn
/// Khafi (minor — makruh). Sources: Tuhfat al-Atfal / classical ijazah
/// tradition. [Pending scholar review — labels shown on screen.]
library;

import '../../../app/core/scholar_review.dart';
import 'package:flutter/material.dart' hide Text;
import '../../../app/theme/widgets/tr_text.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../app/theme/widgets/glass_card.dart';
import '../../../app/theme/widgets/scenic_background.dart';
import '../../../app/theme/widgets/screen_header.dart';
import '../../reading/presentation/arabic_block.dart';

class TajweedCard {
  const TajweedCard({
    required this.id,
    required this.title,
    required this.rule,
    required this.examples,
    required this.jaliKhafi,
    required this.source,
    this.colorKey,
  });

  /// Stable slug; unique across the deck.
  final String id;
  final String title;
  final String rule;
  final List<String> examples;
  final String jaliKhafi;
  final String source;
  final String? colorKey;
}

const List<TajweedCard> kTajweedCards = <TajweedCard>[
  TajweedCard(
    id: 'noon-ikhfa',
    title: 'Noon Sakinah & Tanween — Ikhfa',
    rule:
        'When noon sakinah or tanween is followed by one of 15 letters, hide the noon sound — ghunnah held two counts, tongue approaching the next letter’s position without touching it.',
    examples: <String>['مِن شَرِّ', 'أَنفُسَهُمْ', 'مِن شَرِّ ٱلْوَسْوَاسِ'],
    jaliKhafi:
        'Skipping the ghunnah or fully pronouncing the noon is Lahn Jali (major) — it changes the word. Shortening the ghunnah is Lahn Khafi (minor).',
    source: 'Tuhfat al-Atfal, verses 15–18',
    colorKey: 'ikhfa',
  ),
  TajweedCard(
    id: 'meem-ikhfa-shafawi',
    title: 'Meem Sakinah — Ikhfa Shafawi',
    rule:
        'A meem sakinah followed by ب gets hidden with lip-closure and a two-count ghunnah: not a full meem, not nothing.',
    examples: <String>['تَرْمِيهِم بِحِجَارَةٍ', 'وَمَا هُم بِمُؤْمِنِينَ'],
    jaliKhafi:
        'Fully closing to a meem is Lahn Jali; dropping the ghunnah entirely is Lahn Jali; a short ghunnah is Lahn Khafi.',
    source: 'Tuhfat al-Atfal, verse 30',
    colorKey: 'ikhfa-shafawi',
  ),
  TajweedCard(
    id: 'qalqalah',
    title: 'Qalqalah',
    rule:
        'The letters ق ط ب ج د echo with a slight bounce when sakinah — strongest when stopping on them, softer mid-word, weakest when carrying them.',
    examples: <String>['ٱلْفَلَقِ', 'أَحَدٌ', 'عُدْوَانٍۢ فِيهِ'],
    jaliKhafi:
        'Adding an extra vowel (like a fatha) to the echo is Lahn Jali — it adds a letter the Quran did not write. A heavy, drawn-out bounce is Lahn Khafi.',
    source: 'Tuhfat al-Atfal, verse 21',
    colorKey: 'qalqalah',
  ),
  TajweedCard(
    id: 'madd-natural',
    title: 'Madd — Natural Elongation',
    rule:
        'A madd letter (ا و ي) with a harakah before it stretches two counts — the breath’s natural length, never squeezed, never theatrical.',
    examples: <String>['قَالَ', 'يُوسُفُ', 'فِيهِ'],
    jaliKhafi:
        'Cutting a madd to one count is Lahn Khafi in recitation — makruh, meaning unchanged. Making it comically long is also Lahn Khafi.',
    source: 'Tuhfat al-Atfal, verse 28',
    colorKey: 'madd',
  ),
  TajweedCard(
    id: 'ghunnah',
    title: 'Ghunnah',
    rule:
        'The nasal sound of noon and meem — two counts, voiced through the nose, steady, not squeezed.',
    examples: <String>['إِنسَانٌ', 'مِّن مَّاءٍۢ'],
    jaliKhafi:
        'Skipping ghunnah where required is Lahn Jali — the letter is effectively changed. A thin, short ghunnah is Lahn Khafi.',
    source: 'Tuhfat al-Atfal, verse 19',
    colorKey: 'ghunnah',
  ),
  TajweedCard(
    id: 'tafkheem-tarqeeq',
    title: 'Heavy & Light Letters (Tafkheem/Tarqeeq)',
    rule:
        'The seven heavy letters — خ ص ض غ ط ق ظ — rise from the tongue’s back; the rest flow light. Rāʾ follows what carries it.',
    examples: <String>['خَلَقْنَا', 'ٱلصَّلَوٰةِ', 'غَيْرِ ٱلْمَغْضُوبِ'],
    jaliKhafi:
        'Making ق sound like ك or ط like ت — the classic meaning-blurring pairs — is Lahn Jali. Slight heaviness/lightness drift is Lahn Khafi.',
    source: 'Tuhfat al-Atfal, verses 20, 33–35',
    colorKey: 'tafkheem',
  ),
  TajweedCard(
    id: 'makharij-five-areas',
    title: 'Makharij — The Five Areas',
    rule:
        'Makhraj means the exit of a letter. Teachers group the exits into five areas: the open space of the mouth and throat (al-jawf), the throat, the tongue, the lips, and the nasal passage. The three long vowel letters ا و ي come from the open space, with no touching.',
    examples: <String>['قَالَ', 'يَقُولُ', 'قِيلَ'],
    jaliKhafi:
        'Counts differ: 17 exits is the most common, and some teachers count fewer. Pronouncing a letter from the wrong area is usually Lahn Jali; a small drift inside the right area is usually Lahn Khafi. A live teacher is the judge.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on makharij',
    colorKey: 'makharij',
  ),
  TajweedCard(
    id: 'makharij-throat',
    title: 'Makharij — The Throat Letters',
    rule:
        'Six letters leave from the throat, in three steps. Deepest: ء ه. Middle: ع ح. Nearest the mouth: غ خ. Say each one on its own with a short fatha, slowly, and feel where it starts.',
    examples: <String>['ٱلْحَمْدُ', 'ٱلْعَٰلَمِينَ', 'غَفُورٌ'],
    jaliKhafi:
        'Swapping ع with ء, or ح with ه, changes the word: Lahn Jali. A weak or airy ع that is still recognisable is usually Lahn Khafi.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on makharij',
    colorKey: 'makharij',
  ),
  TajweedCard(
    id: 'makharij-lips',
    title: 'Makharij — The Lip Letters',
    rule:
        'ب and م close the two lips together. و is made with the lips rounded and left open. ف is made with the tips of the upper front teeth touching the inside edge of the lower lip.',
    examples: <String>['بِسْمِ', 'وَٱلْفَجْرِ', 'مَالِكِ'],
    jaliKhafi:
        'Turning ف into ب, or و into ب, is Lahn Jali. Pressing the lips too hard on ب or م is usually Lahn Khafi.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on makharij',
    colorKey: 'makharij',
  ),
  TajweedCard(
    id: 'makharij-tongue-teeth',
    title: 'Makharij — Tongue and Teeth Letters',
    rule:
        'Most letters come from the tongue. Three that learners often mix up: ث ذ ظ all touch the tongue tip to the edge of the upper teeth. ث is soft and breathy, ذ is soft and voiced, and ظ is voiced and heavy.',
    examples: <String>['ثُمَّ', 'ذَٰلِكَ', 'ظَلَمُوا'],
    jaliKhafi:
        'Replacing ث with س, ذ with ز, or ظ with ذ can change the meaning: Lahn Jali. Slight heaviness on ذ is usually Lahn Khafi.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on makharij',
    colorKey: 'makharij',
  ),
  TajweedCard(
    id: 'sifat-intro',
    title: 'Sifat — How a Letter Sounds',
    rule:
        'The makhraj is where a letter leaves from. The sifah (plural sifat) is how it sounds: whispered or voiced, strong or flowing, heavy or light. Letters that share an exit are told apart by their sifat.',
    examples: <String>['ٱلْحَمْدُ لِلَّهِ', 'ٱلرَّحْمَٰنِ'],
    jaliKhafi:
        'Dropping a sifah that tells two letters apart, such as making ق sound like ك, is Lahn Jali. Softening a sifah slightly is usually Lahn Khafi.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on sifat',
    colorKey: 'sifat',
  ),
  TajweedCard(
    id: 'sifat-hams-jahr',
    title: 'Sifat — Whispered and Voiced',
    rule:
        'Ten letters are whispered (hams): breath keeps flowing as the letter is said. They are gathered in the memory phrase below. The other letters are voiced (jahr): the breath is held back at the exit.',
    examples: <String>['فَحَثَّهُ شَخْصٌ سَكَتَ', 'ٱلْفَلَقِ'],
    jaliKhafi:
        'Voicing a whispered letter, such as ك turning into ق or ت turning into د, changes the word: Lahn Jali. A little too much or too little breath is usually Lahn Khafi.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on sifat',
    colorKey: 'sifat',
  ),
  TajweedCard(
    id: 'sifat-shiddah',
    title: 'Sifat — Strong, Between, and Flowing',
    rule:
        'Strong letters (shiddah) stop the voice at the exit for a moment: ء ج د ق ط ب ك ت. Between letters (tawassut) are partly stopped: ل ن ع م ر. All the rest flow (rakhawah).',
    examples: <String>['أَجِدْ قَطٍّ بَكَتْ', 'لِنْ عُمَرُ'],
    jaliKhafi:
        'Letting a strong letter flow, such as ت becoming a hissing sound, changes the letter: Lahn Jali. A small softening is usually Lahn Khafi.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on sifat',
    colorKey: 'sifat',
  ),
  TajweedCard(
    id: 'noon-four-rules',
    title: 'Noon Sakinah & Tanween — The Four Rules',
    rule:
        'Noon sakinah (نْ) and tanween are read one of four ways, depending on the letter after them: izhar (clear), idgham (merge), iqlab (turn into a meem), or ikhfa (hide). Find the next letter first, then pick the rule.',
    examples: <String>['مَنْ آمَنَ', 'مَن يَقُولُ', 'مِنۢ بَعْدِ', 'أَنفُسَهُمْ'],
    jaliKhafi:
        'Applying the wrong rule is a rule mistake that teachers usually count as Lahn Khafi when the word stays clear, and as Lahn Jali when a letter is changed or dropped.',
    source: 'Tuhfat al-Atfal, chapter on noon sakinah and tanween',
    colorKey: 'noon-rules',
  ),
  TajweedCard(
    id: 'noon-izhar',
    title: 'Noon Sakinah & Tanween — Izhar',
    rule:
        'Before one of the six throat letters ء ه ع ح غ خ, say the noon clearly from its own exit, with no ghunnah added and no pause.',
    examples: <String>['مَنْ آمَنَ', 'مِنْ عِلْمٍ', 'أَنْعَمْتَ', 'مِنْ غِلٍّ'],
    jaliKhafi:
        'Hiding or merging the noon here is a rule mistake: usually Lahn Khafi. Dropping the noon completely is Lahn Jali.',
    source: 'Tuhfat al-Atfal, chapter on noon sakinah and tanween',
    colorKey: 'izhar',
  ),
  TajweedCard(
    id: 'noon-idgham-ghunnah',
    title: 'Noon Sakinah & Tanween — Idgham With Ghunnah',
    rule:
        'Before ي ن م و (the memory word ينمو) in the next word, the noon merges into the next letter and the nasal ghunnah is kept for about two counts. The letter after it is doubled in sound.',
    examples: <String>['مَن يَقُولُ', 'مِن نِّعْمَةٍ', 'مِن وَالٍ'],
    jaliKhafi:
        'Keeping the noon separate is a rule mistake: usually Lahn Khafi. Losing the ghunnah is also usually counted as Lahn Khafi. One exception: when the noon and the letter are in the same word, such as دُنْيَا, the noon is read clearly.',
    source: 'Tuhfat al-Atfal, chapter on noon sakinah and tanween',
    colorKey: 'idgham',
  ),
  TajweedCard(
    id: 'noon-idgham-no-ghunnah',
    title: 'Noon Sakinah & Tanween — Idgham Without Ghunnah',
    rule:
        'Before ل or ر, the noon merges fully into the next letter with no ghunnah. Say it as if the noon were never there and the next letter carries a shaddah.',
    examples: <String>['مِن رَّبِّهِمْ', 'هُدًى لِّلْمُتَّقِينَ'],
    jaliKhafi:
        'Adding nasal sound here is a rule mistake: usually Lahn Khafi. Keeping a full, clear noon is also usually counted as Lahn Khafi. Ask your teacher how they class it.',
    source: 'Tuhfat al-Atfal, chapter on noon sakinah and tanween',
    colorKey: 'idgham',
  ),
  TajweedCard(
    id: 'noon-iqlab',
    title: 'Noon Sakinah & Tanween — Iqlab',
    rule:
        'Before ب, the noon sound turns into a meem. Close the lips lightly, hold a two-count ghunnah, and then release into ب. The lips do not press hard.',
    examples: <String>['مِنۢ بَعْدِ', 'سَمِيعٌۢ بَصِيرٌ', 'أَنۢبِئْهُم'],
    jaliKhafi:
        'Reading a clear noon here is a rule mistake: usually Lahn Khafi. Pressing the lips into a full meem and stopping is also usually Lahn Khafi.',
    source: 'Tuhfat al-Atfal, chapter on noon sakinah and tanween',
    colorKey: 'iqlab',
  ),
  TajweedCard(
    id: 'meem-three-rules',
    title: 'Meem Sakinah — The Three Rules',
    rule:
        'A meem sakinah (مْ) is read one of three ways: idgham shafawi before another م, ikhfa shafawi before ب, and izhar shafawi before every other letter. The word shafawi means of the lips.',
    examples: <String>['لَهُم مَّا', 'تَرْمِيهِم بِحِجَارَةٍ', 'هُمْ فِيهَا'],
    jaliKhafi:
        'Using the wrong one of these three is a rule mistake: usually Lahn Khafi when the word stays clear.',
    source: 'Tuhfat al-Atfal, chapter on meem sakinah',
    colorKey: 'meem-rules',
  ),
  TajweedCard(
    id: 'meem-idgham-shafawi',
    title: 'Meem Sakinah — Idgham Shafawi',
    rule:
        'A meem sakinah followed by another م merges into it. The result is one doubled meem with a two-count ghunnah.',
    examples: <String>['لَهُم مَّا', 'كَم مِّن فِئَةٍ'],
    jaliKhafi:
        'Reading two separate meems with a gap is a rule mistake: usually Lahn Khafi. A very short ghunnah is also usually Lahn Khafi.',
    source: 'Tuhfat al-Atfal, chapter on meem sakinah',
    colorKey: 'idgham',
  ),
  TajweedCard(
    id: 'meem-izhar-shafawi',
    title: 'Meem Sakinah — Izhar Shafawi',
    rule:
        'Before every letter except م and ب, say the meem clearly with the lips closed, then move on. Take extra care before و and ف, where learners tend to hide the meem.',
    examples: <String>['هُمْ فِيهَا', 'عَلَيْهِمْ وَلَا'],
    jaliKhafi:
        'Hiding the meem before و or ف is a common rule mistake: usually Lahn Khafi. Dropping the meem completely is Lahn Jali.',
    source: 'Tuhfat al-Atfal, chapter on meem sakinah',
    colorKey: 'izhar',
  ),
  TajweedCard(
    id: 'ghunnah-mushaddad',
    title: 'Ghunnah — Noon and Meem With Shaddah',
    rule:
        'A noon or meem carrying a shaddah always has a full ghunnah of about two counts, on its own or as part of a longer word. This is the fullest ghunnah.',
    examples: <String>['إِنَّ', 'ثُمَّ', 'ٱلنَّاسِ', 'ٱلْجَنَّةِ'],
    jaliKhafi:
        'Reading the shaddah letter once instead of doubling it is a rule mistake and can change the word: Lahn Jali. A thin ghunnah is usually Lahn Khafi.',
    source: 'Tuhfat al-Atfal, chapter on the mushaddad noon and meem',
    colorKey: 'ghunnah',
  ),
  TajweedCard(
    id: 'madd-muttasil',
    title: 'Madd — Connected (Muttasil)',
    rule:
        'A madd letter followed by a hamzah in the same word is stretched longer than the natural madd. In the common Hafs teaching it is four or five counts. Hold the same length every time in one sitting.',
    examples: <String>['جَآءَ', 'ٱلسَّمَآءِ', 'سُوٓءَ'],
    jaliKhafi:
        'Cutting it down to the natural two counts is a length mistake: usually Lahn Khafi. Lengths differ between recitation chains, so follow your teacher’s.',
    source: 'Tuhfat al-Atfal, chapter on madd',
    colorKey: 'madd',
  ),
  TajweedCard(
    id: 'madd-munfasil',
    title: 'Madd — Separated (Munfasil)',
    rule:
        'A madd letter at the end of one word, followed by a hamzah that starts the next word. It is stretched longer than the natural madd, commonly taught as four or five counts. Different recitation chains allow other lengths.',
    examples: <String>['يَٰٓأَيُّهَا', 'فِىٓ أَنفُسِكُمْ', 'قُوٓا أَنفُسَكُمْ'],
    jaliKhafi:
        'Cutting it to two counts is a length mistake: usually Lahn Khafi. Reading it longer than the connected madd in the same passage is also usually Lahn Khafi.',
    source: 'Tuhfat al-Atfal, chapter on madd',
    colorKey: 'madd',
  ),
  TajweedCard(
    id: 'madd-lazim',
    title: 'Madd — Necessary (Lazim)',
    rule:
        'A madd letter followed by a letter that is always sakinah or carries a shaddah, in the same word. It is held six counts, firmly and evenly.',
    examples: <String>['ٱلضَّآلِّينَ', 'ٱلْحَآقَّةُ', 'ٱلطَّآمَّةُ'],
    jaliKhafi:
        'Reading it as a short natural madd is a length mistake: usually Lahn Khafi. Teachers agree this madd is held the longest.',
    source: 'Tuhfat al-Atfal, chapter on madd',
    colorKey: 'madd',
  ),
  TajweedCard(
    id: 'madd-arid',
    title: 'Madd — Temporary (ʿArid lil-Sukun)',
    rule:
        'When you stop on a word whose last letter comes right after a madd letter, the stop makes a temporary sukun. You may hold the madd two, four, or six counts. Pick one length and keep it.',
    examples: <String>['ٱلْعَٰلَمِينَ', 'نَسْتَعِينُ', 'ٱلرَّحِيمِ'],
    jaliKhafi:
        'Cutting the madd short only when stopping is not an error if you keep to one of the allowed lengths. Mixing lengths inside one recitation is usually Lahn Khafi.',
    source: 'Tuhfat al-Atfal, chapter on madd',
    colorKey: 'madd',
  ),
  TajweedCard(
    id: 'madd-leen',
    title: 'Madd — Softness (Leen)',
    rule:
        'A sakinah و or ي after a fatha, when stopping on the word, gives a soft madd. It may be held two, four, or six counts. It is read gently, without turning into a long vowel on its own.',
    examples: <String>['قُرَيْشٍ', 'خَوْفٍ', 'ٱلْبَيْتِ'],
    jaliKhafi:
        'Turning the و or ي into a different long vowel is a rule mistake: usually Lahn Khafi. A very short stop is usually counted as Lahn Khafi.',
    source: 'Tuhfat al-Atfal, chapter on madd',
    colorKey: 'madd',
  ),
  TajweedCard(
    id: 'qalqalah-levels',
    title: 'Qalqalah — Small and Big',
    rule:
        'The five qalqalah letters are ق ط ب ج د. When one is sakinah in the middle of a word, the echo is small. When you stop on one, the echo is bigger, and it is biggest when the letter also carries a shaddah. Teachers use different names for the levels.',
    examples: <String>['يَدْخُلُونَ', 'ٱلْفَلَقِ', 'ٱلْحَقِّ'],
    jaliKhafi:
        'Dropping the echo is a rule mistake: usually Lahn Khafi. Turning the echo into a full vowel is Lahn Jali.',
    source: 'Tuhfat al-Atfal, chapter on qalqalah',
    colorKey: 'qalqalah',
  ),
  TajweedCard(
    id: 'laam-allah',
    title: 'Laam of Allah — Heavy or Light',
    rule:
        'The laam in the name Allah is read heavy (tafkheem) after a fatha or a dammah, and light (tarqeeq) after a kasrah. Listen to the vowel just before it.',
    examples: <String>['قَالَ ٱللَّهُ', 'رَسُولُ ٱللَّهِ', 'بِسْمِ ٱللَّهِ'],
    jaliKhafi:
        'Making it light after a fatha, or heavy after a kasrah, is a rule mistake: usually Lahn Khafi. Teachers agree on this rule.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on laam',
    colorKey: 'tafkheem',
  ),
  TajweedCard(
    id: 'laam-sun-moon',
    title: 'The Laam of ال — Sun and Moon Letters',
    rule:
        'After ال, fourteen sun letters absorb the laam: ت ث د ذ ر ز س ش ص ض ط ظ ل ن. The laam is not said and the next letter is doubled. Fourteen moon letters leave the laam clear: ا ب ج ح خ ع غ ف ق ك م ه و ي.',
    examples: <String>['ٱلشَّمْسِ', 'ٱلْقَمَرِ', 'ٱلنَّاسِ'],
    jaliKhafi:
        'Saying the laam before a sun letter is a rule mistake: usually Lahn Khafi. Dropping the laam before a moon letter is Lahn Jali, because a letter is missing.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on laam',
    colorKey: 'laam',
  ),
  TajweedCard(
    id: 'stop-signs-strong',
    title: 'Stopping Marks — Stop and Do Not Stop',
    rule:
        'The small signs above the line guide where to stop. In the common printings, م means a stop is needed, and لا means do not stop here. Three dots over two places (muʿanaqah) mean stop at one of them, not both.',
    examples: <String>['ـۘ', 'ـۙ', 'ـۛ'],
    jaliKhafi:
        'Signs can differ between printings, so check the key in your own mushaf. Stopping where the meaning breaks is a stopping mistake, not a letter mistake, and a teacher can show you how to repair it.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on waqf and ibtida; wording written for this app',
    colorKey: 'waqf',
  ),
  TajweedCard(
    id: 'stop-signs-soft',
    title: 'Stopping Marks — Either Is Allowed',
    rule:
        'ج means you may stop or continue. A sign for continue-preferred (ۖ) and a sign for stop-preferred (ۗ) show which is better, and the other is still allowed. Follow the sign when you can, and breathe at the end of a verse if you must.',
    examples: <String>['ـۚ', 'ـۖ', 'ـۗ'],
    jaliKhafi:
        'Choosing the less preferred option is not an error. The signs advise on meaning. Printings vary in which signs they use.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on waqf and ibtida; wording written for this app',
    colorKey: 'waqf',
  ),
  TajweedCard(
    id: 'stop-how',
    title: 'How to Stop on a Word',
    rule:
        'When you stop, the last letter ends with a sukun, and its short vowel or tanween is dropped. Tanween fathatan becomes a long alif sound, and a closing ة is read as ه (haa). When you start again, begin from a place that makes sense.',
    examples: <String>['عَلِيمًا', 'رَحْمَةً', 'ٱلْفَلَقِ'],
    jaliKhafi:
        'Keeping the vowel while stopping is a rule mistake: usually Lahn Khafi. Stopping in the middle of a word is a stopping mistake and can break the meaning.',
    source: 'Al-Muqaddimah al-Jazariyyah, chapter on waqf and ibtida; wording written for this app',
    colorKey: 'waqf',
  ),
];

/// Register id of card number [index] (0-based). The register lists cards in
/// deck order as `school.tajweed-cards.01`, `.02`, ...
String tajweedCardReviewKey(int index) =>
    'school.tajweed-cards.${(index + 1).toString().padLeft(2, '0')}';

class TajweedCardsScreen extends StatelessWidget {
  const TajweedCardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScenicScaffold.pattern(
        body: SafeArea(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            itemCount: kTajweedCards.length + 1,
            itemBuilder: (context, i) {
              if (i == 0) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const ScreenHeader(title: 'Tajweed — Learned Gently'),
                      const ScholarReviewNote(
                        reviewKey: 'school.tajweed-cards',
                        padding: EdgeInsets.only(bottom: 8),
                      ),
                      Text(
                        'Every mistake has a name. Major errors (Lahn Jali) change meaning — they matter most. Minor ones (Lahn Khafi) are slips to smooth, not sins to fear. An app can hear dropped words; only a human teacher can hear your makhraj — pair these cards with a live teacher. [Content pending scholar review.]',
                        style: AppText.bodyMuted.copyWith(height: 1.5),
                      ),
                    ],
                  ),
                );
              }
              final TajweedCard c = kTajweedCards[i - 1];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: GlassCard(
                  strong: true,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(c.title,
                          style: AppText.titleMedium
                              .copyWith(color: AppColors.gold)),
                      const SizedBox(height: 8),
                      Text(c.rule,
                          style: AppText.body.copyWith(height: 1.5)),
                      const SizedBox(height: 10),
                      for (final String ex in c.examples)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 2),
                          child: ArabicBlock(
                            arabic: ex,
                            arabicSize: 24,
                            density: ArabicBlockDensity.compact,
                          ),
                        ),
                      const SizedBox(height: 10),
                      Text(c.jaliKhafi,
                          style: AppText.caption.copyWith(height: 1.5)),
                      const SizedBox(height: 6),
                      Text('Source: ${c.source}',
                          style: AppText.caption
                              .copyWith(color: AppColors.gold)),
                      const SizedBox(height: 6),
                      ScholarReviewNote(
                        reviewKey: tajweedCardReviewKey(i - 1),
                        padding: EdgeInsets.zero,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
